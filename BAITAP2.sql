SELECT 
    Courses.CourseName, 
    Instructors.InstructorName
FROM Courses
LEFT JOIN Instructors ON Courses.InstructorID = Instructors.InstructorID;

SELECT * FROM Students 
WHERE YEAR(DateOfBirth) = 2005;

SELECT 
    Students.StudentName, 
    Students.StudentID, 
    Grades.ExamScore
FROM Students
JOIN Grades ON Students.StudentID = Grades.StudentID
JOIN Subjects ON Grades.SubjectID = Subjects.SubjectID
WHERE Subjects.SubjectName = 'Web Programming'
ORDER BY Grades.ExamScore DESC;

SELECT 
    Students.StudentName, 
    Courses.CourseName, 
    Instructors.InstructorName
FROM Students
JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
JOIN Courses ON Enrollments.CourseID = Courses.CourseID
JOIN Instructors ON Courses.InstructorID = Instructors.InstructorID;