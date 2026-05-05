from app.input_utils import get_int, get_text, get_date, print_rows


class MemberService:
    def __init__(self, db):
        self.db = db

    def list_members(self):
        query = """
        SELECT
            lm.MID,
            lm.Name,
            lm.Join_Date,
            CASE
                WHEN s.MID IS NOT NULL THEN 'Student'
                WHEN f.MID IS NOT NULL THEN 'Faculty'
                WHEN c.MID IS NOT NULL THEN 'Collaborator'
                ELSE 'Unknown'
            END AS Member_Type
        FROM Lab_Member lm
        LEFT JOIN Student s ON lm.MID = s.MID
        LEFT JOIN Faculty f ON lm.MID = f.MID
        LEFT JOIN Collaborator c ON lm.MID = c.MID
        ORDER BY lm.MID;
        """
        print_rows(self.db.fetch_all(query))

    def search_member(self):
        mid = get_int("Enter member ID: ")
        query = """
        SELECT
            lm.MID,
            lm.Name,
            lm.Join_Date,
            s.SID,
            s.Level,
            s.Major,
            f.Department,
            c.Affiliation,
            c.CV
        FROM Lab_Member lm
        LEFT JOIN Student s ON lm.MID = s.MID
        LEFT JOIN Faculty f ON lm.MID = f.MID
        LEFT JOIN Collaborator c ON lm.MID = c.MID
        WHERE lm.MID = %s;
        """
        print_rows(self.db.fetch_all(query, (mid,)))

    def add_student(self):
        mid = get_int("MID: ")
        name = get_text("Name: ")
        join_date = get_date("Join date YYYY-MM-DD: ")
        sid = get_text("Student number: ")
        level = get_text("Level: ")
        major = get_text("Major: ")

        if self.db.execute(
            "INSERT INTO Lab_Member (MID, Name, Join_Date) VALUES (%s, %s, %s);",
            (mid, name, join_date),
        ):
            self.db.execute(
                "INSERT INTO Student (MID, SID, Level, Major) VALUES (%s, %s, %s, %s);",
                (mid, sid, level, major),
            )

    def add_faculty(self):
        mid = get_int("MID: ")
        name = get_text("Name: ")
        join_date = get_date("Join date YYYY-MM-DD: ")
        department = get_text("Department: ")

        if self.db.execute(
            "INSERT INTO Lab_Member (MID, Name, Join_Date) VALUES (%s, %s, %s);",
            (mid, name, join_date),
        ):
            self.db.execute(
                "INSERT INTO Faculty (MID, Department) VALUES (%s, %s);",
                (mid, department),
            )

    def add_collaborator(self):
        mid = get_int("MID: ")
        name = get_text("Name: ")
        join_date = get_date("Join date YYYY-MM-DD: ")
        affiliation = get_text("Affiliation: ")
        cv = get_text("CV: ", required=False)

        if self.db.execute(
            "INSERT INTO Lab_Member (MID, Name, Join_Date) VALUES (%s, %s, %s);",
            (mid, name, join_date),
        ):
            self.db.execute(
                "INSERT INTO Collaborator (MID, Affiliation, CV) VALUES (%s, %s, %s);",
                (mid, affiliation, cv),
            )

    def update_member(self):
        mid = get_int("MID to update: ")
        name = get_text("New name: ")
        join_date = get_date("New join date YYYY-MM-DD: ")
        self.db.execute(
            "UPDATE Lab_Member SET Name = %s, Join_Date = %s WHERE MID = %s;",
            (name, join_date, mid),
        )

    def remove_member(self):
        mid = get_int("MID to remove: ")
        self.db.execute("DELETE FROM Lab_Member WHERE MID = %s;", (mid,))
