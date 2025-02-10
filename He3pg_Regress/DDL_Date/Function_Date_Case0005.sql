-- @testpoint: Regress, Function, Date
-- @owner: zhangtao 
-- 设置搜索路径
SET search_path = collate_tests;



-- 计算与2000年1月1日的天数差，成功
SELECT f1 - date '2000-01-01' AS "Days From 2K" FROM DATE_TBL;

-- 计算与纪元（1970年1月1日）的天数差，成功
SELECT f1 - date 'epoch' AS "Days From Epoch" FROM DATE_TBL;

-- 计算昨天与今天的天数差，成功
SELECT date 'yesterday' - date 'today' AS "One day";

-- 计算今天与明天的天数差，成功
SELECT date 'today' - date 'tomorrow' AS "One day";