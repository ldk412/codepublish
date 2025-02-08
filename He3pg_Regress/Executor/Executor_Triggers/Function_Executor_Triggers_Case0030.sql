-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 查询数据（预期成功）
select * from tttest where price_on <= 35 and price_off > 35 and price_id = 5;