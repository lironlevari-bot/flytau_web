from flask import Flask, render_template, request, redirect, url_for, session, flash, jsonify
from models import Customer, Manager, Flight, Booking, Plane
from database import Database
from datetime import datetime, timedelta
from utils import map_occupied_seats, validate_seat_selection, _format_price, prepare_flights_for_view
from functools import wraps

app = Flask(__name__)
app.secret_key = 'flytau_secret_key'
db = Database()

"""A decorator that restricts access to customer-specific functions, redirecting users with a 'manager' role to the management dashboard to enforce operational separation policies"""
def customer_only(f):
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if session.get('role') == 'manager':
            flash("Access restricted: Managers are not authorized to perform customer operations. Please log out to continue.", "danger")
            return redirect(url_for('manager_dashboard'))
        return f(*args, **kwargs)
    return decorated_function

# --- Section 1: Booking Lifecycle ---

"""Renders the main landing page by retrieving all available flight destinations from the database to populate the customer search interface"""
@app.route('/')
@customer_only
def home_page():
    destinations = db.get_all_destinations()
    return render_template('home_page.html', destinations=destinations, passengers=1)

"""Processes flight search queries by managing trip context in the session and retrieving available outbound and return flights, including alternative date suggestions when requested flights are unavailable"""
@app.route('/search-flights', methods=['GET'])
@customer_only
def search_flights():

    origin = request.args.get('origin')
    destination = request.args.get('destination')
    date = request.args.get('date')
    return_date = request.args.get('return_date')
    trip_type = request.args.get('trip_type')

    passengers = request.args.get('passengers', 1)
    session['trip_context'] = {
        'trip_type': trip_type,
        'origin': origin,
        'destination': destination,
        'outbound_date': date,
        'return_date': return_date,
        'passengers': passengers,
        'selected_flights': {}
    }

    raw_outbound = db.get_flight_data(date_str=date, origin=origin, destination=destination)
    outbound_flights = prepare_flights_for_view(raw_outbound)

    suggested_outbound = None
    if not outbound_flights:
        suggested_outbound = db.get_nearest_flight_date(origin, destination, date)

    return_flights = []
    suggested_return = None

    if trip_type == 'round':
        raw_return = db.get_flight_data(date_str=return_date, origin=destination, destination=origin)
        return_flights = prepare_flights_for_view(raw_return)

        if not return_flights:
            suggested_return = db.get_nearest_flight_date(destination, origin, return_date, after=True)

    return render_template('flight_results.html',
                           outbound_flights=outbound_flights,
                           return_flights=return_flights,
                           suggested_outbound=suggested_outbound,
                           suggested_return=suggested_return,
                           trip_type=trip_type,
                           origin=origin,
                           destination=destination,
                           date=date,
                           return_date=return_date,
                           passengers=passengers)


# 3. נתיב חדש: עיבוד הבחירה (כשהמשתמש לוחץ "המשך" מדף התוצאות)
@app.route('/save-flight-selection', methods=['POST'])
@customer_only
def save_flight_selection():
    context = session.get('trip_context')
    if not context:
        return redirect(url_for('home_page'))

    outbound_id = request.form.get('outbound_flight')
    return_id = request.form.get('return_flight')

    # שמירת הטיסה בהלוך
    if outbound_id:
        context['selected_flights']['outbound_id'] = int(outbound_id)

    # שמירת הטיסה בחזור (אם צריך)
    if context['trip_type'] == 'round':
        if not return_id:
            flash("Please select both outbound and return flights.", "error")
            return redirect(url_for('search_flights', **request.args))  # מחזיר לחיפוש עם הפרמטרים
        context['selected_flights']['return_id'] = int(return_id)

    session['trip_context'] = context

    # מעבר ישיר לבחירת מושבים
    return redirect(url_for('select_seats_page'))


"""Manages the flight selection state, updating the session with outbound/return choices and directing the user flow accordingly"""


@app.route('/select-flight/<int:flight_id>')
def select_flight(flight_id):
    context = session.get('trip_context')
    if not context:
        return redirect(url_for('home_page'))

    if 'outbound_id' not in context['selected_flights']:
        context['selected_flights']['outbound_id'] = flight_id

        if context['trip_type'] == 'round':
            context['phase'] = 'return'
            session['trip_context'] = context
            return redirect(url_for('home_page'))
        else:
            session['trip_context'] = context
            return redirect(url_for('select_seats_page'))

    else:
        context['selected_flights']['return_id'] = flight_id
        session['trip_context'] = context
        return redirect(url_for('select_seats_page'))


