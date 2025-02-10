-- @testpoint: Regress, Function, Select_Implicit
-- @owner: ruanxiaodong

-- 使用 ORDER BY，但没有 GROUP BY，成功
SELECT c FROM test_missing_target ORDER BY a;
-- 预期结果：
--     c     
-- ----------
--  XXXX    
--  ABAB    
--  ABAB    
--  BBBB    
--  BBBB    
--  bbbb    
--  cccc    
--  cccc    
--  CCCC    
--  CCCC    
-- (10 rows)