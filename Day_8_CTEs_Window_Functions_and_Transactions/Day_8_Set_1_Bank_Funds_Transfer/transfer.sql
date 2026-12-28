
USE Day8_BankFundsTransferDB;

DELIMITER $$

CREATE PROCEDURE transfer_funds(
    IN p_sender_id INT,
    IN p_receiver_id INT,
    IN p_amount DECIMAL(12,2)
)
BEGIN
    DECLARE v_sender_balance DECIMAL(12,2);
    DECLARE v_sender_status VARCHAR(10);
    DECLARE v_receiver_status VARCHAR(10);
    DECLARE v_new_sender_balance DECIMAL(12,2);
    DECLARE v_new_receiver_balance DECIMAL(12,2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_sender_id = p_receiver_id THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Sender and receiver cannot be the same';
    END IF;

    IF p_amount <= 0 OR p_amount IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Transfer amount must be positive';
    END IF;

    START TRANSACTION;

    SELECT balance, account_status
    INTO v_sender_balance, v_sender_status
    FROM accounts
    WHERE account_id = p_sender_id
    FOR UPDATE;

    IF v_sender_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Sender account is not active';
    END IF;

    SELECT account_status
    INTO v_receiver_status
    FROM accounts
    WHERE account_id = p_receiver_id
    FOR UPDATE;

    IF v_receiver_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Receiver account is not active';
    END IF;

    IF v_sender_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient account balance';
    END IF;

    SET v_new_sender_balance = v_sender_balance - p_amount;

    UPDATE accounts
    SET balance = v_new_sender_balance
    WHERE account_id = p_sender_id;

    SELECT balance
    INTO v_new_receiver_balance
    FROM accounts
    WHERE account_id = p_receiver_id;

    SET v_new_receiver_balance = v_new_receiver_balance + p_amount;

    UPDATE accounts
    SET balance = v_new_receiver_balance
    WHERE account_id = p_receiver_id;

    INSERT INTO bank_transactions
    (account_id, transaction_type, amount, balance_after, description)
    VALUES
    (p_sender_id, 'DEBIT', p_amount, v_new_sender_balance,
     'Funds transferred to another account'),

    (p_receiver_id, 'CREDIT', p_amount, v_new_receiver_balance,
     'Funds received from another account');

    COMMIT;
END $$

DELIMITER ;

CALL transfer_funds(1001, 1002, 5000.00);

SELECT * FROM accounts;

SELECT * FROM bank_transactions;
