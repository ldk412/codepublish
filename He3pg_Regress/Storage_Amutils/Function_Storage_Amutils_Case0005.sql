-- @testpoint: Regress, Function, Storage_Amutils
-- @owner: huangwei
-- 测试索引访问方法的通用属性，成功
SELECT amname, prop, pg_indexam_has_property(a.oid, prop) AS p
FROM pg_am a,
     unnest(array['can_order', 'can_unique', 'can_multi_col',
                  'can_exclude', 'can_include', 'bogus']::text[])
     WITH ORDINALITY AS u(prop, ord)
WHERE amtype = 'i'
ORDER BY amname, ord;
-- 预期结果：
-- amname |     prop      | p 
----------+---------------+---
-- brin   | can_order     | f
-- brin   | can_unique    | f
-- brin   | can_multi_col | t
-- brin   | can_exclude   | f
-- brin   | can_include   | f
-- brin   | bogus         | 
-- btree  | can_order     | t
-- btree  | can_unique    | t
-- btree  | can_multi_col | t
-- btree  | can_exclude   | t
-- btree  | can_include   | t
-- btree  | bogus         | 
-- gin    | can_order     | f
-- gin    | can_unique    | f
-- gin    | can_multi_col | t
-- gin    | can_exclude   | f
-- gin    | can_include   | f
-- gin    | bogus         | 
-- gist   | can_order     | f
-- gist   | can_unique    | f
-- gist   | can_multi_col | t
-- gist   | can_exclude   | t
-- gist   | can_include   | f
-- gist   | bogus         | 
-- hash   | can_order     | f
-- hash   | can_unique    | f
-- hash   | can_multi_col | f
-- hash   | can_exclude   | t
-- hash   | can_include   | f
-- hash   | bogus         | 
-- spgist | can_order     | f
-- spgist | can_unique    | f
-- spgist | can_multi_col | f
-- spgist | can_exclude   | t
-- spgist | can_include   | f
-- spgist | bogus         | 
-- (36 rows)