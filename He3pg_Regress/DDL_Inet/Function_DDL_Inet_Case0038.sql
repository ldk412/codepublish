-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
-- 预期：成功
SELECT * FROM inet_tbl WHERE i <> '192.168.1.0/24'::cidr ORDER BY i;
SET enable_seqscan TO on;
DROP INDEX inet_idx3;