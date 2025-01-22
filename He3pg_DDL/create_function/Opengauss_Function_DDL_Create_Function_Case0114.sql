-- @owner: opentestcase005
-- @date: 2020/8/11
-- @testpoint: 创建函数，创建函数，指定函数的执行模式是fenced
-- @modified: by opentestcase018 at 2022.05.20:优化用例，删除敏感信息
drop FUNCTION if EXISTS u_testfun1(c_int int);
CREATE FUNCTION u_testfun1 (c_int int) RETURNS int  AS $$
        BEGIN
                RETURN (c_int);
        END;
$$ LANGUAGE plpgsql
fenced ;
/


