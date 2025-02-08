-- @testpoint: Regress, Function, Transaction_Hs_Standby_Allowed
-- @owner: zhongshikang 
-- 将表 hs1 的数据复制到文件
COPY hs1 TO '/tmp/copy_test';
-- 预期：成功复制数据到文件
-- 验证文件内容
\! cat /tmp/copy_test
-- 预期：文件内容为表 hs1 的数据
-- 结果：
-- 1