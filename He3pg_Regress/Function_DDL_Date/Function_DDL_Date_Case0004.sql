-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例4: 查询2000年到2001年之间的日期数据。预期结果：成功
SELECT f1 AS "Three" FROM DATE_TBL WHERE f1 BETWEEN '2000-01-01' AND '2001-01-01';

