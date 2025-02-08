-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 更新数据并测试触发器（预期成功）
update tttest set price_id = 5 where price_id = 3;