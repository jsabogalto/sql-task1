CREATE TABLE IF NOT EXISTS students(
    student_id INTEGER UNSIGNED NOT NULL PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(12),
    create_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS books_categories (
    book_category_id INTEGER UNSIGNED NOT NULL PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    create_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS books (
    book_id INTEGER UNSIGNED NOT NULL PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(300) NOT NULL,
    author VARCHAR(100) NOT NULL,
    isbn VARCHAR(100) NOT NULL UNIQUE,
    book_category_id INTEGER UNSIGNED NOT NULL,
    year_of_publication INT(4) UNSIGNED NOT NULL,
    status ENUM("available", "loan") NOT NULL DEFAULT "available",
    create_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS loans (
    loan_id INTEGER UNSIGNED NOT NULL PRIMARY KEY AUTO_INCREMENT,
    student_id INTEGER UNSIGNED NOT NULL,
    loan_date DATE DEFAULT (CURRENT_DATE),
    estimated_return_date DATE AS (DATE_ADD(loan_date, INTERVAL 15 DAY)) STORED,
    actual_return_date DATE AS (DATE_ADD(loan_date, INTERVAL 15 DAY)) STORED,
    total_books INTEGER UNSIGNED NOT NULL DEFAULT 0,
    create_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE IF NOT EXISTS loan_books (
    loan_book_id INTEGER UNSIGNED NOT NULL PRIMARY KEY AUTO_INCREMENT,
    book_id INTEGER UNSIGNED NOT NULL,
    loan_id INTEGER UNSIGNED NOT NULL,
    create_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, 
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id) ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE IF NOT EXISTS shelfs_categories (
    shelf_category_id INTEGER UNSIGNED NOT NULL PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    update_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS shelfs (
    shelf_id INTEGER UNSIGNED NOT NULL PRIMARY KEY AUTO_INCREMENT,
    shelf_category_id INTEGER UNSIGNED NOT NULL,
    location VARCHAR(100) NOT NULL,
    material VARCHAR(100) NOT NULL,
    total_books INTEGER UNSIGNED NOT NULL DEFAULT 0,
    create_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (shelf_category_id) REFERENCES shelfs_categories(shelf_category_id) ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE IF NOT EXISTS shelfs_books (
    shelf_book_id INTEGER UNSIGNED NOT NULL PRIMARY KEY AUTO_INCREMENT,
    shelf_id INTEGER UNSIGNED NOT NULL,
    book_id INTEGER UNSIGNED NOT NULL,
    create_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    update_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (shelf_id) REFERENCES shelfs(shelf_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE ON UPDATE CASCADE
);
--records-students
INSERT INTO students (name, email, phone_number) VALUES
('Ana Torres', 'ana.torres@example.com', '5551234567'),
('Luis Martínez', 'luis.martinez@example.com', '5559876543'),
('María López', 'maria.lopez@example.com', '5554567890'),
('Carlos Fernández', 'carlos.fernandez@example.com', '5553219876'),
('Laura Gómez', 'laura.gomez@example.com', '5556541230');
--records-categories_books
INSERT INTO books_categories (name) VALUES('Economics'),('Science'),('Politics'),('Literature');
--records-books
INSERT INTO books (name, author, isbn, book_category_id, year_of_publication) VALUES
('Cien años de soledad', 'Gabriel García Márquez', '9780307474728', 4, 1967),
('Don Quijote de la Mancha', 'Miguel de Cervantes', '9788491050296', 4, 1605),
('El capital en el siglo XXI', 'Thomas Piketty', '9786071133980', 1, 2013),
('Cosmos', 'Carl Sagan', '9788466344370', 2, 1980),
('El príncipe', 'Nicolás Maquiavelo', '9788491050290', 3, 1532);
--records-loans
INSERT INTO loans (student_id, total_books) VALUES(1, 1);
--records-loan-books
INSERT INTO loan_books(book_id, loan_id) VALUES(1, 1);
--records-shelfs-categories
INSERT INTO shelfs_categories(name) VALUES('Economics'),('Science'),('Politics'),('Literature');
--records-shelfs
INSERT INTO shelfs(shelf_category_id, location, material, total_books) VALUES(1, 'section A', 'aluminio', 0),(2, 'section B', 'madera', 0),(3, 'section C', 'madera', 0), (4, 'section C', 'aluminio', 0);  
--records-shelfs-books
INSERT INTO shelfs_books(shelf_id, book_id) VALUES(1, 1), (2, 4), (3, 5), (4, 2);
--update total_books on shelfs
UPDATE shelfs 
SET total_books = 1
WHERE shelf_id IN (1, 2, 3, 4);

