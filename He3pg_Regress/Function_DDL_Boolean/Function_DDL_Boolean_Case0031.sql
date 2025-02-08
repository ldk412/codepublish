-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例31: 清理测试环境
--Step 1:
DROP TABLE IF EXISTS test_array_table;
--Step 2:
DROP TABLE IF EXISTS test_custom_table;
--Step 3:
DROP TABLE IF EXISTS test_event_table;
--Step 4:
DROP TABLE IF EXISTS test_json_table;
--Step 5:
DROP TABLE IF EXISTS test_partition_default_table;
--Step 6:
DROP TABLE IF EXISTS test_partition_table;
--Step 7:
DROP TABLE IF EXISTS test_rule_table;
--Step 8:
DROP TABLE IF EXISTS test_trigger_table;
--Step 9:
DROP TABLE IF EXISTS test_ts_config_table;
--Step 10:
DROP TABLE IF EXISTS test_tsvector_table;
--Step 11:
DROP VIEW test_view;
DROP TABLE IF EXISTS test_view_table;
--Step 12:
DROP TABLE IF EXISTS test_xml_table;
--Step 13:
DROP ROUTINE IF EXISTS test_event_trigger() CASCADE  ;
--Step 14:
DROP ROUTINE IF EXISTS test_procedure(b bool);
--Step 15:
DROP ROUTINE IF EXISTS test_trigger() ;
--Step 16:
DROP TEXT SEARCH CONFIGURATION IF EXISTS test_ts_config;
--Step 17:
DROP TYPE IF EXISTS test_type;