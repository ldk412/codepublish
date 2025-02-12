-- @testpoint: Regress, Function, DDL_Inet
-- @owner: lijing3 
--12：测试文本转换和设置掩码长度
-- 预期：成功
SELECT '' AS ten, set_masklen(inet(text(i)), 24) FROM INET_TBL;