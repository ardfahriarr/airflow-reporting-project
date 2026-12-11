-- Source: id_order_db.t_fulfill_invoice_rule
-- Load type: FULL

SELECT
    `id`,
    `domain_code`,
    `tenant_code`,
    `invoice_rule_code`,
    `create_time`,
    `update_time`,
    `create_user`,
    `update_user`,
    `rule_name`,
    `service_provider_code`,
    `title_type`,
    `invoice_type`,
    `company_name`,
    `tax_registration_number`,
    `bank_account_number`,
    `bank`,
    `address`,
    `payee`,
    `invoice_node`,
    `invoice_product_name_type`,
    `fixed_name`
FROM `id_order_db`.`t_fulfill_invoice_rule`;
