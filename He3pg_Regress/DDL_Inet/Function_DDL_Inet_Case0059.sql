-- @testpoint: Regress, Function, DDL_Inet
-- @owner: zhangwenlin 
--18：测试不同地址族的合并
-- 预期：失败（不同地址族）
INSERT INTO INET_TBL (c, i) VALUES ('10', '10::/8');