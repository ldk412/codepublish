-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 关联的子查询，成功
SELECT '' AS five, f1 AS "Correlated Field"
  FROM SUBSELECT_TBL
  WHERE (f1, f2) IN (SELECT f2, CAST(f3 AS int4) FROM SUBSELECT_TBL
                     WHERE f3 IS NOT NULL);