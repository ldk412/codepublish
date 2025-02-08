-- @testpoint: Regress, Function, Executor_Hash_Part
-- @owner: zhongshikang
create or replace function part_hashint4_noop(value int4, seed int8)
    returns int8 as $$
select value + seed;
$$ language sql immutable;
create operator class part_test_int4_ops
    for type int4
    using hash as
    operator 1 =,
    function 2 part_hashint4_noop(int4, int8);

create or replace function part_hashtext_length(value text, seed int8)
    RETURNS int8 AS $$
select length(coalesce(value, ''))::int8
$$ language sql immutable;
create operator class part_test_text_ops
    for type text
    using hash as
    operator 1 =,
    function 2 part_hashtext_length(text, int8);
-- 创建带有哈希分区的表
CREATE TABLE mchash (a int, b text, c jsonb)
  PARTITION BY HASH (a part_test_int4_ops, b part_test_text_ops);
-- 预期：成功创建表