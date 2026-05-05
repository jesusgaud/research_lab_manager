from app.input_utils import get_int, get_text, get_date, print_rows


class ProjectService:
    def __init__(self, db):
        self.db = db

    def list_projects(self):
        query = """
        SELECT
            p.PID,
            p.Title,
            p.Start_Date,
            p.End_Date,
            p.Planned_Duration,
            p.Status,
            lm.Name AS Leader_Name
        FROM Project p
        JOIN Lab_Member lm ON p.LeaderMID = lm.MID
        ORDER BY p.PID;
        """
        print_rows(self.db.fetch_all(query))

    def search_project(self):
        pid = get_int("Enter project ID: ")
        query = """
        SELECT
            p.PID,
            p.Title,
            p.Start_Date,
            p.End_Date,
            p.Planned_Duration,
            p.Status,
            lm.Name AS Leader_Name
        FROM Project p
        JOIN Lab_Member lm ON p.LeaderMID = lm.MID
        WHERE p.PID = %s;
        """
        print_rows(self.db.fetch_all(query, (pid,)))

    def add_project(self):
        pid = get_int("PID: ")
        title = get_text("Title: ")
        start_date = get_date("Start date YYYY-MM-DD: ")
        end_date = get_date("End date YYYY-MM-DD or blank: ", required=False)
        planned_duration = get_int("Planned duration in months: ")
        status = get_text("Status active/completed/paused: ").lower()
        leader_mid = get_int("Faculty leader MID: ")

        self.db.execute(
            """
            INSERT INTO Project
            (PID, Title, Start_Date, End_Date, Planned_Duration, Status, LeaderMID)
            VALUES (%s, %s, %s, %s, %s, %s, %s);
            """,
            (pid, title, start_date, end_date, planned_duration, status, leader_mid),
        )

    def update_project_status(self):
        pid = get_int("PID to update: ")
        status = get_text("New status active/completed/paused: ").lower()
        self.db.execute(
            "UPDATE Project SET Status = %s WHERE PID = %s;",
            (status, pid),
        )

    def remove_project(self):
        pid = get_int("PID to remove: ")
        self.db.execute("DELETE FROM Project WHERE PID = %s;", (pid,))

    def display_project_status(self):
        self.search_project()

    def members_by_grant(self):
        gid = get_int("Grant ID: ")
        query = """
        SELECT
            g.GID,
            g.Agency,
            p.PID,
            p.Title AS Project_Title,
            lm.MID,
            lm.Name AS Member_Name,
            w.Role,
            w.Hours
        FROM Grant_Table g
        JOIN Project p ON g.PID = p.PID
        JOIN Works w ON p.PID = w.PID
        JOIN Lab_Member lm ON w.MID = lm.MID
        WHERE g.GID = %s
        ORDER BY lm.Name;
        """
        print_rows(self.db.fetch_all(query, (gid,)))

    def mentorship_same_project(self):
        query = """
        SELECT DISTINCT
            p.PID,
            p.Title AS Project_Title,
            mentor.MID AS MentorMID,
            mentor.Name AS Mentor_Name,
            mentee.MID AS MenteeMID,
            mentee.Name AS Mentee_Name,
            m.Start_Date,
            m.End_Date
        FROM Mentors m
        JOIN Lab_Member mentor ON m.MentorMID = mentor.MID
        JOIN Lab_Member mentee ON m.MenteeMID = mentee.MID
        JOIN Works wm ON m.MentorMID = wm.MID
        JOIN Works we ON m.MenteeMID = we.MID
        JOIN Project p ON wm.PID = p.PID AND we.PID = p.PID
        ORDER BY p.PID, mentor.Name, mentee.Name;
        """
        print_rows(self.db.fetch_all(query))
