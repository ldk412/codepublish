-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例10：验证jsonb_agg函数
-- 用例描述：验证jsonb_agg函数的聚合功能
-- Step1：创建临时表rows
CREATE TEMP TABLE rows AS
SELECT x, 'txt' || x as y
FROM generate_series(1,3) AS x;
-- Step2：验证jsonb_agg聚合
SELECT jsonb_agg(q)
  FROM ( SELECT $$a$$ || x AS b, y AS c,
               ARRAY[ROW(x.*,ARRAY[1,2,3]),
               ROW(y.*,ARRAY[4,5,6])] AS z
         FROM generate_series(1,2) x,
              generate_series(4,5) y) q;
-- Step3：验证jsonb_agg按顺序聚合
SELECT jsonb_agg(q ORDER BY x, y)
  FROM rows q;
-- Step4：验证jsonb_agg处理NULL值
UPDATE rows SET x = NULL WHERE x = 1;
SELECT jsonb_agg(q ORDER BY x NULLS FIRST, y)
  FROM rows q;

