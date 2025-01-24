-- @owner: lvweijie
-- @testpoint:删除存在的函数，省略IF EXISTS 子句并且省略函数参数;

-- 删除函数，指定准确的参数类型
DROP FUNCTION IF EXISTS u_testfun88(int);

-- 创建函数
CREATE FUNCTION u_testfun88 ( INOUT c_int int) RETURNS int  AS $$
        BEGIN
                c_int := c_int;
                RETURN;

        END;
$$ LANGUAGE plpgsql;
/
-- 查询函数是否存在
SELECT proname FROM pg_proc WHERE proname = 'u_testfun88';

-- 删除函数，指定准确的参数类型
DROP FUNCTION u_testfun88(int);