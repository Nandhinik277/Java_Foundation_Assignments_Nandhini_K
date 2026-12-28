
USE Day8_BankFundsTransferDB;

DROP PROCEDURE IF EXISTS transfer_funds;

DELIMITER $$

CREATE PROCEDURE transfer_funds(
    IN p_from_account INT,
    IN p_to_account INT,
    IN p_amount DECIMAL(12,2)
)
BEGIN
    DECLARE v_from_balance DECIMAL(12,2);
    DECLARE v_to_balance DECIMAL(12,2);
    DECLARE v_from_status VARCHAR(20);
    DECLARE v_to_status VARCHAR(20);
    DECLARE v_missing INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_missing = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_from_account = p_to_account THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Source and destination accounts must differ';
    END IF;

    IF p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Transfer amount must be positive';
    END IF;

    START TRANSACTION;

    SELECT balance, account_status
    INTO v_from_balance, v_from_status
    FROM accounts
    WHERE account_id = p_from_account
    FOR UPDATE;

    IF v_missing = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Source account not found';
    END IF;

    SELECT balance, account_status
    INTO v_to_balance, v_to_status
    FROM accounts
    WHERE account_id = p_to_account
    FOR UPDATE;

    IF v_missing = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Destination account not found';
    END IF;

    IF v_from_status <> 'ACTIVE'
       OR v_to_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Both accounts must be active';
    END IF;

    IF v_from_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient account balance';
    END IF;

    UPDATE accounts
    SET balance = balance - p_amount
    WHERE account_id = p_from_account;

    UPDATE accounts
    SET balance = balance + p_amount
    WHERE account_id = p_to_account;

    INSERT INTO bank_transactions
    (account_id, transaction_type, amount, balance_after, description)
    VALUES
    (
        p_from_account,
        'DEBIT',
        p_amount,
        v_from_balance - p_amount,
        CONCAT('Transfer to account ', p_to_account)
    ),
    (
        p_to_account,
        'CREDIT',
        p_amount,
        v_to_balance + p_amount,
        CONCAT('Transfer from account ', p_from_account)
    );

    COMMIT;

    SELECT 'Transfer completed successfully' AS message;

END $$

DELIMITER ;

CALL transfer_funds(1001, 1002, 5000.00);

SELECT * FROM accounts
ORDER BY account_id;

SELECT * FROM bank_transactions
ORDER BY transaction_id;
