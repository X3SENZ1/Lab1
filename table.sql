CREATE TABLE Post_offices (
    office_id SERIAL PRIMARY KEY,
    address VARCHAR(150) NOT NULL,
    city VARCHAR(50) NOT NULL,
    district VARCHAR(50),
    postal_code VARCHAR(6) NOT NULL CHECK (postal_code ~ '^[0-9]{6}$'),
    phone VARCHAR(20) NOT NULL
);
CREATE TABLE Mail_acceptance (
    acceptance_id SERIAL PRIMARY KEY,
    tracking_number VARCHAR(20) NOT NULL UNIQUE,
    office_id INT NOT NULL,
    acceptance_datetime TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    declared_value NUMERIC(10, 2) CHECK (declared_value >= 0),
    total_cost NUMERIC(10, 2) NOT NULL CHECK (total_cost >= 0),
    is_paid BOOLEAN NOT NULL,
    dispatch_datetime TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT dispatch_after_acceptance CHECK (dispatch_datetime >= acceptance_datetime),
    CONSTRAINT fk_mail_post_offices 
        FOREIGN KEY (office_id) REFERENCES Post_offices (office_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
