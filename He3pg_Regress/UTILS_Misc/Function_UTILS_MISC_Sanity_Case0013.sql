-- @testpoint: Regress, Function, UTILS_MISC_Sanity
-- @owner: wuxiaofeng 
-- 用例描述9：验证 pg_tablespace 是否包含未固定的初始化对象
-- 预期结果：失败（根据脚本输出，pg_tablespace 包含未固定的初始化对象）
SELECT MIN(oid)
FROM pg_tablespace
WHERE oid < 16384;