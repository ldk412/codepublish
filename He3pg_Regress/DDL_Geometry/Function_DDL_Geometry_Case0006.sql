-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
用例描述：查询LSEG_TBL表中的线段与POINT_TBL表中的点的交点。

-- Step1：查询线段与点的交点，成功
SELECT '' AS count, p.f1, l.s, l.s # p.f1 AS intersection
FROM LSEG_TBL l, POINT_TBL p;