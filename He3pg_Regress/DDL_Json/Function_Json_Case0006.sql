-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 
--用例描述：测试 JSON 构造函数
--array_to_json，成功
SELECT array_to_json(array(select 1 as a));

--array_to_json，成功
SELECT array_to_json(array_agg(q),false) from (select x as b, x * 2 as c from generate_series(1,3) x) q;

--array_to_json，成功
SELECT array_to_json(array_agg(q),true) from (select x as b, x * 2 as c from generate_series(1,3) x) q;

--array_to_json，成功
SELECT array_to_json(array_agg(q),false)
  FROM ( SELECT $$a$$ || x AS b, y AS c,
               ARRAY[ROW(x.*,ARRAY[1,2,3]),
               ROW(y.*,ARRAY[4,5,6])] AS z
         FROM generate_series(1,2) x,
              generate_series(4,5) y) q;

--array_to_json，成功
SELECT array_to_json(array_agg(x),false) from generate_series(5,10) x;

--array_to_json，成功
SELECT array_to_json('{{1,5},{99,100}}'::int[]);