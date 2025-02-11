-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--15：测试 SP-GiST 索引
-- 预期：成功
drop  index if exists  inet_idx3;
CREATE INDEX inet_idx3 ON inet_tbl using spgist (i);
SET enable_seqscan TO off;
SELECT * FROM inet_tbl WHERE i << '192.168.1.0/24'::cidr ORDER BY i;