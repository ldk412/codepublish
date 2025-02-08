-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 验证 ALTER TABLE RESET TOAST 选项，预期成功
DO $$
    DECLARE
        toast_oid OID;
        toast_reloptions TEXT;
    BEGIN
        -- 获取 TOAST 表的 OID
        SELECT reltoastrelid INTO toast_oid
        FROM pg_class
        WHERE oid = 'reloptions_test'::regclass;

        -- 重置 TOAST 表的存储参数
        ALTER TABLE reloptions_test RESET (toast.autovacuum_vacuum_cost_delay);

        -- 获取重置后的 TOAST 表的 reloptions
        SELECT reloptions INTO toast_reloptions
        FROM pg_class
        WHERE oid = toast_oid;

        -- 输出重置后的 TOAST 表的 reloptions
        RAISE NOTICE 'TOAST table reloptions after RESET: %', toast_reloptions;
    END $$;