"""Determines which flight's seat map to display based on the current booking progress (outbound vs return)"""


@app.route("/select-seats", methods=["GET"])
@customer_only
def select_seats_page():

    context = session.get('trip_context')
    if not context:
        return redirect(url_for('home_page'))

    # Logic: Determine which flight to show
    # Step 1: Check Outbound
    flight_id_to_show = context['selected_flights'].get('outbound_id')
    current_phase_view = "Outbound"

    # Step 2: If outbound seats are already selected, check if we need Return
    if 'outbound_seats' in context:
        if context['trip_type'] == 'round':
            flight_id_to_show = context['selected_flights'].get('return_id')
            current_phase_view = "Return"

            # If return seats are also selected, we shouldn't be here -> go to details
            if 'return_seats' in context:
                return redirect(url_for('passenger_details_page'))

    if not flight_id_to_show:
        return redirect(url_for('home_page'))

    # Retrieve Data for the specific flight
    raw_flight = db.get_flight_data(flight_id=flight_id_to_show)
    if not raw_flight:
        return redirect(url_for('home_page'))

    flight_view = prepare_flights_for_view(raw_flight)[0]
    # השינוי: קריאה לפקטורי במודל במקום ב-utils
    plane = Plane.get_by_flight_id(flight_id_to_show)
    occupied_map = map_occupied_seats(db.get_occupied_seats(flight_id_to_show))
    seats_prices = db.get_flight_prices(flight_id_to_show)
    formatted_prices = {k: _format_price(v) for k, v in seats_prices.items()}

    passengers_count = int(context.get('passengers', 1))

    # We pass 'current_phase_view' to the HTML so the user knows which flight is displayed
    return render_template("select_seats.html",
                           flight=flight_view,
                           plane=plane,
                           occupied=occupied_map,
                           prices=formatted_prices,
                           phase_title=current_phase_view,
                           col_letters="ABCDEFGHIJKLMNOPQRSTUVWXYZ",
                           passengers=passengers_count)


"""Validates seat selection and manages the flow between outbound seats, return seats, and passenger details"""


@app.route("/process-booking", methods=["POST"])
@customer_only
def process_booking():
    context = session.get('trip_context')
    if not context:
        return redirect(url_for('home_page'))

    flight_id = request.form.get("flight_id")
    selected_seats = request.form.getlist("seats")

    # Validation for exact number of seats
    required_passengers = int(context.get('passengers', 1))

    if not selected_seats:
        flash("Please select at least one seat.", "error")
        return redirect(url_for('select_seats_page'))

    if len(selected_seats) != required_passengers:
        flash(f"Please select exactly {required_passengers} seats.", "error")
        return redirect(url_for('select_seats_page'))

    conflicts = validate_seat_selection(selected_seats, flight_id)
    if conflicts:
        conflict_msg = ", ".join(conflicts)
        flash(f"Seats {conflict_msg} are taken. Please choose others.", "error")
        return redirect(url_for('select_seats_page'))

    outbound_id = str(context['selected_flights'].get('outbound_id'))
    return_id = str(context['selected_flights'].get('return_id'))
    current_submitted_id = str(flight_id)

    if current_submitted_id == outbound_id:
        context['outbound_seats'] = selected_seats
        print(f"--- DEBUG: Saved Outbound Seats: {selected_seats} ---")

    elif current_submitted_id == return_id:
        context['return_seats'] = selected_seats
        print(f"--- DEBUG: Saved Return Seats: {selected_seats} ---")

    session['trip_context'] = context

    if context['trip_type'] == 'round' and 'return_seats' not in context:
        flash("Outbound seats saved! Now select seats for your Return flight.", "success")
        return redirect(url_for('select_seats_page'))

    return redirect(url_for('passenger_details_page'))


"""Prepares the passenger details interface by calculating total costs for all flights (outbound & return) and retrieving user profile data"""


