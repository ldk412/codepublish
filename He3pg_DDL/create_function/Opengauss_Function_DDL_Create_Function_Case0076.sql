-- @owner: opentestcase005
-- @date: 2020/8/10
-- @testpoint: 创建函数给参数指定参数模式为INOUT并且指定默认值，使用DEFAULT 执行成功
-- @modified by opentestcase018 at 2022/1/12:根据代码变更优化用例期望
-- @modified by opentestcase016 at 2023/1/28:根据代码变更优化用例期望
drop FUNCTION if EXISTS w_testfun3;
CREATE FUNCTION w_testfun3 (c_int INOUT int DEFAULT  1)  RETURNS int  AS $$
        BEGIN
                RETURN (c_int);
        END;
$$ LANGUAGE plpgsql;
/
--调用函数，给参数不传值，使用默认值
call  w_testfun3();
--调用函数，给参数传值，使用新值
call  w_testfun3(999);
--清理环境
drop FUNCTION w_testfun3;
