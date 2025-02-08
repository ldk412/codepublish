-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 添加正确的注释并删除注释（预期成功）
COMMENT ON TRIGGER check_fkeys2_pkey_exist ON fkeys2 IS 'right';
COMMENT ON TRIGGER check_fkeys2_pkey_exist ON fkeys2 IS NULL;