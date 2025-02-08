-- @testpoint: Regress, Function, UTILS_MISC_Sanity
-- @owner: wuxiaofeng 
-- 用例描述8：验证 pg_rewrite 是否包含未固定的初始化对象
-- 预期结果：失败（根据脚本输出，pg_rewrite 包含未固定的初始化对象）
SELECT MIN(oid)
FROM pg_rewrite
WHERE oid < 16384;