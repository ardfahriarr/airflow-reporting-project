-- Source: id_order_db.t_order_auto_set
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `DOMAIN_CODE`,
    `ORG_CODE`,
    `OPT_TYPE`,
    `ORDER_TYPE`,
    `IS_AUTO`,
    `MINUTE`,
    `HOUR`,
    `DAY`,
    `REMARK`,
    `USER_NAME`,
    `USER_CODE`,
    `CREATE_TIME`,
    `UPDATE_TIME`,
    `DELETE_TIME`,
    `CREATE_USER`,
    `UPDATE_USER`,
    `PAYMENT`
FROM `id_order_db`.`t_order_auto_set`;
