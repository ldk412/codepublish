-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--2：验证 CIDR 和 INET 的无效输入
-- 预期：失败（无效的 CIDR 输入）
INSERT INTO INET_TBL (c, i) VALUES ('192.168.1.2/30', '192.168.1.226');