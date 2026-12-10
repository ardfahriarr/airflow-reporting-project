-- Source: id_payment_db.t_payment_rule_engine
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `CHANNEL_TYPE`,
    `PAYMENT_TYPE`,
    `DYNAMIC_SCRIPT`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`
FROM `id_payment_db`.`t_payment_rule_engine`;
