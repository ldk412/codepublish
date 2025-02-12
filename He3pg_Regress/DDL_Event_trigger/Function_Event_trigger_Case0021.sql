-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试启用和禁用事件触发器
-- 禁用事件触发器，成功
ALTER EVENT TRIGGER regress_event_trigger DISABLE;

-- 执行 DDL 命令，触发器不会触发，成功
CREATE TABLE event_trigger_fire1 (a int);

-- 启用事件触发器，成功
ALTER EVENT TRIGGER regress_event_trigger ENABLE;




--清理环境
drop event regress_event_trigger;
drop event regress_event_trigger_end;
drop event regress_event_trigger2;
drop table event_trigger_fire1;





