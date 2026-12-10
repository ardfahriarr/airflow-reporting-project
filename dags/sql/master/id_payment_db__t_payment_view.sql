-- Source: id_payment_db.t_payment_view
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `CHANNEL_TYPE`,
    `PAYMENT_TYPE`,
    `VIEW_CODE`,
    `VIEW_NAME`,
    `VIEW_DETAIL`,
    `VIEW_CHANNEL_MARK`,
    `PREVIEW`,
    `EXPRESS_ICON`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`,
    `CHANNEL_CODE`,
    `STORE_CODE`
FROM `id_payment_db`.`t_payment_view`;
