-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
--18：测试不同地址族的合并，成功
INSERT INTO INET_TBL (c, i) VALUES ('10', '10::/8');