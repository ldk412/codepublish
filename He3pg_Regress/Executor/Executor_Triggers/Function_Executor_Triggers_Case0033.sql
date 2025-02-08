-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 插入数据并测试触发器（预期成功）
INSERT INTO main_table (a, b) VALUES (5, 10) ON CONFLICT (a)
  DO UPDATE SET b = EXCLUDED.b;