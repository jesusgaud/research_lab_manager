# Research Lab Manager

## Overview

The Research Lab Manager is a professional-grade database application
built using MySQL and Python. It enables efficient management of lab
members, projects, equipment usage, grants, and publications through a
structured relational database and a command-line interface.

------------------------------------------------------------------------

## Project Structure

    research_lab_manager/
        README.md
        requirements.txt
        config.py
        main.py

        sql/
            01_create_schema.sql
            02_insert_sample_data.sql
            03_queries.sql
            04_drop_schema.sql

        app/
            database.py
            menu.py
            member_service.py
            project_service.py
            equipment_service.py
            reporting_service.py
            input_utils.py

        docs/
            Deliverable3_Report.pdf
            screenshots/

------------------------------------------------------------------------

## Setup Instructions

### 1. Install Requirements

-   Python 3.x
-   MySQL Server 8.x
-   MySQL Workbench (recommended)

### 2. Install Python Dependencies

``` bash
pip install -r requirements.txt
```

------------------------------------------------------------------------

## Database Setup

### Step 1: Create Schema

Run:

    sql/01_create_schema.sql

### Step 2: Insert Sample Data

Run:

    sql/02_insert_sample_data.sql

### Step 3: Verify Data

(Optional)

    sql/03_queries.sql

### Step 4: Cleanup (Optional)

    sql/04_drop_schema.sql

------------------------------------------------------------------------

## Running the Application

From project root:

``` bash
python main.py
```

------------------------------------------------------------------------

## Application Features

-   Project and Member Management
-   Equipment Usage Tracking
-   Grant and Publication Reporting
-   Demo Report Suite

------------------------------------------------------------------------

## Demo Instructions

1.  Launch the application:

```{=html}
<!-- -->
```
    python main.py

2.  Navigate menu options:

-   Option 1 → Member & Project Queries
-   Option 2 → Equipment Tracking
-   Option 3 → Grants & Publications
-   Option 4 → Demo Report Suite

------------------------------------------------------------------------

## Demo IDs

Use these for testing:

-   Member ID: 1
-   Project ID: 101
-   Equipment ID: 301
-   Grant ID: 201

------------------------------------------------------------------------

## Required Dependencies

-   mysql-connector-python

------------------------------------------------------------------------

## Notes

-   Ensure MySQL server is running
-   Update `config.py` with your database credentials
-   Default connection uses:
    -   Host: localhost
    -   Port: 3306
    -   User: root

------------------------------------------------------------------------

## Author

Jesus Gaud

------------------------------------------------------------------------

## License

MIT License
