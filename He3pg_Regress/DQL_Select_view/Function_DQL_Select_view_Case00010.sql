-- @testpoint: Regress, Function, DQL_Select_view, 修改视图的安全屏障属性，清理环境
-- @owner: sunhuiying 

-- 清理环境
DROP ROLE IF EXISTS regress_alice;
DROP FUNCTION IF EXISTS f_leak(text);
DROP TABLE IF EXISTS customer, credit_card, credit_usage;
DROP VIEW IF EXISTS my_property_normal, my_property_secure, my_credit_card_normal, my_credit_card_secure, my_credit_card_usage_normal, my_credit_card_usage_secure;

-- 验证清理成功
SELECT * FROM pg_roles WHERE rolname = 'regress_alice';
SELECT * FROM pg_proc WHERE proname = 'f_leak';
SELECT * FROM pg_tables WHERE tablename IN ('customer', 'credit_card', 'credit_usage');
SELECT * FROM pg_views WHERE viewname IN ('my_property_normal', 'my_property_secure', 'my_credit_card_normal', 'my_credit_card_secure', 'my_credit_card_usage_normal', 'my_credit_card_usage_secure');