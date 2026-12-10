-- Source: id_payment_db.t_payment_channel
-- Load type: FULL

SELECT
    `ID`,
    `CHANNEL_TYPE`,
    `CUSTOM_FLAG`,
    `CHANNEL_TYPE_NAME`,
    `PAYMENT_TYPE`,
    `VALID_BEGIN`,
    `VALID_END`,
    `STATUS`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`,
    `PAYMENT_TYPE_NAME`,
    `PAYMENT_TYPE_ICON`,
    `CHANNEL_TYPE_ICON`
FROM `id_payment_db`.`t_payment_channel`;
