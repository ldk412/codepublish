-- @owner: opentestcase005
-- @date: 2020/8/10
-- @testpoint: 创建函数给参数指定参数模式为OUT并且使用:=指定默认值，合理报错，出参不能取默认值 合理报错
-- @modified by opentestcase018 at 2022/1/12:根据代码变更优化报错信息
-- @modified by opentestcase016 at 2023/1/28:根据代码变更优化用例期望
drop FUNCTION if EXISTS w_testfun2;
CREATE FUNCTION w_testfun2 (c_int OUT int :=1)  RETURNS int  AS $$
        BEGIN
                RETURN (c_int);
        END;
$$ LANGUAGE plpgsql;
/
