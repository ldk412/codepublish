-- @testpoint: Regress, Function, Storage_Namespace
-- @owner: huangwei
-- 测试 IF NOT EXISTS 情况，预期失败
CREATE SCHEMA test_ns_schema_renamed; -- fail, already exists
-- ERROR:  schema "test_ns_schema_renamed" already exists
CREATE SCHEMA IF NOT EXISTS test_ns_schema_renamed; -- ok with notice
-- NOTICE:  schema "test_ns_schema_renamed" already exists, skipping
CREATE SCHEMA IF NOT EXISTS test_ns_schema_renamed -- fail, disallowed
       CREATE TABLE abc (
              a serial,
              b int UNIQUE
       );
-- ERROR:  CREATE SCHEMA IF NOT EXISTS cannot include schema elements
-- LINE 2:        CREATE TABLE abc (
--                ^