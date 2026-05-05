import os
import getpass


class DatabaseConfig:
    HOST = os.getenv("RLM_DB_HOST", "localhost")
    PORT = int(os.getenv("RLM_DB_PORT", "3306"))
    USER = os.getenv("RLM_DB_USER", "root")
    DATABASE = os.getenv("RLM_DB_NAME", "research_lab_manager")

    @staticmethod
    def get_password() -> str:
        password = os.getenv("RLM_DB_PASSWORD")
        if password:
            return password
        return getpass.getpass("Enter MySQL password: ")
