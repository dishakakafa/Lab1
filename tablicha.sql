CREATE TABLE Teachers (
    Teacher_ID SERIAL PRIMARY KEY,
    Last_Name VARCHAR(50) NOT NULL,
    First_Name VARCHAR(50) NOT NULL,
    Middle_Name VARCHAR(50),
    Education TEXT,
    Experience_Years INT,
    Department_Number INT,
    Contact_Phone VARCHAR(20)
);

CREATE TABLE Groups (
    Group_Number VARCHAR(20) PRIMARY KEY,
    Max_Students INT NOT NULL,
    Faculty_Code INT,
    Curator_ID INT,
    FOREIGN KEY (Curator_ID) REFERENCES Teachers(Teacher_ID)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);