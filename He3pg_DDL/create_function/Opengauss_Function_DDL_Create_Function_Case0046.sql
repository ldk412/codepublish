-- @owner: opentestcase005
-- @date: 2020/8/7
-- @testpoint: IN参数模式后跟VARIADIC模式，应该报错
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
DROP FUNCTION if EXISTS k_testfun7 (arg1 IN integer,arg2 VARIADIC int[]);
CREATE  FUNCTION k_testfun7 (arg1 IN integer,arg2 VARIADIC int[]) RETURNS integer AS $$
        BEGIN
                RETURN arg1 + 1;
        END;
$$ LANGUAGE plpgsql;
/
select proargmodes from pg_proc where proname='k_testfun7';
DROP FUNCTION k_testfun7;