-- @testpoint: Regress, Function, Storage_Reloptions
-- @owner: huangwei
-- 混合 TOAST 和堆选项，预期成功
DROP TABLE reloptions_test;
CREATE TABLE reloptions_test (s VARCHAR) WITH (toast.autovacuum_vacuum_cost_delay = 23, autovacuum_vacuum_cost_delay = 24, fillfactor = 40);
SELECT reloptions FROM pg_class WHERE oid = 'reloptions_test'::regclass;
SELECT reloptions FROM pg_class WHERE oid = (
    SELECT reltoastrelid FROM pg_class WHERE oid = 'reloptions_test'::regclass);