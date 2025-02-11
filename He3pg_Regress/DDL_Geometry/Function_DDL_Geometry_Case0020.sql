-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：将PATH_TBL表中的路径转换为多边形。

-- Step1：将路径转换为多边形（仅闭合路径），成功
SELECT '' AS four, polygon(f1)
FROM PATH_TBL
WHERE isclosed(f1);

-- Step2：将路径转换为多边形（仅开放路径），成功
SELECT '' AS four, f1 AS open_path, polygon(pclose(f1)) AS polygon
FROM PATH_TBL
WHERE isopen(f1);