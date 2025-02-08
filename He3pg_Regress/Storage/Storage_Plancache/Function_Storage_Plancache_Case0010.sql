-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang 
-- 创建函数，测试动态 SQL
CREATE FUNCTION cachebug() RETURNS void AS $$
DECLARE r int;
BEGIN
    DROP TABLE IF EXISTS temptable CASCADE;
    CREATE TEMP TABLE temptable AS SELECT * FROM generate_series(1, 3) AS f1;
    CREATE TEMP VIEW vv AS SELECT * FROM temptable;
    FOR r IN SELECT * FROM vv LOOP
        RAISE NOTICE '%', r;
    END LOOP;
END
$$ LANGUAGE plpgsql;

-- 调用函数
SELECT cachebug();
-- 预期：成功执行，输出结果
-- 提示：
--  NOTICE:  1
--  NOTICE:  2
--  NOTICE:  3
-- cachebug
-- ----------
--
-- (1 row)

-- 再次调用函数
SELECT cachebug();
-- 预期：成功执行，输出结果
-- 提示：
--  NOTICE:  drop cascades to view vv
--  NOTICE:  1
--  NOTICE:  2
--  NOTICE:  3
-- cachebug
-- ----------
--
-- (1 row)