-- @testpoint: Regress, Function, Transaction_Hs_Standby_Disallowed
-- @owner: zhongshikang
-- 执行 ANALYZE 命令
ANALYZE hs1;
-- 预期成功
-- 执行 VACUUM 命令
VACUUM hs2;
-- 预期成功
-- 执行 REINDEX 命令
REINDEX TABLE hs2;
-- 预期成功
-- 执行 REVOKE 命令
REVOKE SELECT ON hs1 FROM PUBLIC;
-- 预期成功
-- 执行 GRANT 命令
GRANT SELECT ON hs1 TO PUBLIC;
-- 预期成功