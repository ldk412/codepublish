-- @testpoint:创建函数指定参数模式是 OUT 模式，修改函数结构;成功创建
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS w_testfuna;
-- 创建函数，将结果存储在 OUT 参数中
CREATE FUNCTION w_testfuna (c_int OUT int )  RETURNS int AS $$
BEGIN
    c_int := 42; -- 为 c_int 赋值，这里可以是任何逻辑
    RETURN; -- 直接返回 c_int 的值
END;
$$ LANGUAGE plpgsql;


-- 查询函数信息
SELECT proname, proargtypes from pg_proc where proname='w_testfuna';


-- 删除函数
DROP FUNCTION  w_testfuna;