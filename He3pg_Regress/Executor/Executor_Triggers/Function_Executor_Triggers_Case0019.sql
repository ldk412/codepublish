-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 创建表并测试触发器（预期成功）

-- 创建序列
CREATE SEQUENCE ttdummy_seq INCREMENT 10 START 0 MINVALUE 0;

-- 创建表
CREATE TABLE tttest (
                        price_id INT4,
                        price_val INT4,
                        price_on INT4,
                        price_off INT4 DEFAULT 999999
);

-- 定义触发器函数 ttdummy
CREATE OR REPLACE FUNCTION ttdummy()
    RETURNS TRIGGER AS $$
BEGIN
    -- 对于 DELETE 操作，设置 price_off 为当前时间戳或其他默认值
    IF TG_OP = 'DELETE' THEN
        NEW.price_off := EXTRACT(EPOCH FROM CURRENT_TIMESTAMP); -- 示例：设置为当前时间戳
        RETURN OLD; -- DELETE 操作通常返回 OLD
    END IF;

    -- 对于 UPDATE 操作，处理 price_on 和 price_off 的值
    IF TG_OP = 'UPDATE' THEN
        -- 示例逻辑：如果 price_on 为 NULL，则设置为当前时间戳
        IF NEW.price_on IS NULL THEN
            NEW.price_on := EXTRACT(EPOCH FROM CURRENT_TIMESTAMP);
        END IF;
        -- 示例逻辑：如果 price_off 为 NULL，则设置为默认值 999999
        IF NEW.price_off IS NULL THEN
            NEW.price_off := 999999;
        END IF;
        RETURN NEW;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 定义触发器函数 autoinc
CREATE OR REPLACE FUNCTION autoinc()
    RETURNS TRIGGER AS $$
DECLARE
    seq_value INT;
BEGIN
    -- 获取序列的下一个值
    SELECT nextval('ttdummy_seq') INTO seq_value;

    -- 设置 price_on 为序列值
    NEW.price_on := seq_value;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 创建触发器 ttdummy
CREATE TRIGGER ttdummy
    BEFORE DELETE OR UPDATE ON tttest
    FOR EACH ROW
EXECUTE FUNCTION ttdummy();

-- 创建触发器 ttserial
CREATE TRIGGER ttserial
    BEFORE INSERT OR UPDATE ON tttest
    FOR EACH ROW
EXECUTE FUNCTION autoinc();

-- 插入数据
INSERT INTO tttest (price_id, price_val, price_on) VALUES (1, 1, NULL);
INSERT INTO tttest (price_id, price_val, price_on) VALUES (2, 2, NULL);
INSERT INTO tttest (price_id, price_val, price_on) VALUES (3, 3, 0);