-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例3: 查询2000年之前的日期数据。预期结果：成功
SELECT f1 AS "Nine" FROM DATE_TBL WHERE f1 < '2000-01-01';

