-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--14：测试 GiST 索引
-- 预期：成功
drop index if exists inet_idx2;
CREATE INDEX inet_idx2 ON inet_tbl using gist (i inet_ops);
SET enable_seqscan TO off;
SELECT * FROM inet_tbl WHERE i << '192.168.1.0/24'::cidr ORDER BY i;