CREATE DATABASE Hackathon_csdl;
USE Hackathon_csdl;

-- tạo bảng Users
CREATE TABLE Users(
      user_id varchar(5) NOT NULL PRIMARY KEY,
	  full_name varchar(100) NOT NULL,
      email varchar (100) NOT NULL UNIQUE,
      phone varchar (15) NOT NULL UNIQUE
);


-- tạo bảng Categories
CREATE TABLE Categories (
	   category_id varchar(5) NOT NULL PRIMARY KEY,
       category_name varchar(100) NOT NULL UNIQUE
  );


-- tạo bảng Books
CREATE TABLE Books (
	   book_id varchar(5) NOT NULL PRIMARY KEY,
       title varchar(100) NOT NULL UNIQUE,
       category_id varchar(5) NOT NULL,
       price DECIMAL(10,2) NOT NULL,
       stock int NOT NULL,
       FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);


-- tạo bảng Borrows
CREATE TABLE Borrows (
		borrow_id int NOT NULL PRIMARY KEY,
        user_id varchar(5) NOT NULL,
        FOREIGN KEY (user_id) REFERENCES Users(user_id),
        book_id varchar(5) NOT NULL,
        FOREIGN KEY (book_id) REFERENCES Books(book_id),
        statuss ENUM('Borrowing','Returned','Lost') NOT NULL,
        borrow_date DATE NOT NULL
);

-- Chèn bảng Users
INSERT INTO Users (user_id, full_name, email, phone) VALUES
('U01', 'Nguyễn Văn An', 'annguyen@gmail.com', '0912345678'),
('U02', 'Trần Thị Bích', 'bichtran@gmail.com', '0923456789'),
('U03', 'Lê Hoàng Minh', 'minhle@gmail.com', '0934567890'),
('U04', 'Phạm Thu Hà', 'hapham@gmail.com', '0945678901'),
('U05', 'Võ Quốc Huy', 'huyvo@gmail.com', '0956789012');


-- Chèn bảng Categories
INSERT INTO Categories (category_id, category_name) VALUES
('C01', 'IT'),
('C02', 'Literature'),
('C03', 'Science'),
('C04', 'History');


-- Chèn bảng Books
INSERT INTO Books (book_id, title, category_id, price, stock) VALUES
('B01', 'Clean Code', 'C01', '250000.00','10'),
('B02', 'Design Pattern', 'C01', '300000.00','5'),
('B03', 'Tat Den', 'C02', '50000.00','20'),
('B04', 'Universe ', 'C03', '150000.00','8'),
('B05', 'Sapiens', 'C04', '200000.00','15');


-- Chèn bảng Borrows
INSERT INTO Borrows (borrow_id, user_id, book_id, borrow_date, statuss) VALUES
('1', 'U01', 'B01', '2025-10-01','Borrowing'),
('2', 'U02', 'B03', '2025-10-02','Returned'),
('3', 'U03', 'B02', '2025-10-03','Returned'),
('4', 'U04', 'B05', '2025-10-04','Lost'),
('5', 'U05', 'B01', '2025-10-05','Borrowing');

SELECT 
UPDATE Users (user_id) ('u03')= '"0999999999"';
DELETE Borrows (statuss) ('Returned') 


-- truy vấn dữ liệu cơ bản















