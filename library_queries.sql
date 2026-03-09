CREATE DATABASE librarydb DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
Use librarydb;

SHOW TABLES;
	DESC Employees;
    DESC Bookcases;
    DESC Books;
    DESC BookCopies;
    DESC Customers;
    DESC Deposits;
    
    
CREATE TABLE IF NOT EXISTS Employees(
EmployeeId int unsigned Primary Key auto_increment,
EmployeeName varchar(128) NOT NULL,
NationalId varchar(30) NOT NULL UNIQUE,
Phone varchar(14) NOT NULL,
`Position` VARCHAR(128) NOT NULL,
Salary decimal(10,4),
CONSTRAINT chk_employeename CHECK(EmployeeName like 'a%' or EmployeeName like 'b%' or EmployeeName like 'c%' or
 EmployeeName like 'd%' or EmployeeName like 'e%' or EmployeeName like 'f%' or EmployeeName like 'g%' or EmployeeName like 'h%' or EmployeeName like 'i%' or
 EmployeeName like 'j%' or EmployeeName like 'k%' or EmployeeName like 'l%' or EmployeeName like 'm%' or EmployeeName like 'n%' or  EmployeeName like 'o%' or
 EmployeeName like 'p%' or EmployeeName like 'q%' or EmployeeName like 'r%' or EmployeeName like 's%' or EmployeeName like 't%' or EmployeeName like 'u%' or
 EmployeeName like 'w%' or   EmployeeName like 'y%' or EmployeeName like 'z%'),
CONSTRAINT chk_nationalid CHECK (nationalid like '____%')
);


INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Michael Johan','1399-1208-10','009371231','Receptionest',15000);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Sarah Johnson','1398-1230-01','0093713231','Cleaner',11000);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Hannah White','1298-1100-21','00937132531','Receptionest',13000);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Jack Sparrow','1399-1210-09','0091713231','Manager',21000);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('David Ali Agha','1385-1130-01','00937323','Security Guard',9000);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Lee Xiang','1392-1270-90','00937135723','Security Guard',9000);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Olivia Black','1321-1280-13','0093713751','Officer',8500);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Harly Queen','1398-1280-95','0093713228','Officer',8500);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Hassan Bismil','1300-1290-51','0093713771','Supplier',12000);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Belly Elish','1399-1270-21','0093813231','Supplier',10000);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Frank Johan','1388-1090-00','00938130031','Officer',8500);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Wiz Kalifa','1397-1370-09','00938110931','Officer',9000);
INSERT INTO Employees (EmployeeName,NationalId,Phone,`Position`,Salary) VALUES ('Maria Deebe','1399-1000-52','0093812731','Officer',9000);

SELECT * FROM Employees;








-- ############################################################################################################################################### --
	
CREATE TABLE IF NOT EXISTS BookCases(	
CaseNumber int PRIMARY KEY,
CaseCategory enum('Horror','Roman','Story','Religious','Kids','Short Story',
				'Language','Technology','Physics','Maths','History','Funny',
				'Cooking','Engineering','Medical','Astronomy','Science','Comic')
			NOT NULL UNIQUE,
BooksAmount int NULL,
CaseOfficer int unsigned,
CONSTRAINT fk_caseofficer FOREIGN KEY (CaseOfficer) REFERENCES Employees(EmployeeId) ON DELETE set null ON UPDATE cascade
);


DELIMITER $$

CREATE TRIGGER validate_officer_insert
BEFORE INSERT ON BookCases
FOR EACH ROW
BEGIN
    DECLARE emp_position VARCHAR(128);

    SELECT Employees.Position INTO emp_position
    FROM Employees
    WHERE Employeeid = NEW.CaseOfficer;

    -- Check if emp_position is NULL or not 'officer' (case insensitive)
    IF emp_position IS NULL OR LOWER(emp_position) != 'officer' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Only employees with officer position can be assigned to bookcases';
    END IF;
END$$

CREATE TRIGGER validate_officer_update
BEFORE UPDATE ON BookCases
FOR EACH ROW
BEGIN
    DECLARE emp_position VARCHAR(128);

    SELECT Employees.Position INTO emp_position
    FROM Employees
    WHERE Employeeid = NEW.CaseOfficer;

    -- Check if emp_position is NULL or not 'officer' (case insensitive)
    IF emp_position IS NULL OR LOWER(emp_position) != 'officer' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Only employees with officer position can be assigned to bookcases';
    END IF;
END$$

