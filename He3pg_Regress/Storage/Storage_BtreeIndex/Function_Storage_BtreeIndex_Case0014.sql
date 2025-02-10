-- @testpoint: Regress, Function, BtreeIndex
-- @owner: ruanxiaodong
-- 测试LIKE操作符的优化（索引扫描和位图扫描），成功

SET enable_seqscan TO false;
SET enable_indexscan TO true;
SET enable_bitmapscan TO false;

SELECT proname
FROM pg_proc
WHERE proname LIKE E'RI\\_FKey%del'
ORDER BY 1;

-- 预期结果
--         proname         
-- ------------------------
--  RI_FKey_cascade_del
--  RI_FKey_noaction_del
--  RI_FKey_restrict_del
--  RI_FKey_setdefault_del
--  RI_FKey_setnull_del

SET enable_indexscan TO false;
SET enable_bitmapscan TO true;

SELECT proname
FROM pg_proc
WHERE proname LIKE E'RI\\_FKey%del'
ORDER BY 1;

-- 预期结果
--         proname         
-- ------------------------
--  RI_FKey_cascade_del
--  RI_FKey_noaction_del
--  RI_FKey_restrict_del
--  RI_FKey_setdefault_del
--  RI_FKey_setnull_del