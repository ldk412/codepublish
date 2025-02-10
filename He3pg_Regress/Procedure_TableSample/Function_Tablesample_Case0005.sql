-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin
ROLLBACK;
-- 开始事务，成功
BEGIN;

-- 声明游标，使用 SCROLL 选项，成功
DECLARE tablesample_cur SCROLL CURSOR FOR
    SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (50) REPEATABLE (0);

-- 从游标中获取数据，成功
FETCH FIRST FROM tablesample_cur;
FETCH NEXT FROM tablesample_cur;
FETCH NEXT FROM tablesample_cur;

-- 执行另一个采样查询，成功
SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (50) REPEATABLE (0);

-- 继续从游标中获取数据，成功
FETCH NEXT FROM tablesample_cur;
FETCH NEXT FROM tablesample_cur;
FETCH NEXT FROM tablesample_cur;

-- 重新从游标中获取数据，成功
FETCH FIRST FROM tablesample_cur;
FETCH NEXT FROM tablesample_cur;
FETCH NEXT FROM tablesample_cur;
FETCH NEXT FROM tablesample_cur;
FETCH NEXT FROM tablesample_cur;
FETCH NEXT FROM tablesample_cur;

-- 关闭游标，成功
CLOSE tablesample_cur;

-- 提交事务，成功
END;