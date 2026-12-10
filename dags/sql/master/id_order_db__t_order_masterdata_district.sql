-- Source: id_order_db.t_order_masterdata_district
-- Load type: FULL

SELECT
    `ID`,
    `TENANT_CODE`,
    `CHANNEL_CODE`,
    `masterdata_district_code`,
    `country_code`,
    `country_name`,
    `province_code`,
    `province_name`,
    `city_code`,
    `city_name`,
    `district_code`,
    `district_name`,
    `channel_province_name`,
    `channel_city_name`,
    `channel_district_name`,
    `UPDATE_TIME`,
    `UPDATE_USER`,
    `CREATE_TIME`,
    `CREATE_USER`
FROM `id_order_db`.`t_order_masterdata_district`;
