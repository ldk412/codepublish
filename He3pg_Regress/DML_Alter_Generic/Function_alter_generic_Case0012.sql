-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 更改函数模式，成功
ALTER FUNCTION alt_func2(int) SET SCHEMA alt_nsp1;  -- OK, already there