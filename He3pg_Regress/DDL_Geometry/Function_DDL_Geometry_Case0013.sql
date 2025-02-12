-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：查询PATH_TBL表中的路径的点数和路径。
-- Step1：创建表
DROP TABLE IF EXISTS PATH_TBL;
CREATE TABLE PATH_TBL (
                          id SERIAL PRIMARY KEY,
                          f1 PATH
);

-- Step2：插入测试数据
INSERT INTO PATH_TBL (f1) VALUES
                              ('[(0,0),(1,0),(1,1),(0,1)]'),  -- 单位正方形路径（闭合）
                              ('[(2,2),(4,2),(4,4),(2,4)]'),  -- 较大的正方形路径（闭合）
                              ('[(-1,-1),(1,-1),(1,1),(-1,1)]'), -- 包含原点的正方形路径（闭合）
                              ('[(0,0),(5,5)]'),  -- 简单的开放路径
                              ('[(10,10),(20,10),(20,20),(10,20)]'), -- 较大的正方形路径（闭合）
                              ('[(0,0),(1,1),(2,0)]'),  -- 三角形路径（闭合）
                              ('[(0,0),(1,1),(2,2)]');  -- 开放路径
-- Step1：查询路径的点数和路径，成功
SELECT '' AS eight, npoints(f1) AS npoints, f1 AS path
FROM PATH_TBL;