@app.route("/passenger-details", methods=["GET"])
@customer_only
def passenger_details_page():

    context = session.get('trip_context')
    if not context:
        return redirect(url_for('home_page'))

    outbound_id = context['selected_flights'].get('outbound_id')
    return_id = context['selected_flights'].get('return_id')

    raw_outbound = db.get_flight_data(flight_id=outbound_id)
    if not raw_outbound: return redirect(url_for('home_page'))
    outbound_flight = prepare_flights_for_view(raw_outbound)[0]

    total_price = 0
    seats_list = []

    def add_seats_to_summary(flight_id, seats_arr, label):
        nonlocal total_price
        prices = db.get_flight_prices(flight_id)
        prices_norm = {k.strip().lower(): v for k, v in prices.items()}

        for s in seats_arr:
            parts = s.split('-')
            c_type = parts[0]
            price = prices_norm.get(c_type.strip().lower(), 0)

            total_price += price
            seats_list.append({
                'seat_code': f"{parts[1]}{parts[2]} ({label})",
                'class': c_type.capitalize(),
                'price': price
            })

    if 'outbound_seats' in context:
        add_seats_to_summary(outbound_id, context['outbound_seats'], "Outbound")

    if return_id and 'return_seats' in context:
        add_seats_to_summary(return_id, context['return_seats'], "Return")

    num_passengers = int(context.get('passengers', 1))

    # LAZY LOGIC: We show max 2 forms
    forms_to_show = 2 if num_passengers > 2 else num_passengers

    user_details = {}
    if session.get('role') == 'customer' and session.get('email'):
        user_details = db.get_full_user_details(session['email'])

    return render_template("tickets_details.html",
                           flight=outbound_flight,
                           seats_list=seats_list,
                           total_price=total_price,
                           total_seats=num_passengers,
                           num_forms=forms_to_show,  # Controls how many forms rendered
                           user=user_details)


"""Aggregates passenger details with selected seats for both outbound and return flights, calculates final price, and prepares the session for payment"""

@app.route("/save-passengers", methods=["POST"])
@customer_only
def save_passengers():
    context = session.get('trip_context')
    if not context:
        return redirect(url_for('home_page'))

    # הגדרות בסיסיות
    num_passengers = int(context.get('passengers', 1))
    outbound_id = context['selected_flights']['outbound_id']
    return_id = context['selected_flights'].get('return_id')

    # שליפת מחירי הטיסות (הלוך וחזור אם קיים)
    out_prices = Flight.get_normalized_prices(outbound_id)
    ret_prices = Flight.get_normalized_prices(return_id) if return_id else {}

    # שמירת פרטי הנוסע הראשון כבסיס לנוסעים האוטומטיים
    p1_first = request.form.get('first_name_1', '')
    p1_last = request.form.get('last_name_1', '')
    p1_passport = request.form.get('passport_1', '').upper()

    final_passengers_list = []
    total_trip_price = 0

    # מעבר על כל הנוסעים (אמיתיים ואוטומטיים)
    for i in range(1, num_passengers + 1):

        # 1. חילוץ פרטים אישיים
        if i <= 2:
            # נוסעים 1 ו-2: פרטים מהטופס
            f_name = request.form.get(f'first_name_{i}')
            l_name = request.form.get(f'last_name_{i}')
            raw_passport = request.form.get(f'passport_{i}')
            passport = raw_passport.upper() if raw_passport else ""
        else:
            # נוסע 3 ומעלה: יצירה אוטומטית לפי נוסע 1
            f_name = f"{p1_first}*"
            l_name = f"{p1_last}*"
            passport = f"{p1_passport}_G{i}"

        # פרטי קשר נאספים רק עבור הנוסע הראשון (איש הקשר)
        phone = request.form.getlist('phone_numbers') if i == 1 else []
        email = request.form.get('email_1') if i == 1 else None

        current_tickets = []

        # 2. בניית כרטיס הלוך (Outbound)
        seat_out_str = context['outbound_seats'][i - 1]
        parts_out = seat_out_str.split('-')
        class_out = parts_out[0]
        price_out = out_prices.get(class_out.lower(), 0)

        total_trip_price += price_out

        current_tickets.append({
            'flight_id': outbound_id,
            'seat_str': seat_out_str,
            'class_type': class_out,
            'row': parts_out[1],
            'letter': parts_out[2],
            'price': price_out
        })

        # 3. בניית כרטיס חזור (Return) - אם קיים
        if return_id and 'return_seats' in context:
            seat_ret_str = context['return_seats'][i - 1]
            parts_ret = seat_ret_str.split('-')
            class_ret = parts_ret[0]
            price_ret = ret_prices.get(class_ret.lower(), 0)

            total_trip_price += price_ret

            current_tickets.append({
                'flight_id': return_id,
                'seat_str': seat_ret_str,
                'class_type': class_ret,
                'row': parts_ret[1],
                'letter': parts_ret[2],
                'price': price_ret
            })

        # 4. הוספת אובייקט הנוסע המלא לרשימה
        final_passengers_list.append({
            'first_name': f_name,
            'last_name': l_name,
            'passport': passport,
            'contact_phone': phone,
            'contact_email': email,
            'tickets': current_tickets
        })

    # שמירה ל-Session בתוך אובייקט ה-Checkout
    session['checkout_data'] = {
        'passengers': final_passengers_list,
        'total_price': total_trip_price,
        'flight_ids': [outbound_id, return_id] if return_id else [outbound_id]
    }

    print(f"--- Processed {len(final_passengers_list)} passengers (i={i}) ---")
    return redirect(url_for('booking_summery_page'))


