-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例34: 清理测试环境。
--Step1: 删除函数和聚合函数
DROP FUNCTION IF EXISTS custom_type_send(custom_type) CASCADE;
DROP FUNCTION IF EXISTS custom_type_recv(internal) CASCADE;
DROP FUNCTION IF EXISTS custom_function(custom_type) CASCADE;
DROP FUNCTION IF EXISTS custom_agg(custom_type) CASCADE;
DROP FUNCTION IF EXISTS custom_window(custom_type) CASCADE;
DROP FUNCTION IF EXISTS custom_trigger() CASCADE;
--Step2: 删除触发器和规则
DROP TRIGGER IF EXISTS custom_trigger ON custom_table CASCADE;
DROP RULE IF EXISTS custom_rule ON custom_table CASCADE;

--Step3: 删除视图
DROP VIEW IF EXISTS custom_view CASCADE;

--Step4: 删除存储过程
DROP PROCEDURE IF EXISTS custom_procedure(custom_type) CASCADE;



