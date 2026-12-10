-- Source: id_order_db.t_order_comment_direction
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `DOMAIN_CODE`,
    `ORG_CODE`,
    `DIRECTION_TYPE`,
    `DIRECTION_CODE`,
    `DIRECTION_DESC`,
    `DIRECTION_RANK`,
    `IS_VALID`,
    `CREATE_TIME`,
    `UPDATE_TIME`,
    `DELETE_TIME`,
    `CREATE_USER`,
    `UPDATE_USER`
FROM `id_order_db`.`t_order_comment_direction`;
