-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建函数，成功

CREATE FUNCTION alt_func1(int) RETURNS int LANGUAGE sql
  AS 'SELECT $1 + 1';
CREATE FUNCTION alt_func2(int) RETURNS int LANGUAGE sql
  AS 'SELECT $1 - 1';