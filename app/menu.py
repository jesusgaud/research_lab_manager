from app.database import Database
from app.member_service import MemberService
from app.project_service import ProjectService
from app.equipment_service import EquipmentService
from app.reporting_service import ReportingService


class Menu:
    def __init__(self):
        db = Database()
        self.member_service = MemberService(db)
        self.project_service = ProjectService(db)
        self.equipment_service = EquipmentService(db)
        self.reporting_service = ReportingService(db)

    def run(self):
        while True:
            print("""
Research Lab Manager

1. Project and Member Management
2. Equipment Usage Tracking
3. Grant and Publication Reporting
4. Run Demo Report Suite
5. Exit
""")
            choice = input("Select option: ").strip()

            if choice == "1":
                self.project_member_menu()
            elif choice == "2":
                self.equipment_menu()
            elif choice == "3":
                self.reporting_menu()
            elif choice == "4":
                self.reporting_service.run_demo_report_suite()
            elif choice == "5":
                print("Exiting Research Lab Manager.")
                break
            else:
                print("Invalid option.")

    def project_member_menu(self):
        while True:
            print("""
Project and Member Management

1. List all members
2. Search member by ID
3. Add student
4. Add faculty
5. Add collaborator
6. Update member
7. Remove member
8. List all projects
9. Search project by ID
10. Add project
11. Update project status
12. Remove project
13. Display project status
14. Show members who worked on projects funded by a grant
15. Show mentorship relations among members who worked on same project
16. Back
""")
            choice = input("Select option: ").strip()

            if choice == "1":
                self.member_service.list_members()
            elif choice == "2":
                self.member_service.search_member()
            elif choice == "3":
                self.member_service.add_student()
            elif choice == "4":
                self.member_service.add_faculty()
            elif choice == "5":
                self.member_service.add_collaborator()
            elif choice == "6":
                self.member_service.update_member()
            elif choice == "7":
                self.member_service.remove_member()
            elif choice == "8":
                self.project_service.list_projects()
            elif choice == "9":
                self.project_service.search_project()
            elif choice == "10":
                self.project_service.add_project()
            elif choice == "11":
                self.project_service.update_project_status()
            elif choice == "12":
                self.project_service.remove_project()
            elif choice == "13":
                self.project_service.display_project_status()
            elif choice == "14":
                self.project_service.members_by_grant()
            elif choice == "15":
                self.project_service.mentorship_same_project()
            elif choice == "16":
                break
            else:
                print("Invalid option.")

    def equipment_menu(self):
        while True:
            print("""
Equipment Usage Tracking

1. List all equipment
2. Show status of a piece of equipment
3. Add equipment
4. Add device
5. Add equipment usage
6. Update device status
7. Close equipment usage
8. Remove equipment usage
9. Show current users of equipment and their projects
10. Back
""")
            choice = input("Select option: ").strip()

            if choice == "1":
                self.equipment_service.list_equipment()
            elif choice == "2":
                self.equipment_service.show_equipment_status()
            elif choice == "3":
                self.equipment_service.add_equipment()
            elif choice == "4":
                self.equipment_service.add_device()
            elif choice == "5":
                self.equipment_service.add_usage()
            elif choice == "6":
                self.equipment_service.update_device_status()
            elif choice == "7":
                self.equipment_service.close_usage()
            elif choice == "8":
                self.equipment_service.remove_usage()
            elif choice == "9":
                self.equipment_service.current_users_by_equipment()
            elif choice == "10":
                break
            else:
                print("Invalid option.")

    def reporting_menu(self):
        while True:
            print("""
Grant and Publication Reporting

1. Top 5 projects by total grant funding
2. Mentor(s) whose mentees produced the most publications
3. Student publications per major and publication year
4. Projects ended before date X and number of grants
5. Three most productive student publication years
6. Back
""")
            choice = input("Select option: ").strip()

            if choice == "1":
                self.reporting_service.top_funded_projects()
            elif choice == "2":
                self.reporting_service.most_productive_mentors()
            elif choice == "3":
                self.reporting_service.student_publications_by_major_year()
            elif choice == "4":
                self.reporting_service.projects_ended_before_date()
            elif choice == "5":
                self.reporting_service.top_student_publication_years()
            elif choice == "6":
                break
            else:
                print("Invalid option.")
