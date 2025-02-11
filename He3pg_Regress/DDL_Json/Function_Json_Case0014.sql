-- @testpoint: Regress, Function, Json
-- @owner: zhangtao 

--用例描述：测试 JSON 键值提取的扩展情况
--测试扩展 object_keys 结果集，初始结果集大小为 256，成功
SELECT count(*) FROM (
                         SELECT json_object_keys(json_object(array_agg(g)))
                         FROM (
                                  SELECT unnest(array['f'||n,n::text]) AS g
                                  FROM generate_series(1,300) AS n
                              ) x
                     ) y;
