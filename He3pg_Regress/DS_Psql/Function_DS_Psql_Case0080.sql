-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- 测试变量和特殊变量（忽略多余参数）
\pset fieldsep | `nosuchcommand` :foo :'foo' :"foo"
-- 预期结果：成功，忽略多余参数
-- \pset: extra argument "nosuchcommand" ignored
-- \pset: extra argument ":foo" ignored
-- \pset: extra argument ":'foo'" ignored
-- \pset: extra argument ":foo" ignored