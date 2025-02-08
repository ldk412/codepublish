-- @testpoint: Regress, Function, SQL_Join, EXECUTE 参数测试
-- @owner: sunhuiying

-- Step 1: 创建临时表 tenk1；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT);

-- Step 2: 准备语句和执行；expect: 返回 count 值
-- 准备语句
PREPARE foo(BOOL) AS
    SELECT COUNT(*) FROM tenk1 a
                             LEFT JOIN tenk1 b
                                       ON (a.unique2 = b.unique1 AND EXISTS
                                           (SELECT 1 FROM tenk1 c WHERE c.unique1 = b.unique2 AND $1));

-- 执行语句
EXECUTE foo(true);  -- 使用 true 参数
EXECUTE foo(false); -- 使用 false 参数

-- Step 3: 清理临时表；expect: 成功
-- 删除预定义语句
DEALLOCATE foo;
DROP TABLE tenk1;