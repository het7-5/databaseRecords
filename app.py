import json
from flask import Flask, render_template, request, redirect, session, url_for
import mysql.connector
from hashlib import sha256
import os
from dotenv import load_dotenv

app = Flask(__name__)
app.secret_key = "applieddb_secre_key"

# Database connection
def get_db_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME")
    )

# Hash password
def hash_password(password):
    return sha256(password.encode()).hexdigest()

@app.route('/')
def home():
    return render_template('login.html')

@app.route('/login', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        username = request.form['username']
        password = request.form['password']
        hashed_password = hash_password(password)

        db = get_db_connection()
        cursor = db.cursor(dictionary=True)

        try:
            # Step 1: Match user
            cursor.execute(
                "SELECT user_id, role, email FROM users WHERE username = %s AND password = %s",
                (username, hashed_password)
            )
            user = cursor.fetchone()

            if user:
                role = user['role']
                email = user['email']

                # Step 2: Fetch role-specific ID
                if role == 'patient':
                    cursor.execute("SELECT patient_id FROM patient WHERE email = %s", (email,))
                elif role == 'dentist':
                    cursor.execute("SELECT dentist_id FROM dentist WHERE email = %s", (email,))
                else:
                    return render_template('login.html', error="Unsupported role.")

                specific = cursor.fetchone()

                if specific:
                    # Set session and redirect
                    session['role'] = role
                    session['user_id'] = specific.get('patient_id') or specific.get('dentist_id')
                    return redirect(url_for('dashboard'))
                else:
                    return render_template('login.html', error="User details not found!")

            else:
                return render_template('login.html', error="Invalid credentials!")
        finally:
            cursor.close()
            db.close()

    return render_template('login.html')

@app.route('/signup', methods=['GET', 'POST'])
def signup():
    if request.method == 'POST':
        username = request.form['username']
        email = request.form['email']
        password = request.form['password']
        role = request.form['role']
        hashed_password = hash_password(password)

        db = get_db_connection()
        cursor = db.cursor()

        try:
            cursor.execute(
                "INSERT INTO users (username, email, password, role) VALUES (%s, %s, %s, %s)",
                (username, email, hashed_password, role)
            )
            db.commit()
            return redirect(url_for('login'))
        except mysql.connector.Error as e:
            return render_template('signup.html', error=str(e))
        finally:
            cursor.close()
            db.close()
    return render_template('signup.html')

@app.route('/dashboard')
def dashboard():
    role = session.get('role')
    if not role:
        return redirect(url_for('login'))
    return render_template('dashboard.html', role=role)

@app.route('/view/<view_name>')
def view_data(view_name):
    if 'user_id' not in session:
        return redirect(url_for('login'))

    view_map = {
        "MyPrescriptions": "my_prescriptions",
        "DentistPrescriptions": "dentist_prescriptions",
        "ViewAllPatientsWithAppointments": "view_all_patients_with_appointments",
        "ViewAllDentistAppointments": "view_all_dentist_appointments",
        "ViewAllDentists": "view_all_dentists",
        "MyAppointments": "my_appointments"
    }

    template_mapping = {
        "MyPrescriptions": "my_prescriptions.html",
        "DentistPrescriptions": "dentist_prescriptions.html",
        "ViewAllPatientsWithAppointments": "view_all_patients_with_appointments.html",
        "ViewAllDentistAppointments": "view_all_dentist_appointments.html",
        "ViewAllDentists": "view_all_dentists.html",
        "MyAppointments": "my_appointments.html"
    }

    if view_name not in view_map:
        return f"View '{view_name}' is not recognized.", 400

    db_view = view_map[view_name]
    template = template_mapping[view_name]
    user_id = session.get('user_id')
    role = session.get('role')

    db = get_db_connection()
    cursor = db.cursor(dictionary=True)

    try:
        # Views that show everything to dentist
        if view_name == 'ViewAllDentists':
            cursor.execute(f"SELECT * FROM {db_view}")
        elif view_name == 'DentistPrescriptions' and role == 'dentist':
            cursor.execute(f"SELECT * FROM {db_view} WHERE dentist_id = %s", (user_id,))
        elif view_name == 'MyPrescriptions' and role == 'patient':
            cursor.execute(f"SELECT * FROM {db_view} WHERE patient_id = %s", (user_id,))
        elif view_name == 'ViewAllPatientsWithAppointments' and role == 'dentist':
            cursor.execute(f"SELECT * FROM {db_view}")
        elif view_name == 'ViewAllDentistAppointments' and role == 'patient':
            cursor.execute(f"SELECT * FROM {db_view}")
        elif view_name == 'MyAppointments' and role == 'patient':
            cursor.execute(f"SELECT * FROM {db_view} WHERE patient_id = %s", (user_id,))
        else:
            return "Access denied or role mismatch.", 403

        data = cursor.fetchall()
        return render_template(template, data=data)

    except mysql.connector.Error as e:
        return f"Error accessing view: {str(e)}"

    finally:
        cursor.close()
        db.close()

@app.route("/dentist/edit-prescription", methods=["POST"])
def dentist_edit_prescription():    
    if session.get("role") != "dentist":
        return "Unauthorized", 403

    prescription_id = request.form.get("prescription_id")
    db = get_db_connection()
    cursor = db.cursor(dictionary=True)

    try:
        cursor.execute("SELECT * FROM prescription WHERE prescription_id = %s", (prescription_id,))
        prescription = cursor.fetchone()
    finally:
        cursor.close()
        db.close()

    return render_template("edit_prescription.html", prescription=prescription)

@app.route("/dentist/write-prescription", methods=["GET", "POST"])
def write_prescription():
    if session.get("role") != "dentist":
        return "Unauthorized", 403

    db = get_db_connection()
    cursor = db.cursor(dictionary=True)

    if request.method == "POST":
        patient_id = request.form["patient_id"]
        medication_name = request.form["medication_name"]
        dosage = request.form["dosage"]

        try:
            cursor.execute(
                "INSERT INTO prescription (patient_id, dentist_id, medication_name, dosage, prescribed_date) VALUES (%s, %s, %s, %s, CURDATE())",
                (patient_id, session["user_id"], medication_name, dosage)
            )
            db.commit()
            return redirect(url_for("view_data", view_name="DentistPrescriptions"))
        except mysql.connector.Error as e:
            return f"Error writing prescription: {str(e)}"
        finally:
            cursor.close()
            db.close()

    # GET method: fetch patients list
    try:
        cursor.execute("SELECT patient_id, first_name, last_name FROM patient")
        patients = cursor.fetchall()
    finally:
        cursor.close()
        db.close()

    return render_template("write_prescription.html", patients=patients)


@app.route("/dentist/update-prescription", methods=["POST"])
def dentist_update_prescription():
    if session.get("role") != "dentist":
        return "Unauthorized", 403

    updated_data = request.form.to_dict()
    prescription_id = updated_data.get("prescription_id")
    medicine_name = updated_data.get("medicine_name")
    dosage = updated_data.get("dosage")

    db = get_db_connection()
    cursor = db.cursor()

    try:
        cursor.callproc("UpdatePrescription", [
            prescription_id,
            medicine_name,
            dosage
        ])
        db.commit()
    finally:
        cursor.close()
        db.close()

    return redirect(url_for("view_data", view_name="DentistPrescriptions"))

@app.route("/dentist/delete-prescription", methods=["POST"])
def dentist_delete_prescription():
    if session.get("role") != "dentist":
        return "Unauthorized", 403

    prescription_id = request.form["prescription_id"]
    db = get_db_connection()
    cursor = db.cursor()

    try:
        cursor.execute("DELETE FROM prescription WHERE prescription_id = %s", (prescription_id,))
        db.commit()
    finally:
        cursor.close()
        db.close()

    return redirect(url_for("view_data", view_name="DentistPrescriptions"))

@app.route('/logout')
def logout():
    session.pop("user_id", None)
    session.pop("role", None)
    return redirect(url_for('login'))

if __name__ == '__main__':
    app.run(debug=True)
