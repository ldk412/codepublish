-- @owner: opentestcase005
-- @date: 2020/9/4
-- @testpoint: 事务外，使用set..local命令，设置current_schema为不存在的模式，合理报错
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
--查询是否存在模式名为myschema1
select * from information_schema.schemata where schema_name='myschema1';
--set local to命令设置schema为不存在myschema1，合理报错（实际未报错）
set local current_schema to myschema1;
--查询当前schema，还是public
select current_schema;
--set local =命令设置schema为不存在myschema1，合理报错（实际未报错）
set local current_schema to myschema1;
--查询当前schema，还是public
select current_schema;