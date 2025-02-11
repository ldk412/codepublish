-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试将扩展值表示传递给工作进程
-- 预期成功

CREATE FUNCTION make_some_array(int, int) RETURNS int[] AS
$$
DECLARE x int[];
BEGIN
    x[1] := $1; -- 将第一个参数赋值给数组的第一个元素
    x[2] := $2; -- 将第二个参数赋值给数组的第二个元素
    RETURN x; -- 返回数组
END
$$ LANGUAGE plpgsql PARALLEL SAFE;

-- 创建一个包含数组类型的表
CREATE TABLE fooarr(f1 text, f2 int[], f3 text); 
-- 插入一条测试数据
INSERT INTO fooarr VALUES('1', ARRAY[1,2], 'one'); 

-- 准备一个带参数的查询语句
PREPARE pstmt(text, int[]) AS SELECT * FROM fooarr WHERE f1 = $1 AND f2 = $2; 
-- 解释执行计划，关闭成本信息
EXPLAIN (COSTS OFF) EXECUTE pstmt('1', make_some_array(1,2)); 
-- 执行查询语句
EXECUTE pstmt('1', make_some_array(1,2)); 
-- 释放预处理语句
DEALLOCATE pstmt; 