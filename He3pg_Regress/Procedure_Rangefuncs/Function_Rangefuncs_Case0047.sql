-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;

--删除视图、函数和库表，清理环境，成功
drop view vw_getrngfunc;
DROP FUNCTION getrngfunc3(int);
DROP FUNCTION getrngfunc4(int);
DROP FUNCTION getrngfunc5(int);
DROP FUNCTION getrngfunc6(int);
DROP TABLE IF EXISTS rngfunc2;
DROP TABLE IF EXISTS rngfunc;
DROP SCHEMA collate_tests CASCADE;