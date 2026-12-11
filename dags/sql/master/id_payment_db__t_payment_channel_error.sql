-- Source: id_payment_db.t_payment_channel_error
-- Load type: FULL

SELECT
    `ID`,
    `CHANNEL_TYPE`,
    `INTERFACE_TYPE`,
    `PAYMENT_TYPE`,
    `CHANNEL_RETURN_CODE`,
    `CHANNEL_RETURN_DESC`,
    `PAY_RETURN_CODE`,
    `PAY_RETURN_DESC`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`
FROM `id_payment_db`.`t_payment_channel_error`;
