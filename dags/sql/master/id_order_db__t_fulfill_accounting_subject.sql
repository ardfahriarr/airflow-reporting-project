-- Source: id_order_db.t_fulfill_accounting_subject
-- Load type: FULL

SELECT
    `ID`,
    `DOMAIN_CODE`,
    `TENANT_CODE`,
    `SUBJECT_CODE`,
    `CHANNEL_CODE`,
    `SUBJECT_TYPE`,
    `BILL_FIELD_CODE`,
    `SUBJECT_TYPE_MATCH_VALUE`,
    `SUBJECT_CATEGORY`,
    `EXTERNAL_ORDER_VALUE_FIELD_CODE`,
    `EXTERNAL_ORDER_VALUE_RULE`,
    `LOGIC_DELETE`,
    `CREATE_TIME`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `UPDATE_USER`
FROM `id_order_db`.`t_fulfill_accounting_subject`;
