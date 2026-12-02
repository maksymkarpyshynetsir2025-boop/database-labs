import os
from dotenv import load_dotenv
import mysql.connector


load_dotenv()

DB_CONFIG = {
    'host': os.getenv('DB_HOST', 'localhost'),
    'database': os.getenv('DB_NAME', 'parking_db'),
    'user': os.getenv('DB_USER', 'root'),
    'password': os.getenv('DB_PASSWORD', '')
}

def get_db_connection():

    connection = mysql.connector.connect(**DB_CONFIG)
    return connection