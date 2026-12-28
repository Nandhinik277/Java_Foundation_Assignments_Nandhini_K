
USE Day8_BankFundsTransferDB;

WITH transaction_history AS
(
    SELECT
        transaction_id,
        account_id,
        transaction_date,
        transaction_type,
        amount,
        balance_after,
        description,

        ROW_NUMBER() OVER
        (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS transaction_number,

        LAG(balance_after) OVER
        (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS previous_balance

    FROM bank_transactions
)

SELECT
    transaction_id,
    account_id,
    transaction_date,
    transaction_type,
    amount,
    previous_balance,
    balance_after AS current_balance,
    description
FROM transaction_history
WHERE transaction_date >= '2026-12-01'
  AND transaction_date < '2027-01-01'
ORDER BY account_id, transaction_date, transaction_id;
