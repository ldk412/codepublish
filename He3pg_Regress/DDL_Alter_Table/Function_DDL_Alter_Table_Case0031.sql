-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例31: 清理测试环境。预期结果：成功
--Step1: 设置客户端消息级别为警告
SET client_min_messages TO 'warning';

--Step2: 删除可能存在的角色
DROP ROLE IF EXISTS regress_alter_table_user1;

--Step3: 重置客户端消息级别
RESET client_min_messages;


