-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gset 命令（无效变量名）
select 10 as "bad name"
\gset
-- 预期结果：失败，提示 invalid variable name: "bad name"