DELIMITER ;

    
INSERT INTO Bookcases values (101,5,NULL,7);
INSERT INTO Bookcases values (102,14,NULL,11);
INSERT INTO Bookcases values (103,6,NULL,11);
INSERT INTO Bookcases values (104,4,NULL,13);
INSERT INTO Bookcases values (105,2,NULL,12);
INSERT INTO Bookcases values (106,8,NULL,7);
INSERT INTO Bookcases values (107,7,NULL,12);
INSERT INTO Bookcases values (108,13,NULL,13);
INSERT INTO Bookcases values (109,12,NULL,8);
INSERT INTO Bookcases values (110,9,NULL,8);
INSERT INTO Bookcases values (111,3,NULL,7);
INSERT INTO Bookcases values (112,15,NULL,12);
INSERT INTO Bookcases values (113,16,NULL,13);
INSERT INTO Bookcases values (114,17,NULL,8);
INSERT INTO Bookcases values (115,11,NULL,7);
INSERT INTO Bookcases values (116,10,NULL,11);
INSERT INTO Bookcases values (117,18,NULL,11);

SELECT * FROM BookCases;

UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='Roman') WHERE CaseCategory = 'Roman';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='kids') WHERE CaseCategory = 'kids';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='engineering') WHERE CaseCategory = 'engineering';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='Short story') WHERE CaseCategory = 'Short story';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='religious') WHERE CaseCategory = 'religious';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='technology') WHERE CaseCategory = 'technology';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='Language') WHERE CaseCategory = 'Language';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='Cooking') WHERE CaseCategory = 'Cooking';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='funny') WHERE CaseCategory = 'funny';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='physics') WHERE CaseCategory = 'physics';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='story') WHERE CaseCategory = 'story';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='medical') WHERE CaseCategory = 'medical';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='astronomy') WHERE CaseCategory = 'astronomy';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='science') WHERE CaseCategory = 'science';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='history') WHERE CaseCategory = 'history';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='maths') WHERE CaseCategory = 'maths';
UPDATE BookCases SET BooksAmount=(SELECT COUNT(*) FROM Books WHERE Category='comic') WHERE CaseCategory = 'comic';







-- ############################################################################################################################################### --
	
CREATE TABLE IF NOT EXISTS Books(
BookId int PRIMARY KEY AUTO_INCREMENT,
BookTitle varchar(128) NOT NULL UNIQUE,
BookAuthor varchar(128) NOT NULL,
Category enum('Horror','Roman','Story','Religious','Kids','Short Story','Etc',
			'Language','Technology','Physics','Maths','History','Funny',
			'Cooking','Engineering','Medical','Astronomy','Science','Comic') 
			NOT NULL,
PublishDate DATE not null,
Price Decimal(7,3) NOT NULL,
CaseNumber int NOT NULL,
CONSTRAINT fk_casenumber FOREIGN KEY (CaseNumber) REFERENCES BookCases(CaseNumber),
CONSTRAINT chk_author CHECK(BookAuthor like 'a%' or BookAuthor like 'b%' or BookAuthor like 'c%' or
 BookAuthor like 'd%' or BookAuthor like 'e%' or BookAuthor like 'f%' or BookAuthor like 'g%' or BookAuthor like 'h%' or BookAuthor like 'i%' or
 BookAuthor like 'j%' or BookAuthor like 'k%' or BookAuthor like 'l%' or BookAuthor like 'm%' or BookAuthor like 'n%' or  BookAuthor like 'o%' or
 BookAuthor like 'p%' or BookAuthor like 'q%' or BookAuthor like 'r%' or BookAuthor like 's%' or BookAuthor like 't%' or BookAuthor like 'u%' or 
 BookAuthor like 'v%' or BookAuthor like 'w%' or BookAuthor like 'y%' or BookAuthor like 'z%')
);

INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Binawyan','Vector Hogo',2,'1990-01-10',500.00,105);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('History Of Islam','Bokhari','Religious','2020-01-01',530.00,104);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Alphabet','David Johan','Kids','2015-09-10',250.00,101);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Berserk','Charlie','Comic','2015-03-15',800.00,117);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Cinderela','Sophia','Story','2003-12-18',130.00,111);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('What is C++','Bjorne Strostrup','Technology','1998-05-23',700.00,106);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Java','Martin j.','Technology','2001-03-15',350.00,106);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Math for World','Suqarat','Maths','1899-10-20',900.00,116);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('History of Bamyan','Liam Xang','History','2009-01-01',300.00,115);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('What is World','Graham','Science','2000-11-28',390.00,114);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Love for Space','Marc Corleane','Astronomy','2015-01-09',800.00,113);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Snow White','Stephie','Comic','1987-01-19',300.00,117);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Anatomy of Us','Carlo Dr','Medical','2021-09-07',1000.00,112);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Hercules','Steve Clin','Story','1990-01-23',570.00,111);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Gravity!!!','Caroline','Physics','2000-01-07',1200.00,110);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('General Physic','Neoton','Physics','1870-10-21',900.00,110);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('100 Jokes','Clim Gray','Funny','2021-12-21',120.00,109);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Easy French','Mai Loreno','Language','2025-10-12',590.00,107);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Afghan food COOK','Ali Agha','Cooking','2021-12-21',300.00,108);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Silly Donkey','Johan','Funny','2000-03-10',200.00,109);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('7 Elfs','Steffie Steer','Short Story','1899-10-20',130.00,103);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('About Other Religions','Habib Khan','Religious','2000-03-10',500.00,104);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('100 Years Of Lonely','Corlando Jay','Roman','2025-10-12',1300.00,105);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Our Government','Wajita Primi','Funny','2013-10-05',300.00,109);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('How to Cook','Karma Singh','Cooking','2017-08-28',210.00,108);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Hardware Is EASY!!','David Bombal','Technology','2013-10-05',520.00,106);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('3 Years of Love','Seltin','Story','2020-01-17',300.00,111);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('What is Human','Abraham Gohan','Science','2017-08-28',700.00,114);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Being Silent','Creed Siren','Short Story','2021-11-13',200.00,103);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Map Draw Method','Priti','Engineering','2018-08-13',590.00,102);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Prince And Kingdom','Steve James','Kids','2023-12-12',190.00,101);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('How to fix a TV','Zig Jeager','Engineering','2009-12-15',350.00,102);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Dari In Past','Hamidullah','Language','2013-10-05',900.00,107);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Hitler','Hitler','Roman','1890-10-10',1200.00,105);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('Life Hacks','Smith Cleve','Physics','2000-03-10',830.00,110);
INSERT INTO Books (BookTitle,BookAuthor,Category,PublishDate,Price,CaseNumber) values ('What Are Human Senses','Alpha John','Medical','2010-09-30',790.00,112);

