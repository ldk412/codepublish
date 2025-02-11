-- @testpoint: Regress, Function, DDL_tsearch
-- @owner: chaiziqi
ROLLBACK;
-- 测试用例4：检查文本搜索配置中的零链接条目，预期成功
SELECT oid, cfgname
FROM pg_ts_config
WHERE cfgnamespace = 0 OR cfgowner = 0 OR cfgparser = 0;

