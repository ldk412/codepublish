-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例56：创建哈希分区表并插入数据，成功
CREATE OR REPLACE FUNCTION part_hashint4_noop(value int4, seed int8) RETURNS int8 AS $$
SELECT value + seed;
$$ LANGUAGE SQL IMMUTABLE;

DROP OPERATOR FAMILY IF EXISTS part_test_int4_ops USING HASH;
CREATE OPERATOR CLASS part_test_int4_ops FOR TYPE int4 USING HASH AS
OPERATOR 1 =,
FUNCTION 2 part_hashint4_noop(int4, int8);

CREATE OR REPLACE FUNCTION part_hashtext_length(value text, seed int8) RETURNS int8 AS $$
SELECT length(coalesce(value, ''))::int8
$$ LANGUAGE SQL IMMUTABLE;

DROP OPERATOR FAMILY IF EXISTS part_test_text_ops USING HASH;
CREATE OPERATOR CLASS part_test_text_ops FOR TYPE text USING HASH AS
OPERATOR 1 =,
FUNCTION 2 part_hashtext_length(text, int8);

CREATE TABLE hash_parted (a int) PARTITION BY HASH (a part_test_int4_ops);
CREATE TABLE hpart0 PARTITION OF hash_parted FOR VALUES WITH (modulus 4, remainder 0);
CREATE TABLE hpart1 PARTITION OF hash_parted FOR VALUES WITH (modulus 4, remainder 1);
CREATE TABLE hpart2 PARTITION OF hash_parted FOR VALUES WITH (modulus 4, remainder 2);
CREATE TABLE hpart3 PARTITION OF hash_parted FOR VALUES WITH (modulus 4, remainder 3);

