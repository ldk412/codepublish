-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong

-- 开始一个事务块
BEGIN;

-- 创建一个函数，用于生成不同长度的记录
CREATE FUNCTION make_record(n int)
  RETURNS RECORD LANGUAGE plpgsql PARALLEL SAFE AS
$$
BEGIN
  RETURN CASE n
           WHEN 1 THEN ROW(1)           -- 返回单个字段的记录
           WHEN 2 THEN ROW(1, 2)        -- 返回两个字段的记录
           WHEN 3 THEN ROW(1, 2, 3)     -- 返回三个字段的记录
           WHEN 4 THEN ROW(1, 2, 3, 4)  -- 返回四个字段的记录
           ELSE ROW(1, 2, 3, 4, 5)      -- 默认返回五个字段的记录
         END;
END;
$$;

-- 创建保存点，用于后续回滚设置
SAVEPOINT settings;

-- 在本地强制启用并行模式
SET LOCAL force_parallel_mode = 1;

-- 调用函数并测试其在并行模式下的行为
-- 生成一系列值并调用 make_record 函数，按生成的值排序
SELECT make_record(x) FROM (SELECT generate_series(1, 5) x) ss ORDER BY x;

-- 回滚到保存点，恢复之前的设置
ROLLBACK TO SAVEPOINT settings;

-- 删除创建的函数
DROP FUNCTION make_record(n int);

-- 提交事务
COMMIT;