# Student Database - SQL Project

A beginner SQL project simulating a school database with students, courses, 
enrollments, and grades. Built using SQLite and DB Browser for SQLite.

## Project Structure
- `schema_and_data.sql` – full database schema + sample data
- `queries.sql` – all analysis queries, organized by difficulty
- `student_db.sqlite` – the actual database file

## Database Schema

**students** — student_id, first_name, last_name, email, enrollment_date  
**courses** — course_id, course_name, credits  
**enrollments** — enrollment_id, student_id, course_id, enrollment_date (junction table)  
**grades** — grade_id, enrollment_id, grade, exam_date  

## Concepts Covered
- Database design & relationships (one-to-many, junction tables)
- Primary & foreign keys, constraints (CHECK, UNIQUE, NOT NULL)
- JOINs (INNER JOIN across multiple tables)
- Aggregate functions (COUNT, AVG)
- GROUP BY / HAVING
- CASE statements
- Window functions (RANK)

## Example Queries
See `queries.sql` for the full list. Highlights include:
- Average grade per course
- Each student's overall average grade
- Ranking students within each course using `RANK() OVER (PARTITION BY ...)`

## Tools Used
- SQLite
- DB Browser for SQLite