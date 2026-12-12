
import mysql.connector
from mysql.connector import Error

connection = None
cursor = None

try:
    # 1. Connect to MySQL
    connection = mysql.connector.connect(
        host="localhost",
        user="root",
        password="YOUR_MYSQL_PASSWORD",
        database="institute_db"
    )

    if connection.is_connected():
        print("MySQL connected successfully!")

    cursor = connection.cursor()

    # 2. Insert a new student
    print("\n--- Add New Student ---")

    name = input("Enter student name: ")
    email = input("Enter student email: ")
    city = input("Enter student city: ")

    insert_query = """
    INSERT INTO Students (name, email, city)
    VALUES (%s, %s, %s)
    """

    values = (name, email, city)

    cursor.execute(insert_query, values)
    connection.commit()

    print("Student inserted successfully!")

    # 3. Display all students
    print("\n--- All Students ---")

    cursor.execute("SELECT * FROM Students")

    students = cursor.fetchall()

    for student in students:
        print(student)

    # 4. Display student-course details using JOIN
    print("\n--- Student Course Details ---")

    join_query = """
    SELECT
        s.name,
        c.course_name,
        e.marks
    FROM Students s
    INNER JOIN Enrollments e
    ON s.student_id = e.student_id
    INNER JOIN Courses c
    ON e.course_id = c.course_id
    """

    cursor.execute(join_query)

    records = cursor.fetchall()

    for record in records:
        print(
            "Student:", record[0],
            "| Course:", record[1],
            "| Marks:", record[2]
        )

except Error as e:
    print("MySQL Error:", e)

    if connection is not None and connection.is_connected():
        connection.rollback()

finally:
    # 5. Close cursor and connection
    if cursor is not None:
        cursor.close()

    if connection is not None and connection.is_connected():
        connection.close()

    print("\nDatabase connection closed.")
