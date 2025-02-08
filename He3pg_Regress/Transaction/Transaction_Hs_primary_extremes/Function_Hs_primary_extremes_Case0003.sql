-- @testpoint: Regress, Function, Hs_primary_extremes
-- @owner: zhangtao

-- @testpoint: Regress, Function, hs_primary_extremes
-- @owner: zhangtao
-- 创建函数hs_locks_create，成功
CREATE OR REPLACE FUNCTION hs_locks_create (n integer)
RETURNS void
LANGUAGE plpgsql
AS $$
BEGIN
      IF n <= 0 THEN
		CHECKPOINT;
		RETURN;
END IF;
EXECUTE 'CREATE TABLE hs_locks_' || n::text || ' ()';
PERFORM hs_locks_create(n - 1);
      RETURN;
EXCEPTION WHEN raise_exception THEN NULL; END;
$$;