SELECT * FROM Books;






-- ############################################################################################################################################### --
	
CREATE TABLE IF NOT EXISTS BookCopies(
BookId int NOT NULL UNIQUE,
AmountOfCopies int UNSIGNED DEFAULT'5',
CONSTRAINT fk_bookid FOREIGN KEY(BookId) references Books(Bookid)
);

INSERT INTO BookCopies VALUES (1,3),(2,5),(3,4),(4,9),(5,3),(6,9),(7,4),(8,5),(9,3),(10,5),(11,9),(12,10),(13,4),(14,3),
(15,7),(16,2),(17,1),(18,9),(19,9),(20,5),(21,3),(22,9),(23,5),(24,4),(25,3),(26,9),(27,8),(28,3),(29,3),(30,10),(31,5),(32,1),(33,8),(34,5),(35,3),(36,9);

SELECT * FROM BookCopies;






-- ############################################################################################################################################### --
	
CREATE TABLE IF NOT EXISTS Customers(
CustomerId int PRIMARY KEY auto_increment,
CustomerName varchar(128) not null,
CustomerPhone varchar(15) NULL unique,
CustomerAddress varchar(128) NULL,
CONSTRAINT chk_phone CHECK (CustomerPhone LIKE '07________' OR CustomerPhone LIKE '00937________')
);

INSERT INTO Customers (customername,customerphone,customeraddress) values ('Aziz',NULL,NULL),
('Reza','0712312312',NULL),('Jamal','0712332215','KhairKhana Kabul'),('Aryan',NULL,'Sarak-5 Kabul'),('Azim',NULL,NULL),
('IrshadUldin','0093723123900','Kote-Sangi Kabul'),('Hakim',NULL,NULL),('AbdulRahman',NULL,'Traffic Square'),('Hamidullah',NULL,NULL),
('Seyar','0789123123',null),('Murtaza','0757898912','Barchi Kabul');

SELECT * FROM Customers;






-- ############################################################################################################################################### --
	
CREATE TABLE IF NOT EXISTS Deposits(
DepositId int primary KEY auto_increment,
BookId int NOT NULL,
CustomerId int NOT NULL,
DepositDate date NULL default(curdate()),
DeadLine date NOT NULL,
RentPrice decimal(7,3) NOT NULL,
IsReturned enum('1','0') NOT NULL DEFAULT'0',
CONSTRAINT fk_customeriddeposite FOREIGN KEY (customerid) references Customers(customerid) on delete no action on update cascade,
CONSTRAINT fk_bookiddeposite FOREIGN KEY (bookid) references books(bookid) on delete no action on update cascade
);


INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (3,11,curdate()+1,50,'0');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (12,1,curdate()+2,100,'1');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (20,3,curdate()+1,30,'1');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (29,5,curdate()+1,50,'0');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (11,9,curdate()+2,120,'1');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (31,8,curdate()+5,220,'0');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (25,7,curdate()+2,110,'1');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (10,4,curdate()+1,70,'1');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (15,3,curdate()+2,180,'0');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (6,6,curdate()+2,90,'0');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (8,5,curdate()+5,250,'0');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (13,2,curdate()+2,100,'0');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (19,1,curdate()+3,130,'0');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (24,7,curdate()+1,70,'1');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (33,9,curdate()+5,300,'0');
INSERT INTO DEPOSITS (bookid,customerid,deadline,rentprice,isreturned) values (26,7,curdate()+2,150,'1');

SELECT * FROM Deposits;

COMMIT;