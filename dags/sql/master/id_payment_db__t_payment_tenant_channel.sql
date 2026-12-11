-- Source: id_payment_db.t_payment_tenant_channel
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `RETURN_TYPE`,
    `CHANNEL_ID`,
    `ALIPAY_PRIVATE_KEY`,
    `ALIPAY_ALI_PUBLIC_KEY`,
    `ALIPAY_APP_ID`,
    `WEIXIN_APP_ID`,
    `WEIXIN_MCH_ID`,
    `WEIXIN_SIGN_KEY`,
    `WEIXIN_CERT`,
    `PAYPAL_CLIENT_ID`,
    `PAYPAL_CLIENT_SECRET`,
    `UNIONPAY_MERID`,
    `UNIONPAY_CERT`,
    `UNIONPAY_SIGN_CERT_PWD`,
    `VALID_BEGIN`,
    `VALID_END`,
    `STATUS`,
    `UPDATE_USER`,
    `UPDATE_TIME`,
    `CREATE_USER`,
    `CREATE_TIME`,
    `LOGIC_DELETE`,
    `CHANNEL_CODE`,
    `STORE_CODE`
FROM `id_payment_db`.`t_payment_tenant_channel`;
