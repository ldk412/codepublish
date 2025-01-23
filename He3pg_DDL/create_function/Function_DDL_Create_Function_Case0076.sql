-- @testpoint: 创建函数给参数指定参数模式为 INOUT 并且指定默认值，使用 DEFAULT 执行成功
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS w_testfun3;
-- 创建函数，给参数 c_int 指定参数模式为 INOUT 并设置默认值为 1
CREATE FUNCTION w_testfun3 (c_int INOUT int DEFAULT 1) RETURNS INT AS $$
BEGIN
    -- 将结果存储在 c_int 中
    c_int := c_int * 2;
    -- 无参数的 RETURN 语句表示函数执行结束
    RETURN;
END;
$$ LANGUAGE plpgsql;


-- 调用函数，给参数不传值，使用默认值
SELECT w_testfun3();


-- 调用函数，给参数传值，使用新值
SELECT w_testfun3(999);


-- 清理环境
DROP FUNCTION w_testfun3;