"""Displays the final booking summary, fetching details for all flights involved (outbound and return) to present a complete itinerary before payment"""


@app.route("/booking-summary", methods=["GET"])
@customer_only
def booking_summery_page():
    checkout_data = session.get('checkout_data')
    if not checkout_data:
        return redirect(url_for('home_page'))

    # Retrieve flight details for display (we only saved IDs in session, now we need the full info)
    flights_info = []
    for fid in checkout_data['flight_ids']:
        raw_flight = db.get_flight_data(flight_id=fid)
        if raw_flight:
            flights_info.append(prepare_flights_for_view(raw_flight)[0])

    return render_template("booking_payment.html",
                           summary=checkout_data,
                           flights=flights_info)


"""Finalizes the booking transaction for both One-Way and Round-Trip, identifying the user type and committing records for each flight leg"""


@app.route("/booking-payment", methods=["POST"])
@customer_only
def booking_payment():
    checkout_data = session.get('checkout_data')
    if not checkout_data:
        return redirect(url_for('home_page'))

    # זיהוי סוג המשתמש (רשום או אורח)
    if session.get('role') == 'customer':
        user_email = session.get('email')
        is_registered = True
    else:
        user_email = checkout_data['passengers'][0]['contact_email']
        is_registered = False

    bookings_to_process = Booking.prepare_checkout_data(checkout_data)

    all_success = True
    created_booking_ids = []  # רשימה לאיסוף כל מספרי ההזמנה

    for booking in bookings_to_process:
        success, booking_id = db.create_new_booking(
            user_email,
            is_registered,
            booking['price'],
            booking['flight_id'],
            booking['passengers']
        )

        if success:
            created_booking_ids.append(str(booking_id))
        else:
            all_success = False

    if all_success:
        session.pop('trip_context', None)
        session.pop('checkout_data', None)

        # מעבר לעמוד אישור עם רשימת המזהים מופרדת בפסיק
        ids_str = ",".join(created_booking_ids)
        return redirect(url_for('booking_confirmation_page', booking_ids=ids_str, email=user_email))
    else:
        flash("There was an error processing part of your booking.", "error")
        return redirect(url_for('home_page'))


# עדכון הראוט של עמוד האישור לקבלת booking_ids (מחרוזת) במקום booking_id (מספר)
@app.route("/booking-confirmation/<string:booking_ids>")
def booking_confirmation_page(booking_ids):
    email = request.args.get('email', '')
    return render_template("booking_confirmation.html", booking_ids=booking_ids, email=email)

# --- Section 2: User Authentication ---

"""Manages customer authentication by verifying credentials and initializing a secure user session to enable personalized access"""


@app.route('/login', methods=['GET', 'POST'])
def register_login_page():
    email = None
    if request.method == 'POST':
        email = request.form.get('email').strip()
        password = request.form.get('password').strip()
        user = Customer.login(email, password)
        if user:
            session['user_id'] = user.email
            session['first_name'] = user.first_name
            session['role'] = 'customer'
            session['email'] = user.email

            # --- לוגיקת התראת ביטולים חדשה ---
            c_count = db.get_system_cancellations_count(user.email)
            if c_count > 0:
                # שימוש בסטטוס "danger" כדי שההודעה תופיע באדום בולט
                flash(
                    f"⚠️ Important Notice: {c_count} of your scheduled flights have been cancelled by the system. Please review your bookings.",
                    "danger")
            # ---------------------------------

            return redirect(url_for('home_page'))
        flash("Invalid email or password", "danger")
    return render_template('register_login.html', email=email)

"""Manages new customer onboarding by processing registration data and immediately initializing a secure session upon successful account creation"""


