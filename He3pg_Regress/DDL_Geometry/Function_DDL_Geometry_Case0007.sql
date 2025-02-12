-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：查询POINT_TBL表中的点到LSEG_TBL表中的线段的最近点。

-- Step1：查询点到线段的最近点，成功
SELECT '' AS thirty, p.f1, l.s, p.f1 ## l.s AS closest
FROM LSEG_TBL l, POINT_TBL p;