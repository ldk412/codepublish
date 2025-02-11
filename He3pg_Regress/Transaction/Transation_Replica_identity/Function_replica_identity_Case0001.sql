-- @testpoint: Regress, Function, replica_identity
-- @owner: ruanxiaodong 

DROP SEQUENCE IF EXISTS my_table_oid_seq;
CREATE SEQUENCE my_table_oid_seq;

-- 创建表，成功
DROP TABLE IF EXISTS test_replica_identity;
CREATE TABLE test_replica_identity (
       id serial primary key,
       keya text not null,
       keyb text not null,
       nonkey text,
       oid OID  DEFAULT nextval('my_table_oid_seq'),
       CONSTRAINT test_replica_identity_unique_defer UNIQUE (keya, keyb) DEFERRABLE,
       CONSTRAINT test_replica_identity_unique_nondefer UNIQUE (keya, keyb)
);

-- 创建其他表，成功
CREATE TABLE test_replica_identity_othertable (id serial primary key);