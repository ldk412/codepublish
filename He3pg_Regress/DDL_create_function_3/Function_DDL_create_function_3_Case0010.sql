-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 创建函数 functest1，成功
CREATE FUNCTION functest1(a int) RETURNS int LANGUAGE SQL AS 'SELECT $1';

-- 尝试使用 CREATE OR REPLACE 修改函数类型，预期失败
CREATE OR REPLACE FUNCTION functest1(a int) RETURNS int LANGUAGE SQL WINDOW AS 'SELECT $1';
-- 预期错误：ERROR: cannot change routine kind
-- 预期提示：DETAIL: "functest1" is a function.

-- 尝试将函数改为过程，预期失败
CREATE OR REPLACE PROCEDURE functest1(a int) LANGUAGE SQL AS 'SELECT $1';
-- 预期错误：ERROR: cannot change routine kind
-- 预期提示：DETAIL: "functest1" is a function.

-- 删除函数 functest1，成功
DROP FUNCTION functest1(a int);