-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen
-- 定义触发器函数
-- 创建触发器函数 check_primary_key，预期成功

-- 创建第二个触发器check_fkeys_pkey2_exist（预期成功）
CREATE TRIGGER check_fkeys_pkey2_exist
    BEFORE INSERT OR UPDATE ON fkeys
    FOR EACH ROW
EXECUTE FUNCTION check_primary_key('fkey3', 'fkeys2', 'pkey23', 'pkey3', 'pkey4');

-- 创建触发器 check_fkeys2_pkey_exist（预期成功）
create trigger check_fkeys2_pkey_exist
    before insert or update on fkeys2
    for each row
execute procedure check_primary_key ('fkey21', 'fkey22', 'pkeys', 'pkey1', 'pkey2');