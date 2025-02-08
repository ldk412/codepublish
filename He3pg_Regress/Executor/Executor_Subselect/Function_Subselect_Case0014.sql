-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 未关联的子查询，成功
SELECT '' AS two, f1 AS "Constant Select" FROM SUBSELECT_TBL
  WHERE f1 IN (SELECT 1);