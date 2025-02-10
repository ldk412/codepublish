-- @testpoint: Regress, Function, Event_trigger
-- @owner: zhangtao 
-- 用例描述：测试非超级用户删除事件触发器
-- 创建角色并切换到该角色，成功
CREATE ROLE regress_evt_user;
SET ROLE regress_evt_user;

-- 非超级用户创建事件触发器，失败
-- CREATE EVENT TRIGGER regress_event_trigger_noperms ON ddl_command_start
--    EXECUTE PROCEDURE test_event_trigger();

-- 切换回超级用户，成功
RESET ROLE;

--清理环境
drop role regress_evt_user;