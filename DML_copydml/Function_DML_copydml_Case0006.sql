-- @testpoint: Regress, Function, DML_copydml
-- @owner: xuhaixia 
-- 创建触发器函数，成功
CREATE FUNCTION qqq_trig() RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP IN ('INSERT', 'UPDATE') THEN
        RAISE NOTICE '% %', TG_OP, NEW.id;
        RETURN NEW;
    ELSE
        RAISE NOTICE '% %', TG_OP, OLD.id;
        RETURN OLD;
    END IF;
END
$$ LANGUAGE plpgsql;

-- 创建触发器，成功
CREATE TRIGGER qqqbef BEFORE INSERT OR UPDATE OR DELETE ON copydml_test
    FOR EACH ROW EXECUTE PROCEDURE qqq_trig();

CREATE TRIGGER qqqaf AFTER INSERT OR UPDATE OR DELETE ON copydml_test
    FOR EACH ROW EXECUTE PROCEDURE qqq_trig();

-- 测试触发器，成功
COPY (INSERT INTO copydml_test (t) VALUES ('f') RETURNING id) TO STDOUT;
-- 输出：NOTICE:  INSERT 8
--        8
--        NOTICE:  INSERT 8

COPY (UPDATE copydml_test SET t = 'g' WHERE t = 'f' RETURNING id) TO STDOUT;
-- 输出：NOTICE:  UPDATE 8
--        8
--        NOTICE:  UPDATE 8

COPY (DELETE FROM copydml_test WHERE t = 'g' RETURNING id) TO STDOUT;
-- 输出：NOTICE:  DELETE 8
--        8
--        NOTICE:  DELETE 8