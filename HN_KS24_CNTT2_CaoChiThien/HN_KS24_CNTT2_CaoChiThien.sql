CREATE DATABASE enrollCourse;
USE enrollCourse;
CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    phone VARCHAR(10) UNIQUE
);
CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    credit INT NOT NULL,
    CHECK (credit > 0)
);
CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    grade DECIMAL(4,2) DEFAULT 0,
    PRIMARY KEY (student_id,course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
INSERT INTO Student (student_id,full_name,email,phone) VALUES 
("SV1","Cao Chi Thien","cct@gmail.com","0912345678"),
("SV2","Ngo Trung Chien","ntc@gmail.com","0912345677"),
("SV3","Do Duc Manh","ddm@gmail.com","0912345676"),
("SV4","Vu Duc Huy Hoang","vdhh@gmail.com","0912345675"),
("SV5","Dang Thanh Binh","dtt@gmail.com","0912345674");
INSERT INTO Course (course_id,course_name,credit) VALUES 
("KH1", "Co so du lieu", 3),
("KH2", "Lap trinh Java", 4),
("KH3", "Mạng máy tính", 3),
("KH4", "Thiet ke he thong", 3),
("KH5", "Lap trinh C", 3);
INSERT INTO Enrollment (student_id,course_id,grade) VALUES
("SV1","KH1",7),
("SV1","KH2",8),
("SV2","KH1",9.5),
("SV2","KH2",9),
("SV2","KH3",10);
UPDATE Enrollment
SET grade=9
WHERE student_id="SV2" AND course_id="KH3";
SELECT full_name,email,phone FROM Student;
DELETE FROM Course WHERE course_id="KH1";
-- Báo lỗi vì khóa học KH1 đang được sử dụng trong bảng Enrollment thông qua ràng buộc FOREIGN KEY, nên không thể xóa để đảm bảo toàn vẹn dữ liệu
