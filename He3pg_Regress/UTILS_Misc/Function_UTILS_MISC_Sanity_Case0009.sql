-- @testpoint: Regress, Function, UTILS_MISC_Sanity
-- @owner: wuxiaofeng 
-- 用例描述5：验证 pg_conversion 是否包含未固定的初始化对象
-- 预期结果：失败（根据脚本输出，pg_conversion 包含未固定的初始化对象）
SELECT MIN(oid)
FROM pg_conversion
WHERE oid < 16384;