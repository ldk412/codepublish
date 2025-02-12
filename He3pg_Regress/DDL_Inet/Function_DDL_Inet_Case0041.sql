-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
-- 预期：成功
DROP TABLE IF EXISTS INET_TBL;
CREATE TABLE INET_TBL (c cidr, i inet);
SELECT i, c, i | c AS "or" FROM inet_tbl;