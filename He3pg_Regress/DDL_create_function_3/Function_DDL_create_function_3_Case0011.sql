-- @testpoint: Regress, Function, DDL_create_function_3
-- @owner: xuhaixia 
-- 创建返回 VOID 的函数 voidtest1，成功
CREATE FUNCTION voidtest1(a int) RETURNS VOID LANGUAGE SQL AS
$$ SELECT a + 1 $$;

-- 调用返回 VOID 的函数，成功
SELECT voidtest1(42);
-- 预期结果：
--  voidtest1 
-- -----------
--  
-- (1 row)

-- 创建返回 VOID 的函数 voidtest2，成功
CREATE FUNCTION voidtest2(a int, b int) RETURNS VOID LANGUAGE SQL AS
$$ SELECT voidtest1(a + b) $$;

-- 调用返回 VOID 的函数，成功
SELECT voidtest2(11,22);
-- 预期结果：
--  voidtest2 
-- -----------
--  
-- (1 row)

-- 解释查询计划，成功
EXPLAIN (verbose, costs off) SELECT voidtest2(11,22);
-- 预期结果：
--        QUERY PLAN        
-- -------------------------
--  Result
--    Output: voidtest1(33)
-- (2 rows)

-- 创建临时表 sometable，成功
CREATE TEMP TABLE sometable(f1 int);

-- 创建返回 VOID 的函数 voidtest3，成功
CREATE FUNCTION voidtest3(a int) RETURNS VOID LANGUAGE SQL AS
$$ INSERT INTO sometable VALUES(a + 1) $$;

-- 调用返回 VOID 的函数，成功
SELECT voidtest3(17);
-- 预期结果：
--  voidtest3 
-- -----------
--  
-- (1 row)

-- 创建返回 VOID 的函数 voidtest4，成功
CREATE FUNCTION voidtest4(a int) RETURNS VOID LANGUAGE SQL AS
$$ INSERT INTO sometable VALUES(a - 1) RETURNING f1 $$;

-- 调用返回 VOID 的函数，成功
SELECT voidtest4(39);
-- 预期结果：
--  voidtest4 
-- -----------
--  
-- (1 row)

-- 查询临时表 sometable，成功
TABLE sometable;
-- 预期结果：
--  f1 
-- ----
--  18
--  38
-- (2 rows)

-- 创建返回 SETOF VOID 的函数 voidtest5，成功
CREATE FUNCTION voidtest5(a int) RETURNS SETOF VOID LANGUAGE SQL AS
$$ SELECT generate_series(1, a) $$ STABLE;

-- 调用返回 SETOF VOID 的函数，成功
SELECT * FROM voidtest5(3);
-- 预期结果：
--  voidtest5 
-- -----------
-- (0 rows)