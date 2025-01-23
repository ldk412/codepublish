-- @testpoint:定义 OUT 参数模式有两个，返回值设为 setof record
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS x_testfun2;
-- 创建函数，定义两个 OUT 参数
CREATE FUNCTION x_testfun2 (c_int OUT int, c_int1 OUT int) RETURNS SETOF record AS $$
BEGIN
    -- 给 OUT 参数赋值
    c_int := 999;
    c_int1 := 1;
    -- 使用 RETURN NEXT 来返回结果
    RETURN NEXT;
END;
$$ LANGUAGE plpgsql;
/

-- 调用函数，不传递参数
SELECT x_testfun2();


-- 删除函数
DROP FUNCTION x_testfun2;