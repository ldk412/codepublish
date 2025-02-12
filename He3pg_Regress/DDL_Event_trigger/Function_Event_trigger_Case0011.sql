-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建带有无效命令标签的事件触发器
-- 创建事件触发器，失败（create skunkcabbage 不是有效的命令标签）
 CREATE EVENT TRIGGER regress_event_trigger2 ON ddl_command_start
    WHEN TAG IN ('create table', 'create skunkcabbage')
    EXECUTE PROCEDURE test_event_trigger();  --fail