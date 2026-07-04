BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "courses" (
	"course_id"	INTEGER,
	"course_name"	TEXT NOT NULL,
	"credits"	INTEGER CHECK("credits" > 0),
	PRIMARY KEY("course_id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "enrollments" (
	"enrollment_id"	INTEGER,
	"student_id"	INTEGER,
	"course_id"	INTEGER,
	"enrollment_date"	date,
	PRIMARY KEY("enrollment_id" AUTOINCREMENT),
	FOREIGN KEY("course_id") REFERENCES "courses"("course_id"),
	FOREIGN KEY("student_id") REFERENCES "students"("student_id")
);
CREATE TABLE IF NOT EXISTS "grades" (
	"grade_id"	INTEGER,
	"enrollment_id"	INTEGER,
	"grade"	REAL CHECK("grade" >= 0 AND "grade" <= 100),
	"exam_date"	DATE,
	PRIMARY KEY("grade_id" AUTOINCREMENT),
	FOREIGN KEY("enrollment_id") REFERENCES "enrollments"("enrollment_id")
);
CREATE TABLE IF NOT EXISTS "students" (
	"student_id"	INTEGER,
	"first_name"	TEXT NOT NULL,
	"last_name"	TEXT NOT NULL,
	"email"	TEXT UNIQUE,
	"enrollment_date"	date,
	PRIMARY KEY("student_id" AUTOINCREMENT)
);
INSERT INTO "courses" VALUES (1,'Introduction to SQL',3);
INSERT INTO "courses" VALUES (2,'Data Structures',4);
INSERT INTO "courses" VALUES (3,'Calculus I',4);
INSERT INTO "courses" VALUES (4,'English Composition',2);
INSERT INTO "courses" VALUES (5,'Physics I',3);
INSERT INTO "enrollments" VALUES (1,1,1,'2023-09-05');
INSERT INTO "enrollments" VALUES (2,1,3,'2023-09-05');
INSERT INTO "enrollments" VALUES (3,2,1,'2023-09-06');
INSERT INTO "enrollments" VALUES (4,2,2,'2023-09-06');
INSERT INTO "enrollments" VALUES (5,3,3,'2023-09-10');
INSERT INTO "enrollments" VALUES (6,3,4,'2023-09-10');
INSERT INTO "enrollments" VALUES (7,4,1,'2024-01-20');
INSERT INTO "enrollments" VALUES (8,4,5,'2024-01-20');
INSERT INTO "enrollments" VALUES (9,5,2,'2024-01-22');
INSERT INTO "enrollments" VALUES (10,5,4,'2024-01-22');
INSERT INTO "enrollments" VALUES (11,6,3,'2024-02-15');
INSERT INTO "enrollments" VALUES (12,6,5,'2024-02-15');
INSERT INTO "grades" VALUES (1,1,85.0,'2023-12-15');
INSERT INTO "grades" VALUES (2,2,78.0,'2023-12-18');
INSERT INTO "grades" VALUES (3,3,92.0,'2023-12-15');
INSERT INTO "grades" VALUES (4,4,88.0,'2023-12-20');
INSERT INTO "grades" VALUES (5,5,74.0,'2023-12-16');
INSERT INTO "grades" VALUES (6,6,95.0,'2023-12-19');
INSERT INTO "grades" VALUES (7,7,81.0,'2024-05-10');
INSERT INTO "grades" VALUES (8,8,69.0,'2024-05-12');
INSERT INTO "grades" VALUES (9,9,90.0,'2024-05-11');
INSERT INTO "grades" VALUES (10,10,77.0,'2024-05-13');
INSERT INTO "grades" VALUES (11,11,83.0,'2024-05-14');
INSERT INTO "grades" VALUES (12,12,88.0,'2024-05-15');
INSERT INTO "students" VALUES (1,'Sarah','Ahmed','sara.ahmed@email.com','2023-09-01');
INSERT INTO "students" VALUES (2,'Omar','Khalid','omar.khalid@email.com','2023-09-01');
INSERT INTO "students" VALUES (3,'Layla','Hassan','layla.hassan@email.com','2023-09-05');
INSERT INTO "students" VALUES (4,'Yousef','Nasser','yousef.nasser@email.com','2024-01-15');
INSERT INTO "students" VALUES (5,'Mona','Saleh','mona.saleh@email.com','2024-01-15');
INSERT INTO "students" VALUES (6,'Fahad','Ali','fahad.ali@email.com','2024-02-10');
COMMIT;
