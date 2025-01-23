-- @testpoint:创建函数，指定参数模式是 INOUT，修改 RETURN 语句;成功创建
-- @owner: lvweijie
-- 先删除可能存在的同名函数
DROP FUNCTION IF EXISTS x_testfun3;
-- 创建函数，添加 RETURNS 子句，返回类型为 int
CREATE FUNCTION x_testfun3 (c_int INOUT int) RETURNS INT AS $$
BEGIN
    -- 修改 c_int 的值作为结果
    c_int := c_int * 2;
    -- 使用无参数的 RETURN 语句表示函数执行结束
    RETURN;
END;
$$ LANGUAGE plpgsql;


-- 调用函数，使用 SELECT 语句调用函数
SELECT x_testfun3(999);


-- 清理环境
DROP FUNCTION x_testfun3;