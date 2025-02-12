-- @owner: yuchen
-- @testpoint: 7.测试add_months的应用场景，作为函数入参
select to_char(ADD_MONTHS('2018-02-28','10'), 'DD-MM-YYYY') from pg_stat_activity;
