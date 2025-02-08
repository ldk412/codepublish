-- @testpoint: Regress, Function, DML_Arrays
-- @owner: wuxiaofeng 
-- 创建函数
CREATE OR REPLACE FUNCTION unnest1(anyarray)
RETURNS SETOF ANYELEMENT AS $$
SELECT $1[s] FROM generate_subscripts($1,1) g(s);
$$ LANGUAGE SQL IMMUTABLE;

CREATE OR REPLACE FUNCTION unnest2(anyarray)
RETURNS SETOF ANYELEMENT AS $$
SELECT $1[s1][s2] FROM generate_subscripts($1,1) g1(s1),
                   generate_subscripts($1,2) g2(s2);
$$ LANGUAGE SQL IMMUTABLE;

-- 测试 `unnest` 函数
SELECT * FROM unnest1(array[1,2,3]);
SELECT * FROM unnest2(array[[1,2,3],[4,5,6]]);

-- 清理环境
DROP FUNCTION unnest1(anyarray);
DROP FUNCTION unnest2(anyarray);