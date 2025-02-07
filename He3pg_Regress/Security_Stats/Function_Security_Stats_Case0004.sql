-- @testpoint: Regress, Function, Security_Stats
-- @owner: wuxiaofeng 
-- 用例描述4：创建等待统计信息更新的函数
-- 预期结果：成功
CREATE FUNCTION wait_for_stats() RETURNS void AS $$
DECLARE
  start_time timestamptz := clock_timestamp();
  updated1 bool;
  updated2 bool;
  updated3 bool;
  updated4 bool;
BEGIN
  FOR i IN 1 .. 300 LOOP
    SELECT (st.seq_scan >= pr.seq_scan + 1) INTO updated1
      FROM pg_stat_user_tables AS st, pg_class AS cl, prevstats AS pr
     WHERE st.relname='tenk2' AND cl.relname='tenk2';

    SELECT (st.idx_scan >= pr.idx_scan + 1) INTO updated2
      FROM pg_stat_user_tables AS st, pg_class AS cl, prevstats AS pr
     WHERE st.relname='tenk2' AND cl.relname='tenk2';

    SELECT (n_tup_ins > 0) INTO updated3
      FROM pg_stat_user_tables WHERE relname='trunc_stats_test4';

    SELECT (pr.snap_ts < pg_stat_get_snapshot_timestamp()) INTO updated4
      FROM prevstats AS pr;

    EXIT WHEN updated1 AND updated2 AND updated3 AND updated4;

    PERFORM pg_sleep_for('100 milliseconds');
    PERFORM pg_stat_clear_snapshot();
  END LOOP;

  RAISE LOG 'wait_for_stats delayed % seconds',
    EXTRACT(EPOCH FROM clock_timestamp() - start_time);
END
$$ LANGUAGE plpgsql;