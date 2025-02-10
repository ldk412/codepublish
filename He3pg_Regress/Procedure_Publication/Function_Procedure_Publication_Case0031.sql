-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 清理测试环境
-- 预期结果：成功
DROP PUBLICATION testpub_default;
DROP PUBLICATION testpib_ins_trunct;
DROP PUBLICATION testpub_fortbl;
DROP SCHEMA pub_test CASCADE;
--NOTICE:  drop cascades to table pub_test.testpub_nopk
RESET SESSION AUTHORIZATION;
drop sequence if exists testpub_tbl1_id_seq CASCADE;
drop table if exists testpub_tbl1 CASCADE;
drop view if exists testpub_view CASCADE;
drop table if exists testpub_parted CASCADE;
DROP ROLE regress_publication_user, regress_publication_user2;
DROP ROLE regress_publication_user_dummy;