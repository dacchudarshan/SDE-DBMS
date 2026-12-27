USE lms;
GO

-- STEP 1: Insert Students values
INSERT INTO dbo.Students
(StudentID, StudentName, CGPA, PhoneNumber, EmailId)
VALUES
(1, 'Darshan', 8.50, '9876543210', 'darshan@gmail.com'),
(2, 'Rahul', 8.20, '9876543211', 'rahul@gmail.com'),
(null,  'saradha', 9.00, '9876543212', 'amit@gmail.com');
GO

SELECT * FROM Students 

SELECT * FROM dbo.Certificate;
GO

INSERT INTO dbo.Certificate
VALUES
(1, 101, GETDATE()),
(2, 102, GETDATE()),
(3, 103, GETDATE());
GO