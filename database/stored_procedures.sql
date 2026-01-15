CREATE OR REPLACE PROCEDURE sp_create_user(
    p_name VARCHAR,
    p_phone VARCHAR,
    p_address VARCHAR,
    p_country_id INT,
    p_department_id INT,
    p_municipality_id INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    -- Validación de datos obligatorios
    IF p_name IS NULL OR TRIM(p_name) = '' THEN
        RAISE EXCEPTION 'El nombre es obligatorio';
    END IF;

    IF p_phone IS NULL OR TRIM(p_phone) = '' THEN
        RAISE EXCEPTION 'El teléfono es obligatorio';
    END IF;

    -- Validación de llaves foráneas
    IF NOT EXISTS (
        SELECT 1 FROM country WHERE country_id = p_country_id
    ) THEN
        RAISE EXCEPTION 'El país no existe';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM department WHERE department_id = p_department_id
    ) THEN
        RAISE EXCEPTION 'El departamento no existe';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM municipality WHERE municipality_id = p_municipality_id
    ) THEN
        RAISE EXCEPTION 'El municipio no existe';
    END IF;

    -- Inserción del usuario
    INSERT INTO app_user (
        name,
        phone,
        address,
        country_id,
        department_id,
        municipality_id
    )
    VALUES (
        p_name,
        p_phone,
        p_address,
        p_country_id,
        p_department_id,
        p_municipality_id
    );
END;
$$;
