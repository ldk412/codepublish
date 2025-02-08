-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen
-- 创建触发器 check_pkeys_fkey_cascade

-- 定义触发器函数
CREATE OR REPLACE FUNCTION check_foreign_key()
    RETURNS TRIGGER AS $$
DECLARE
    action_type TEXT := TG_ARGV[0];
    action_mode TEXT := TG_ARGV[1];
    pkey1_name TEXT := TG_ARGV[2];
    pkey2_name TEXT := TG_ARGV[3];
    fkeys_table TEXT := TG_ARGV[4];
    fkey1_name TEXT := TG_ARGV[5];
    fkey2_name TEXT := TG_ARGV[6];
    fkeys2_table TEXT := TG_ARGV[7];
    fkey21_name TEXT := TG_ARGV[8];
    fkey22_name TEXT := TG_ARGV[9];

    row_count INTEGER;
BEGIN
    -- 检查外键表 fkeys 中是否存在匹配的外键
    EXECUTE format('SELECT COUNT(*) FROM %I WHERE %I = $1 AND %I = $2',
                   fkeys_table, fkey1_name, fkey2_name)
        INTO row_count
        USING OLD.pkey1_name, OLD.pkey2_name;

    IF row_count > 0 THEN
        IF action_mode = 'cascade' THEN
            IF TG_OP = 'DELETE' THEN
                EXECUTE format('DELETE FROM %I WHERE %I = $1 AND %I = $2',
                               fkeys_table, fkey1_name, fkey2_name)
                    USING OLD.pkey1_name, OLD.pkey2_name;
            ELSIF TG_OP = 'UPDATE' THEN
                EXECUTE format('UPDATE %I SET %I = $1, %I = $2 WHERE %I = $3 AND %I = $4',
                               fkeys_table, fkey1_name, fkey2_name, fkey1_name, fkey2_name)
                    USING NEW.pkey1_name, NEW.pkey2_name, OLD.pkey1_name, OLD.pkey2_name;
            END IF;
        ELSE
            RAISE EXCEPTION 'Cannot delete or update primary key because it is referenced by foreign key in table %',
                fkeys_table;
        END IF;
    END IF;

    -- 检查外键表 fkeys2 中是否存在匹配的外键
    EXECUTE format('SELECT COUNT(*) FROM %I WHERE %I = $1 AND %I = $2',
                   fkeys2_table, fkey21_name, fkey22_name)
        INTO row_count
        USING OLD.pkey1_name, OLD.pkey2_name;

    IF row_count > 0 THEN
        IF action_mode = 'cascade' THEN
            IF TG_OP = 'DELETE' THEN
                EXECUTE format('DELETE FROM %I WHERE %I = $1 AND %I = $2',
                               fkeys2_table, fkey21_name, fkey22_name)
                    USING OLD.pkey1_name, OLD.pkey2_name;
            ELSIF TG_OP = 'UPDATE' THEN
                EXECUTE format('UPDATE %I SET %I = $1, %I = $2 WHERE %I = $3 AND %I = $4',
                               fkeys2_table, fkey21_name, fkey22_name, fkey21_name, fkey22_name)
                    USING NEW.pkey1_name, NEW.pkey2_name, OLD.pkey1_name, OLD.pkey2_name;
            END IF;
        ELSE
            RAISE EXCEPTION 'Cannot delete or update primary key because it is referenced by foreign key in table %',
                fkeys2_table;
        END IF;
    END IF;

    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    ELSE
        RETURN NEW;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- 创建触发器 check_pkeys_fkey_cascade （预期成功）
CREATE TRIGGER check_pkeys_fkey_cascade
    BEFORE DELETE OR UPDATE ON pkeys
    FOR EACH ROW
EXECUTE FUNCTION check_foreign_key(2, 'cascade', 'pkey1', 'pkey2', 'fkeys', 'fkey1', 'fkey2', 'fkeys2', 'fkey21', 'fkey22');
