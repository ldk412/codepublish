-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gset 命令（特殊变量 IGNOREEOF）
select 97 as "EOF", 'ok' as _foo \gset IGNORE
\echo :IGNORE_foo :IGNOREEOF
-- 预期结果：成功，但忽略特殊变量 IGNOREEOF