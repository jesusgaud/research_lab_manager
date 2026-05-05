from app.input_utils import get_int, get_text, get_date, print_rows


class EquipmentService:
    def __init__(self, db):
        self.db = db

    def list_equipment(self):
        print_rows(self.db.fetch_all("SELECT * FROM Equipment ORDER BY EID;"))

    def show_equipment_status(self):
        eid = get_int("Equipment ID: ")
        query = """
        SELECT
            e.EID,
            e.Name AS Equipment_Name,
            e.Type,
            d.DID,
            d.Status AS Device_Status,
            d.Purch_Date
        FROM Equipment e
        JOIN Device d ON e.EID = d.EID
        WHERE e.EID = %s
        ORDER BY d.DID;
        """
        print_rows(self.db.fetch_all(query, (eid,)))

    def add_equipment(self):
        eid = get_int("EID: ")
        name = get_text("Equipment name: ")
        type_value = get_text("Equipment type: ")
        manual = get_text("Manual: ", required=False)

        self.db.execute(
            "INSERT INTO Equipment (EID, Name, Type, Manual) VALUES (%s, %s, %s, %s);",
            (eid, name, type_value, manual),
        )

    def add_device(self):
        eid = get_int("EID: ")
        did = get_int("DID: ")
        status = get_text("Status available/in use/retired: ").lower()
        purch_date = get_date("Purchase date YYYY-MM-DD: ")

        self.db.execute(
            "INSERT INTO Device (EID, DID, Status, Purch_Date) VALUES (%s, %s, %s, %s);",
            (eid, did, status, purch_date),
        )

    def add_usage(self):
        eid = get_int("EID: ")
        did = get_int("DID: ")

        active_query = """
        SELECT COUNT(*) AS Active_Count
        FROM Is_Used
        WHERE EID = %s
          AND DID = %s
          AND End_Date IS NULL;
        """
        rows = self.db.fetch_all(active_query, (eid, did))
        active_count = rows[0]["Active_Count"] if rows else 0

        if active_count >= 3:
            print("\nCannot add usage. This device already has 3 active users.\n")
            return

        mid = get_int("MID: ")
        start_date = get_date("Start date YYYY-MM-DD: ")
        end_date = get_date("End date YYYY-MM-DD or blank: ", required=False)
        purpose = get_text("Purpose: ")

        self.db.execute(
            """
            INSERT INTO Is_Used (EID, DID, MID, Start_Date, End_Date, Purpose)
            VALUES (%s, %s, %s, %s, %s, %s);
            """,
            (eid, did, mid, start_date, end_date, purpose),
        )

    def update_device_status(self):
        eid = get_int("EID: ")
        did = get_int("DID: ")
        status = get_text("New status available/in use/retired: ").lower()

        self.db.execute(
            "UPDATE Device SET Status = %s WHERE EID = %s AND DID = %s;",
            (status, eid, did),
        )

    def close_usage(self):
        eid = get_int("EID: ")
        did = get_int("DID: ")
        mid = get_int("MID: ")
        start_date = get_date("Usage start date YYYY-MM-DD: ")
        end_date = get_date("End date YYYY-MM-DD: ")

        self.db.execute(
            """
            UPDATE Is_Used
            SET End_Date = %s
            WHERE EID = %s AND DID = %s AND MID = %s AND Start_Date = %s;
            """,
            (end_date, eid, did, mid, start_date),
        )

    def remove_usage(self):
        eid = get_int("EID: ")
        did = get_int("DID: ")
        mid = get_int("MID: ")
        start_date = get_date("Usage start date YYYY-MM-DD: ")

        self.db.execute(
            """
            DELETE FROM Is_Used
            WHERE EID = %s AND DID = %s AND MID = %s AND Start_Date = %s;
            """,
            (eid, did, mid, start_date),
        )

    def current_users_by_equipment(self):
        eid = get_int("Equipment ID: ")
        query = """
        SELECT DISTINCT
            e.EID,
            e.Name AS Equipment_Name,
            d.DID,
            lm.MID,
            lm.Name AS Member_Name,
            p.PID,
            p.Title AS Project_Title,
            w.Role,
            iu.Start_Date AS Usage_Start_Date,
            iu.Purpose
        FROM Equipment e
        JOIN Device d ON e.EID = d.EID
        JOIN Is_Used iu ON d.EID = iu.EID AND d.DID = iu.DID
        JOIN Lab_Member lm ON iu.MID = lm.MID
        JOIN Works w ON lm.MID = w.MID
        JOIN Project p ON w.PID = p.PID
        WHERE e.EID = %s
          AND iu.End_Date IS NULL
        ORDER BY d.DID, lm.Name, p.PID;
        """
        print_rows(self.db.fetch_all(query, (eid,)))
