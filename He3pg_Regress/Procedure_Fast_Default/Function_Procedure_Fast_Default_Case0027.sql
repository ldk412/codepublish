-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 测试触发器和默认值，预期成功
CREATE FUNCTION test_trigger()
    RETURNS trigger
    LANGUAGE plpgsql
AS '
begin
    raise notice ''old tuple: %'', to_json(OLD)::text;
    if TG_OP = ''DELETE''
    then
       return OLD;
    else
       return NEW;
    end if;
end;
';
CREATE TABLE t (id serial PRIMARY KEY, a int, b int, c int);
INSERT INTO t (a,b,c) VALUES (1,2,3);
ALTER TABLE t ADD COLUMN x int NOT NULL DEFAULT 4;
ALTER TABLE t ADD COLUMN y int NOT NULL DEFAULT 5;
CREATE TRIGGER a BEFORE UPDATE ON t FOR EACH ROW EXECUTE PROCEDURE test_trigger();
SELECT * FROM t;
UPDATE t SET y = 2;