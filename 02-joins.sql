CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    branch VARCHAR(50)
);

CREATE TABLE internship(
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(100),
    role VARCHAR(50),
    stipend INT CHECK (stipend > 1000),
    status VARCHAR(20) CHECK(status IN('selected', 'pending', 'rejected')),
    student_id INT REFERENCES students(id) ON DELETE SET NULL
);


INSERT INTO students (name, email, branch)
VALUES
('eren', 'eren@gmail.com', 'Computer Science'),
('Priya Verma', 'priya.verma@gmail.com', 'Information Technology'),
('Rahul Singh', 'rahul.singh@gmail.com', 'Mechanical'),
('Neha Gupta', 'neha.gupta@gmail.com', 'Electrical'),
('Vikas Kumar', 'vikas.kumar@gmail.com', 'Civil'),
('Anjali Patel', 'anjali.patel@gmail.com', 'Computer Science'),
('Rohit Yadav', 'rohit.yadav@gmail.com', 'Mechanical'),
('Sneha Mishra', 'sneha.mishra@gmail.com', 'Information Technology'),
('Arjun Mehta', 'arjun.mehta@gmail.com', 'Electrical'),
('Kavya Jain', 'kavya.jain@gmail.com', 'Computer Science'),
('Deepak Joshi', 'deepak.joshi@gmail.com', 'Civil'),
('Pooja Agarwal', 'pooja.agarwal@gmail.com', 'Information Technology'),
('Mohit Chauhan', 'mohit.chauhan@gmail.com', 'Mechanical'),
('Riya Kapoor', 'riya.kapoor@gmail.com', 'Computer Science'),
('Saurabh Sharma', 'saurabh.sharma@gmail.com', 'Electrical');


INSERT INTO internship (
    company_name,
    role,
    stipend,
    status,
    student_id
)
VALUES
('Google', 'Software Engineer Intern', 50000, 'selected', 1),
('Microsoft', 'Backend Intern', 45000, 'pending', 2),
('Amazon', 'SDE Intern', 40000, 'selected', 3),
('Flipkart', 'Frontend Intern', 25000, 'rejected', 4),
('Zomato', 'Data Analyst Intern', 20000, 'selected', 5),

('Paytm', 'Backend Intern', 30000, 'pending', 1),     
('Swiggy', 'Software Engineer Intern', 35000, 'selected', 2), 

('Infosys', 'Java Intern', 18000, 'selected', 6),
('TCS', 'Web Developer Intern', 15000, 'pending', 7),
('Wipro', 'QA Intern', 12000, 'rejected', 8),

('Adobe', 'Software Engineer Intern', 55000, 'selected', 9),
('Oracle', 'Database Intern', 32000, 'pending', 10),

('IBM', 'Cloud Intern', 28000, 'selected', 11),
('Deloitte', 'Business Analyst Intern', 22000, 'pending', 12),

('Accenture', 'Full Stack Intern', 25000, 'selected', 13),
('Capgemini', 'Java Intern', 18000, 'rejected', 14),

('Zoho', 'Backend Intern', 27000, 'selected', 15),
('NVIDIA', 'AI Intern', 60000, 'pending', 15); 


SELECT * FROM internship;

SELECT * FROM students;

DELETE FROM students WHERE id = 15


SELECT students.id,
students.name,
students.branch,
internship.company_name,
internship.role,
internship.stipend
FROM students
INNER JOIN 
internship ON students.id = internship.student_id;

SELECT s.id,
s.name,
s.branch,
i.company_name,
i.role,
i.stipend
FROM students AS s
INNER JOIN 
internship AS i ON s.id = i.student_id;


SELECT s.*,
i.*
FROM students AS s
INNER JOIN 
internship AS i ON s.id = i.student_id;


SELECT s.name,
s.branch,
i.company_name,
i.stipend
FROM students AS s
RIGHT JOIN 
internship AS i ON s.id = i.student_id;

SELECT s.name,
s.branch,
i.company_name,
i.stipend
FROM students AS s
LEFT JOIN 
internship AS i ON s.id = i.student_id;


SELECT s.name,
s.branch,
i.company_name,
i.stipend
FROM students AS s
FULL OUTER JOIN 
internship AS i ON s.id = i.student_id;

