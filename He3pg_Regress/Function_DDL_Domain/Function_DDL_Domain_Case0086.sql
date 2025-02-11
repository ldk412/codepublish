-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例86: 测试域在复合类型上的应用。预期结果：成功
--Step1: 创建复合类型和域
CREATE TYPE comptype AS (r FLOAT8, i FLOAT8);
CREATE DOMAIN dcomptype AS comptype;

--Step2: 创建使用域的表
CREATE TABLE dcomptable (d1 dcomptype UNIQUE);

--Step3: 插入数据（部分应失败）
INSERT INTO dcomptable VALUES (ROW(1,2)::dcomptype); -- 成功
INSERT INTO dcomptable VALUES (ROW(3,4)::comptype); -- 成功
INSERT INTO dcomptable VALUES (ROW(1,2)::dcomptype); -- 失败，唯一性约束



