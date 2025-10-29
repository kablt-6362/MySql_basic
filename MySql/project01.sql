CREATE DATABASE foodfight;
USE foodfight;

CREATE TABLE User(
	id INT PRIMARY KEY AUtO_INCREMENT,
    email VARCHAR(50),
    password INT,
    phone INT,
    user_rank char
);
SELECT*FROM user;

CREATE TABLE Business_user(
	id INt PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    email VARCHAR(50),
    password INT,
    phone INT,
    business_number INT,
    business_name VARCHAR(50)
);
-- ALTER TABLE business_user MODIFY business_name  VARCHAR(50);
-- INSERT INTO business_user (name,email,password,phone,business_number,business_name) 
-- VALUES ('Yark','store17@gmail.com',5002,50000002,360772,'하림');
SELECT*FROM business_user;

CREATE TABLE store(
	id INT PRIMARY KEY AUTO_INCREMENT,
    b_u_id INT,
    storename VARCHAR(50),
    address VARCHAR(100),
    intro TEXT,
    info TEXT,
    FOREIGN KEY (b_u_id) REFERENCES Business_user(id)
);
-- INSERT INTO store (b_u_id,storename,address,intro,info) VALUES (2,'남도횟집','서울마천동','초밥과 우동으로','호주');
SELECT*FROM store;

CREATE TABLE menu_category(
	id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50),
    store_id int,
    FOREIGN KEY (store_id) REFERENCES store(id)
);
 INSERT INTO menu_category (category_name,store_id) VALUES ('아이스크림',1);
SELECT*FROM menu_category;
CREATE TABLE menu (
	id INT PRIMARY KEY AUTO_INCREMENT,
    category_id INT,
    name VARCHAR(50),
    descroption VARCHAR(50),
    img VARCHAR(50),
    stock INT,
    price int,
    FOREIGN KEY (category_id) REFERENCES menu_category(id)
);
INSERT INTO menu(category_id,name,descroption,img,stock,price) VALUES(2,'트러플머쉬럼와퍼','버섯향포함','햄버거사진',40,10500);
SELECT*FROM menu;
