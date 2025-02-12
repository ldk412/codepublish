-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
-- 预期：失败（无效的 CIDR 输入）
INSERT INTO INET_TBL (c, i) VALUES ('1234::1234::1234', '::1.2.3.4');