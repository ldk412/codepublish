-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen
-- 不可直接调用触发器（预期失败）
select ttdummy(0);
-- 通过插入数据并执行更新或删除操作，验证触发器的行为（预期成功）
delete from tttest where price_id = 5;
update tttest set price_off = 999999 where price_val = 30;