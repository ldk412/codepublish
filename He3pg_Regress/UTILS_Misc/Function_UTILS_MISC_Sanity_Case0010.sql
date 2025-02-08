-- @testpoint: Regress, Function, UTILS_MISC_Sanity
-- @owner: wuxiaofeng 
-- 用例描述6：验证 pg_database 是否包含未固定的初始化对象
-- 预期结果：失败（根据脚本输出，pg_database 包含未固定的初始化对象）
SELECT MIN(oid)
FROM pg_database
WHERE oid < 16384;