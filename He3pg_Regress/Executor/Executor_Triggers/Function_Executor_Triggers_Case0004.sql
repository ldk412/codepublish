-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 添加错误的注释（预期失败）
COMMENT ON TRIGGER check_fkeys2_pkey_bad ON fkeys2 IS 'wrong';