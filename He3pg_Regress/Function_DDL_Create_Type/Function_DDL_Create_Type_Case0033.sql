-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例33: 清理自定义类型测试环境。
--Step1: 删除自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
DROP TYPE IF EXISTS custom_type CASCADE;
DROP TYPE IF EXISTS opaque CASCADE;
DROP TYPE IF EXISTS child_type CASCADE;
DROP TYPE IF EXISTS parent_type CASCADE;
DROP TYPE IF EXISTS renamed_type CASCADE;
DROP TYPE IF EXISTS storage_type CASCADE;
DROP TYPE IF EXISTS case_int42 CASCADE;
DROP TYPE IF EXISTS custom_type_recv CASCADE;
DROP TYPE IF EXISTS custom_type_collation CASCADE;
DROP TYPE IF EXISTS custom_type_metadata CASCADE;
DROP TYPE IF EXISTS custom_type_permissions CASCADE;
DROP TYPE IF EXISTS custom_type_dependencies CASCADE;
DROP TYPE IF EXISTS custom_type_rename CASCADE;
DROP TYPE IF EXISTS custom_type_comments CASCADE;
DROP TYPE IF EXISTS custom_type_defaults CASCADE;
DROP TYPE IF EXISTS custom_type_constraints CASCADE;
DROP TYPE IF EXISTS custom_type_index CASCADE;
DROP TYPE IF EXISTS custom_type_partition CASCADE;
DROP TYPE IF EXISTS custom_type_trigger CASCADE;
DROP TYPE IF EXISTS custom_type_view CASCADE;
DROP TYPE IF EXISTS custom_type_rule CASCADE;
DROP TYPE IF EXISTS custom_type_procedure CASCADE;
DROP TYPE IF EXISTS custom_type_function CASCADE;
DROP TYPE IF EXISTS custom_type_aggregate CASCADE;
DROP TYPE IF EXISTS custom_type_window CASCADE;
DROP TYPE IF EXISTS custom_type_full_text_search CASCADE;
DROP TYPE IF EXISTS custom_type_sequence CASCADE;


