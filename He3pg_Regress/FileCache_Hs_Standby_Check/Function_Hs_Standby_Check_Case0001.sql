-- @testpoint: Regress, Function, Hs_Standby_Check
-- @owner: huangwei

-- 测试用例 1：检查是否在备机上运行
-- 预期：如果返回 false，则测试失败
-- 描述：检查是否在备机上运行，只有在备机上运行时，后续测试才会继续
SELECT CASE pg_is_in_recovery() WHEN FALSE THEN
                                        'These tests are intended only for execution on a standby server that is reading ' ||
                                        'WAL from a server upon which the regression database is already created and into ' ||
                                        'which src/test/regress/sql/hs_primary_setup.sql has been run'
                                ELSE
                                    'Tests are running on a standby server during recovery'
           END;