-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证 TOAST 选项，预期成功

DROP TABLE IF EXISTS reloptions_test;

-- 创建表并设置 TOAST 表的存储参数
CREATE TABLE reloptions_test (s VARCHAR) WITH (toast.autovacuum_vacuum_cost_delay = 23);

-- 获取 TOAST 表的 OID
DO $$
    DECLARE
        toast_oid OID;
    BEGIN
        SELECT reltoastrelid INTO toast_oid
        FROM pg_class
        WHERE oid = 'reloptions_test'::regclass;

        -- 输出 TOAST 表的 reloptions
        RAISE NOTICE 'TOAST table reloptions: %', (
            SELECT reloptions
            FROM pg_class
            WHERE oid = toast_oid
        );
    END $$;