@app.route('/register', methods=['GET', 'POST'])
@customer_only
def create_account_page():
    if request.method == 'POST':
        f = request.form

        passport_val = f.get('passport_number')
        if passport_val:
            passport_val = passport_val.upper()
        success, message = Customer.register(
            f.get('email'), f.get('first_name'), f.get('last_name'),
            f.get('date_of_birth'), passport_val,
            f.get('password'), request.form.getlist('phone_numbers')
        )

        if success:
            session['user_id'] = f.get('email')
            session['first_name'] = f.get('first_name')
            session['role'] = 'customer'
            session['email'] = f.get('email')
            flash(f"Registration successful! Welcome to FlyTAU, {f.get('first_name')}.", "success")
            return redirect(url_for('home_page'))

        return render_template('create_account.html', error=message, **f)
    return render_template('create_account.html')


"""Authenticates managers and initializes administrative sessions with elevated access rights"""


@app.route('/manager-login', methods=['GET', 'POST'])
def manager_login_page():
    if request.method == 'POST':
        manager = Manager.login(request.form.get('id_worker'), request.form.get('password'))
        if manager:
            session['user_id'] = manager.id_worker
            session['first_name'] = manager.first_name
            session['role'] = 'manager'
            return redirect(url_for('manager_dashboard'))
        flash("Access Denied: Invalid Credentials", "danger")
    return render_template('manager_login.html')


"""Terminates the current user session and clears all stored authentication data before redirecting to the landing page"""


@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('home_page'))


# --- Section 3: Customer Actions ---

"""Retrieves and displays categorized booking history for both registered members and guest users"""


@app.route('/my-bookings', methods=['GET', 'POST'])
@customer_only
def view_bookings():
    now = datetime.now()

    if request.method == 'POST':
        email = request.form.get('email')
        booking_id = request.form.get('id_booking')

        if not email or not booking_id:
            flash("Please provide both email and booking ID.", "error")
            return render_template('search_bookings.html')

        single_booking = Booking.get_specific_booking(email, booking_id)

        if single_booking:
            conf, comp, c_you, c_sys = Booking.organize_bookings([single_booking])

            return render_template('booking_results.html',
                                   confirmed=conf, completed=comp,
                                   cancelled_by_you=c_you, cancelled_by_system=c_sys,
                                   is_guest=True, now=now)
        else:
            flash("No booking found with these details.", "error")
            return render_template('search_bookings.html')

    user_email = session.get('email')
    if user_email:
        conf, comp, c_you, c_sys = Booking.get_user_bookings(user_email)
        return render_template('booking_results.html',
                               confirmed=conf, completed=comp,
                               cancelled_by_you=c_you, cancelled_by_system=c_sys,
                               is_guest=False, now=now)

    return render_template('search_bookings.html')


"""Handles the cancellation of an existing booking and provides a status update to the customer"""


@app.route("/cancel-booking", methods=["POST"])
def cancel_booking():
    booking_id = request.form.get('id_booking')

    if not booking_id:
        flash("Invalid request.", "error")
        return redirect(url_for('view_bookings'))

    success, message = Booking.cancel_by_customer(booking_id)
    flash(message, "success" if success else "error")

    return redirect(url_for('view_bookings'))


# --- Section 4: Management ---

"""Displays the administrative dashboard with real-time flight and route data for authorized managers"""

# --- Section 4: Management ---

"""Displays the administrative dashboard with real-time flight and route data for authorized managers"""


@app.route('/manager/dashboard')
def manager_dashboard():
    if session.get('role') != 'manager':
        return redirect(url_for('manager_login_page'))

    flights, routes = Manager.get_dashboard_data()
    return render_template('manager_dashboard.html', flights=flights, form_data={'routes': routes})


"""Provides a secure API endpoint for real-time validation of aircraft and crew availability"""


@app.route("/api/check_availability", methods=['POST'])
def check_availability_api():
    if session.get("role") != "manager":
        return jsonify({"can_proceed": False, "error_msg": "Unauthorized"}), 403

    data = request.get_json()
    if not data or not data.get('route_id') or not data.get('dept_time'):
        return jsonify({"can_proceed": False, "error_msg": "Missing data"}), 400

    response = Manager.validate_resources(data['dept_time'], data['route_id'])

    if not response:
        return jsonify({"can_proceed": False, "error_msg": "Resource calculation error"}), 200
    return jsonify(response)


