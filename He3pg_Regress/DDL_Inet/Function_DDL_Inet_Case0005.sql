-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
-- 预期：失败（无效的 CIDR 输入，从文本转换）
INSERT INTO INET_TBL (c, i) VALUES (cidr('ffff:ffff:ffff:ffff::/24'), '::192.168.1.226');