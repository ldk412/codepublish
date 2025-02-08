-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin 
-- 未关联的子查询，成功
SELECT '' AS six, f1 AS "Uncorrelated Field" FROM SUBSELECT_TBL
  WHERE f1 IN (SELECT f2 FROM SUBSELECT_TBL WHERE
    f2 IN (SELECT f1 FROM SUBSELECT_TBL));