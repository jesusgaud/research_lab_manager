DROP DATABASE IF EXISTS research_lab_manager;
CREATE DATABASE research_lab_manager;
USE research_lab_manager;

CREATE TABLE Lab_Member (
    MID INT PRIMARY KEY,
    Name VARCHAR(200) NOT NULL,
    Join_Date DATE NOT NULL
);

CREATE TABLE Student (
    MID INT PRIMARY KEY,
    SID VARCHAR(50) NOT NULL UNIQUE,
    Level VARCHAR(50) NOT NULL,
    Major VARCHAR(100) NOT NULL,
    FOREIGN KEY (MID) REFERENCES Lab_Member(MID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Collaborator (
    MID INT PRIMARY KEY,
    Affiliation VARCHAR(200) NOT NULL,
    CV TEXT,
    FOREIGN KEY (MID) REFERENCES Lab_Member(MID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Faculty (
    MID INT PRIMARY KEY,
    Department VARCHAR(200) NOT NULL,
    FOREIGN KEY (MID) REFERENCES Lab_Member(MID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Project (
    PID INT PRIMARY KEY,
    Title VARCHAR(250) NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Planned_Duration INT NOT NULL,
    Status VARCHAR(20) NOT NULL,
    LeaderMID INT NOT NULL,
    FOREIGN KEY (LeaderMID) REFERENCES Faculty(MID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CHECK (End_Date IS NULL OR End_Date >= Start_Date),
    CHECK (Planned_Duration > 0),
    CHECK (Status IN ('active', 'completed', 'paused'))
);

CREATE TABLE Grant_Table (
    GID INT PRIMARY KEY,
    Agency VARCHAR(200) NOT NULL,
    Budget DECIMAL(12,2) NOT NULL,
    Start_Date DATE NOT NULL,
    Exp_Duration INT NOT NULL,
    PID INT NOT NULL UNIQUE,
    FOREIGN KEY (PID) REFERENCES Project(PID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CHECK (Budget > 0),
    CHECK (Exp_Duration > 0)
);

CREATE TABLE Equipment (
    EID INT PRIMARY KEY,
    Name VARCHAR(200) NOT NULL,
    Type VARCHAR(100) NOT NULL,
    Manual TEXT
);

CREATE TABLE Device (
    EID INT NOT NULL,
    DID INT NOT NULL,
    Status VARCHAR(20) NOT NULL,
    Purch_Date DATE NOT NULL,
    PRIMARY KEY (EID, DID),
    FOREIGN KEY (EID) REFERENCES Equipment(EID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CHECK (Status IN ('available', 'in use', 'retired'))
);

CREATE TABLE Publication (
    PubID INT PRIMARY KEY,
    Title VARCHAR(300) NOT NULL,
    Pub_Date DATE NOT NULL,
    Venue VARCHAR(200) NOT NULL,
    DOI VARCHAR(200) UNIQUE
);

CREATE TABLE Works (
    MID INT NOT NULL,
    PID INT NOT NULL,
    Hours DECIMAL(5,2) NOT NULL,
    Role VARCHAR(100) NOT NULL,
    PRIMARY KEY (MID, PID),
    FOREIGN KEY (MID) REFERENCES Lab_Member(MID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (PID) REFERENCES Project(PID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CHECK (Hours >= 0)
);

CREATE TABLE Publishes (
    MID INT NOT NULL,
    PubID INT NOT NULL,
    PRIMARY KEY (MID, PubID),
    FOREIGN KEY (MID) REFERENCES Lab_Member(MID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (PubID) REFERENCES Publication(PubID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Is_Used (
    EID INT NOT NULL,
    DID INT NOT NULL,
    MID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Purpose VARCHAR(250) NOT NULL,
    PRIMARY KEY (EID, DID, MID, Start_Date),
    FOREIGN KEY (EID, DID) REFERENCES Device(EID, DID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (MID) REFERENCES Lab_Member(MID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CHECK (End_Date IS NULL OR End_Date >= Start_Date)
);

CREATE TABLE Mentors (
    MentorMID INT NOT NULL,
    MenteeMID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    PRIMARY KEY (MentorMID, MenteeMID, Start_Date),
    FOREIGN KEY (MentorMID) REFERENCES Lab_Member(MID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (MenteeMID) REFERENCES Lab_Member(MID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CHECK (End_Date IS NULL OR End_Date >= Start_Date)
);
