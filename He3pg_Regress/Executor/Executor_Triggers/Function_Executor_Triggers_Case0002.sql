-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen

-- 定义触发器函数
CREATE OR REPLACE FUNCTION check_primary_key()
    RETURNS TRIGGER AS $$
DECLARE
    fkey1 TEXT := TG_ARGV[0];
    fkey2 TEXT := TG_ARGV[1];
    pkey TEXT := TG_ARGV[2];
    pkey1 TEXT := TG_ARGV[3];
    pkey2 TEXT := TG_ARGV[4];
    pkey_exists BOOLEAN;
BEGIN
    -- 构建动态SQL语句，检查主键是否存在
    EXECUTE format('SELECT EXISTS(SELECT 1 FROM %I WHERE %I = $1 AND %I = $2)',
                   pkey, pkey1, pkey2)
        INTO pkey_exists
        USING fkey1, fkey2;

    -- 如果主键不存在，抛出异常
    IF NOT pkey_exists THEN
        RAISE EXCEPTION 'Primary key (%s, %s) does not exist in table %s',
            fkey1, fkey2, pkey;
    END IF;

    -- 返回新行，允许插入或更新操作
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 创建第一个触发器check_fkeys_pkey_exist（预期成功）
CREATE TRIGGER check_fkeys_pkey_exist
    BEFORE INSERT OR UPDATE ON fkeys
    FOR EACH ROW
EXECUTE FUNCTION check_primary_key('fkey1', 'fkey2', 'pkeys', 'pkey1', 'pkey2');




