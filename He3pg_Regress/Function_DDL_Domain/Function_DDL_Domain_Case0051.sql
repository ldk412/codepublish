-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例51: 测试域在数组的复合类型上的应用。预期结果：成功
--Step1: 创建复合类型和域
CREATE TYPE comptype AS (r FLOAT8, i FLOAT8);
CREATE DOMAIN dcomptypea AS comptype[];

--Step2: 创建使用域的表
CREATE TABLE dcomptable (d1 dcomptypea UNIQUE);

--Step3: 插入数据（部分应失败）
INSERT INTO dcomptable VALUES (ARRAY[ROW(1,2)]::dcomptypea); -- 成功
INSERT INTO dcomptable VALUES (ARRAY[ROW(3,4), ROW(5,6)]::comptype[]); -- 成功
INSERT INTO dcomptable VALUES (ARRAY[ROW(7,8)::comptype, ROW(9,10)::comptype]); -- 成功
INSERT INTO dcomptable VALUES (ARRAY[ROW(1,2)]::dcomptypea); -- 失败，唯一性约束



