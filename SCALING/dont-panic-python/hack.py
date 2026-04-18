from cs50 import SQL

# Connect to the database
db = SQL("sqlite:///dont-panic.db")

# Get new password from user
password = input("Enter a password: ")

# Update admin's password using a prepared statement
db.execute(
    """
    UPDATE "users"
    SET "password" = ?
    WHERE "username" = 'admin';
    """,
    password
)
