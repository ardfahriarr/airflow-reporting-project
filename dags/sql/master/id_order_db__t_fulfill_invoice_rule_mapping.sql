-- Source: id_order_db.t_fulfill_invoice_rule_mapping
-- Load type: FULL

SELECT
    `id`,
    `domain_code`,
    `tenant_code`,
    `org_code`,
    `invoice_rule_code`,
    `create_time`,
    `update_time`,
    `create_user`,
    `update_user`
FROM `id_order_db`.`t_fulfill_invoice_rule_mapping`;
