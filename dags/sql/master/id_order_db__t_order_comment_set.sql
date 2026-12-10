-- Source: id_order_db.t_order_comment_set
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `DOMAIN_CODE`,
    `ORG_CODE`,
    `COMMENT_DAY`,
    `AUTO_SCORE`,
    `IS_AUTO_COMMENT`,
    `AUTO_COMMENT`,
    `USER_NAME`,
    `USER_CODE`,
    `CREATE_TIME`,
    `UPDATE_TIME`,
    `DELETE_TIME`,
    `CREATE_USER`,
    `UPDATE_USER`
FROM `id_order_db`.`t_order_comment_set`;
