BEGIN;

DO $$
DECLARE
    test_office integer;
    updated_id integer := (SELECT max(office_id) + 1 FROM post_offices);
BEGIN
    IF (SELECT count(*) FROM post_offices) < 10
        OR (SELECT count(*) FROM mail_acceptance) < 10 THEN
        RAISE EXCEPTION 'В каждой таблице должно быть не менее 10 записей';
    END IF;

    INSERT INTO post_offices (office_id, address, city, postal_code, phone)
    VALUES (updated_id, 'Тестовый адрес', 'Тестовый город', '000000', '000')
    RETURNING office_id INTO test_office;
    updated_id := test_office + 1;

    INSERT INTO mail_acceptance
        (acceptance_id, office_id, tracking_number, acceptance_datetime, total_cost, is_paid)
    VALUES (-1, test_office, 'TESTCASCADE', CURRENT_TIMESTAMP, 100, TRUE);

    UPDATE post_offices SET office_id = updated_id WHERE office_id = test_office;
    IF NOT EXISTS (
        SELECT 1 FROM mail_acceptance
        WHERE tracking_number = 'TESTCASCADE' AND office_id = updated_id
    ) THEN
        RAISE EXCEPTION 'ON UPDATE CASCADE не сработал';
    END IF;

    DELETE FROM post_offices WHERE office_id = updated_id;
    IF EXISTS (SELECT 1 FROM mail_acceptance WHERE tracking_number = 'TESTCASCADE') THEN
        RAISE EXCEPTION 'ON DELETE CASCADE не сработал';
    END IF;
END $$;

ROLLBACK;
