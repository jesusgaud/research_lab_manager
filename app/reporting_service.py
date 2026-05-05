from app.input_utils import get_date, print_rows


class ReportingService:
    def __init__(self, db):
        self.db = db

    def top_funded_projects(self):
        query = """
        SELECT
            p.PID,
            p.Title,
            SUM(g.Budget) AS Total_Funding
        FROM Project p
        JOIN Grant_Table g ON p.PID = g.PID
        GROUP BY p.PID, p.Title
        ORDER BY Total_Funding DESC
        LIMIT 5;
        """
        print_rows(self.db.fetch_all(query))

    def most_productive_mentors(self):
        query = """
        WITH MentorPublicationCounts AS (
            SELECT
                m.MentorMID,
                mentor.Name AS Mentor_Name,
                COUNT(DISTINCT pub.PubID) AS Mentee_Publication_Count
            FROM Mentors m
            JOIN Lab_Member mentor ON m.MentorMID = mentor.MID
            JOIN Publishes pub ON m.MenteeMID = pub.MID
            GROUP BY m.MentorMID, mentor.Name
        ),
        MaxCount AS (
            SELECT MAX(Mentee_Publication_Count) AS Max_Publications
            FROM MentorPublicationCounts
        )
        SELECT
            mpc.MentorMID,
            mpc.Mentor_Name,
            mpc.Mentee_Publication_Count
        FROM MentorPublicationCounts mpc
        JOIN MaxCount mc
          ON mpc.Mentee_Publication_Count = mc.Max_Publications;
        """
        print_rows(self.db.fetch_all(query))

    def student_publications_by_major_year(self):
        query = """
        SELECT
            s.Major,
            YEAR(p.Pub_Date) AS Publication_Year,
            COUNT(DISTINCT p.PubID) AS Total_Publications
        FROM Student s
        JOIN Publishes pub ON s.MID = pub.MID
        JOIN Publication p ON pub.PubID = p.PubID
        GROUP BY s.Major, YEAR(p.Pub_Date)
        ORDER BY Publication_Year, s.Major;
        """
        print_rows(self.db.fetch_all(query))

    def projects_ended_before_date(self):
        date_value = get_date("Enter date X YYYY-MM-DD: ")
        query = """
        SELECT
            p.PID,
            p.Title,
            p.End_Date,
            COUNT(g.GID) AS Number_Of_Grants
        FROM Project p
        LEFT JOIN Grant_Table g ON p.PID = g.PID
        WHERE p.End_Date < %s
        GROUP BY p.PID, p.Title, p.End_Date
        ORDER BY p.End_Date;
        """
        print_rows(self.db.fetch_all(query, (date_value,)))

    def top_student_publication_years(self):
        query = """
        SELECT
            YEAR(p.Pub_Date) AS Publication_Year,
            COUNT(DISTINCT p.PubID) AS Student_Publication_Count
        FROM Student s
        JOIN Publishes pub ON s.MID = pub.MID
        JOIN Publication p ON pub.PubID = p.PubID
        GROUP BY YEAR(p.Pub_Date)
        ORDER BY Student_Publication_Count DESC, Publication_Year DESC
        LIMIT 3;
        """
        print_rows(self.db.fetch_all(query))

    def run_demo_report_suite(self):
        print("\nTop 5 funded projects")
        self.top_funded_projects()

        print("\nMost productive mentors")
        self.most_productive_mentors()

        print("\nStudent publications by major and year")
        self.student_publications_by_major_year()

        print("\nTop student publication years")
        self.top_student_publication_years()
