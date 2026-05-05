import mysql.connector
from mysql.connector import Error
from config import DatabaseConfig


class Database:
    def __init__(self):
        self.config = DatabaseConfig

    def get_connection(self):
        return mysql.connector.connect(
            host=self.config.HOST,
            port=self.config.PORT,
            user=self.config.USER,
            password=self.config.get_password(),
            database=self.config.DATABASE,
        )

    def fetch_all(self, query, params=None):
        connection = None
        cursor = None
        try:
            connection = self.get_connection()
            cursor = connection.cursor(dictionary=True)
            cursor.execute(query, params or ())
            return cursor.fetchall()
        except Error as error:
            print(f"\nDatabase error: {error}\n")
            return []
        finally:
            if cursor:
                cursor.close()
            if connection:
                connection.close()

    def execute(self, query, params=None):
        connection = None
        cursor = None
        try:
            connection = self.get_connection()
            cursor = connection.cursor()
            cursor.execute(query, params or ())
            connection.commit()
            print("\nOperation completed successfully.\n")
            return True
        except Error as error:
            if connection:
                connection.rollback()
            print(f"\nDatabase error: {error}\n")
            return False
        finally:
            if cursor:
                cursor.close()
            if connection:
                connection.close()
