-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试 OID 列，预期成功

--预期失败，ERROR: syntax error at or near "OIDS"
CREATE TABLE has_oid (x INTEGER) WITH OIDS;

--成功
CREATE TABLE no_oid (y INTEGER);

--预期失败，ERROR: relation "has_oid" does not exist
CREATE TABLE like_test (z INTEGER, LIKE has_oid);
SELECT oid FROM like_test;

CREATE TABLE like_test2 (z INTEGER, LIKE no_oid);

-- 预期失败：column "oid" does not exist
SELECT oid FROM like_test2;
CREATE TABLE like_test3 (z INTEGER, LIKE has_oid, LIKE no_oid);
SELECT oid FROM like_test3;
CREATE TABLE like_test4 (z INTEGER, PRIMARY KEY(oid), LIKE has_oid);
SELECT oid FROM like_test4;
CREATE TABLE like_test5 (z INTEGER, LIKE no_oid) WITH OIDS;
SELECT oid FROM like_test5;