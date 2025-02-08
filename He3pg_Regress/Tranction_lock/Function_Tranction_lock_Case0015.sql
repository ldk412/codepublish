-- @testpoint: Regress, Function, Tranction_lock
-- @owner: wuxiaofeng 
-- 用例描述 15：验证原子操作
-- 预期结果：成功
RESET search_path;
SELECT test_atomic_ops();