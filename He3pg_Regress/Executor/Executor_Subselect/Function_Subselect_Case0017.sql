-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 未关联的子查询，成功
SELECT '' AS three, f1, f2
  FROM SUBSELECT_TBL
  WHERE (f1, f2) NOT IN (SELECT f2, CAST(f3 AS int4) FROM SUBSELECT_TBL
                         WHERE f3 IS NOT NULL);