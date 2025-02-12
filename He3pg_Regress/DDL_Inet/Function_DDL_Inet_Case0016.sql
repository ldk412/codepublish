-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--13：测试 B-tree 索引
-- 预期：成功
drop index if exists inet_idx1;
CREATE INDEX inet_idx1 ON inet_tbl(i);
SET enable_seqscan TO off;
SELECT * FROM inet_tbl WHERE i<<'192.168.1.0/24'::cidr;
SELECT * FROM inet_tbl WHERE i<<='192.168.1.0/24'::cidr;
SET enable_seqscan TO on;
DROP INDEX inet_idx1;