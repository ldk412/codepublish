-- @testpoint: Regress, Function, Hs_primary_extremes
-- @owner: zhangtao

-- 调用函数hs_locks_drop和hs_locks_create并提交，成功
BEGIN;
SELECT hs_locks_drop(257);
SELECT hs_locks_create(257);
SELECT count(*) > 257 FROM pg_locks;
COMMIT;


