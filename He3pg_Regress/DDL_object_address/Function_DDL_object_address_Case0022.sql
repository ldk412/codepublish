-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 测试错误用例 - 其他错误，失败
select * from pg_get_object_address('operator of access method', '{btree,integer_ops,1}', '{int4,bool}');
-- ERROR:  operator 1 (int4, bool) of operator family integer_ops for access method btree does not exist
select * from pg_get_object_address('operator of access method', '{btree,integer_ops,99}', '{int4,int4}');
-- ERROR:  operator 99 (int4, int4) of operator family integer_ops for access method btree does not exist
select * from pg_get_object_address('function of access method', '{btree,integer_ops,1}', '{int4,bool}');
-- ERROR:  function 1 (int4, bool) of operator family integer_ops for access method btree does not exist
select * from pg_get_object_address('function of access method', '{btree,integer_ops,99}', '{int4,int4}');
-- ERROR:  function 99 (int4, int4) of operator family integer_ops for access method btree does not exist