-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试创建事件触发器时返回类型不匹配
-- 创建事件触发器，失败（返回类型不匹配）
 CREATE EVENT TRIGGER regress_event_trigger
    ON ddl_command_start
    EXECUTE PROCEDURE pg_backend_pid();  --fail