@app.route("/manager/add_flight", methods=['POST'])
def add_flight():
    if session.get("role") != "manager":
        return redirect(url_for('manager_login_page'))

    manager_id = session.get('user_id')

    route_id = request.form.get('id_route')
    plane_id = request.form.get('id_plane')
    dept_time = request.form.get('departure_time')
    pilots = request.form.getlist('pilots')
    attendants = request.form.getlist('attendants')

    price_economy = request.form.get('price_economy')
    price_business = request.form.get('price_business')
    success, msg = Manager.create_flight(
        route_id, plane_id, dept_time, pilots, attendants, manager_id,
        price_economy, price_business
    )

    if success:
        flash("Flight created successfully!", "success")
    else:
        flash(f"Error creating flight: {msg}", "error")

    return redirect(url_for('manager_dashboard'))


"""Schedules a new flight by committing assigned resources and pricing data to the database"""


@app.route("/manager/cancel_flight", methods=["POST"])
def manager_cancel_flight_route():
    if session.get("role") != "manager":
        flash("Unauthorized access.", "error")
        return redirect(url_for("manager_login_page"))

    flight_id = request.form.get("flight_id")
    if not flight_id:
        flash("Missing flight ID.", "error")
        return redirect(url_for("manager_dashboard"))

    success, message = Manager.cancel_flight(flight_id)

    flash(message, "success" if success else "error")
    return redirect(url_for("manager_dashboard"))


"""Processes comprehensive flight cancellations and updates all related booking statuses in the system"""


@app.route('/manager/resources')
def manager_resources():
    if session.get('role') != 'manager':
        return redirect(url_for('manager_login_page'))

    resources = Manager.get_all_resources()
    edit_type = request.args.get('edit_type')
    edit_id = request.args.get('edit_id')
    item_to_edit = None

    if edit_id and edit_type:
        item_to_edit = Manager.get_single_resource(edit_type, edit_id)

    add_type = request.args.get('add_type')

    # שימי לב: אנחנו מפנים ל-manager_resources.html החדש
    return render_template('manager_resources.html',
                           pilots=resources['pilots'],
                           attendants=resources['attendants'],
                           planes=resources['planes'],
                           item_to_edit=item_to_edit,
                           edit_type=edit_type,
                           add_type=add_type)


@app.route('/manager/reports')
def manager_reports():
    if session.get('role') != 'manager':
        return redirect(url_for('manager_login_page'))

    # ברירת המחדל: חודש אחרון
    filter_type = request.args.get('filter', '1m')

    # חישוב התאריכים להיום ואחורה
    end_date_obj = datetime.now()

    if filter_type == '6m':
        start_date_obj = end_date_obj - timedelta(days=180)  # חצי שנה
    elif filter_type == '3m':
        start_date_obj = end_date_obj - timedelta(days=90)  # 3 חודשים
    else:  # '1m' or default
        start_date_obj = end_date_obj - timedelta(days=30)  # חודש אחרון
        filter_type = '1m'  # Force explicit value for template

    # המרת התאריכים לפורמט שהדאטה-בייס מבין (מחרוזת)
    start_date = start_date_obj.strftime('%Y-%m-%d')
    end_date = end_date_obj.strftime('%Y-%m-%d')

    # שליפת הנתונים עם התאריכים שחושבו
    kpi_stats = db.get_kpi_stats(start_date, end_date)
    insights = db.get_operational_insights(start_date, end_date)

    return render_template('manager_reports.html',
                           stats=kpi_stats,
                           insights=insights,
                           current_filter=filter_type)

"""Processes form data to add or update pilots, attendants, and aircraft records in the system"""


@app.route('/manager/save_resource', methods=['POST'])
def save_resource():
    if 'user_id' not in session or session.get('role') != 'manager':
        return redirect('/')

    resource_type = request.form.get('resource_type')
    mode = request.form.get('mode')

    print(f"--- Action: {mode} {resource_type} ---")

    success = False
    if mode == 'add':
        success = Manager.add_new_resource(resource_type, request.form)
    elif mode == 'edit':
        success = Manager.update_existing_resource(resource_type, request.form)

    if success:
        flash(f"{resource_type.capitalize()} saved successfully!", "success")
    else:
        flash("Error saving resource. Check ID or duplicates.", "error")

    # מפנה חזרה ל-manager_resources במקום manage_aircraft
    return redirect(url_for('manager_resources'))


if __name__ == '__main__':
    app.run(debug=True, port=5000)
