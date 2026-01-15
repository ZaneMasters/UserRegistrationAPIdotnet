-- ===============================
-- TABLAS PARAMÉTRICAS
-- ===============================

CREATE TABLE country (
    country_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE department (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country_id INT NOT NULL,
    CONSTRAINT fk_department_country
        FOREIGN KEY (country_id)
        REFERENCES country(country_id)
);

CREATE TABLE municipality (
    municipality_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_municipality_department
        FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);

-- ===============================
-- TABLA DE USUARIOS
-- ===============================

CREATE TABLE app_user (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    address VARCHAR(200) NOT NULL,
    country_id INT NOT NULL,
    department_id INT NOT NULL,
    municipality_id INT NOT NULL,
    CONSTRAINT fk_user_country
        FOREIGN KEY (country_id)
        REFERENCES country(country_id),
    CONSTRAINT fk_user_department
        FOREIGN KEY (department_id)
        REFERENCES department(department_id),
    CONSTRAINT fk_user_municipality
        FOREIGN KEY (municipality_id)
        REFERENCES municipality(municipality_id)
);
