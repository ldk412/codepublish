-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 
--用例描述：测试 JSON 行转 JSON
--row_to_json，成功
SELECT row_to_json(row(1,'foo'));

--row_to_json，成功
SELECT row_to_json(q)
FROM (SELECT $$a$$ || x AS b,
         y AS c,
         ARRAY[ROW(x.*,ARRAY[1,2,3]),
               ROW(y.*,ARRAY[4,5,6])] AS z
      FROM generate_series(1,2) x,
           generate_series(4,5) y) q;

--row_to_json，成功
SELECT row_to_json(q,true)
FROM (SELECT $$a$$ || x AS b,
         y AS c,
         ARRAY[ROW(x.*,ARRAY[1,2,3]),
               ROW(y.*,ARRAY[4,5,6])] AS z
      FROM generate_series(1,2) x,
           generate_series(4,5) y) q;

--创建临时表，成功
CREATE TEMP TABLE rows AS
SELECT x, 'txt' || x as y
FROM generate_series(1,3) AS x;

--row_to_json，成功
SELECT row_to_json(q,true)
FROM rows q;

--row_to_json，成功
SELECT row_to_json(row((select array_agg(x) as d from generate_series(5,10) x)),false);