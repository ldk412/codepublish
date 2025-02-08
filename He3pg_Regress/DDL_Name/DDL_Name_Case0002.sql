-- @testpoint: Regress, Function, Name
-- @owner: chenxumei

-- 测试用例2：创建表并插入`name`类型数据
-- 用例描述：创建一个表`NAME_TBL`，其中包含一个`name`类型的字段`f1`，并插入多条数据，包括不同长度的字符串，验证`name`类型的存储和截断行为。
-- Step1：创建表
CREATE TABLE NAME_TBL(f1 name);
-- Step2：插入多条数据
INSERT INTO NAME_TBL(f1) VALUES ('1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890ABCDEFGHIJKLMNOPQR');
INSERT INTO NAME_TBL(f1) VALUES ('1234567890abcdefghijklmnopqrstuvwxyz1234567890abcdefghijklmnopqr');
INSERT INTO NAME_TBL(f1) VALUES ('asdfghjkl;');
INSERT INTO NAME_TBL(f1) VALUES ('343f%2a');
INSERT INTO NAME_TBL(f1) VALUES ('d34aaasdf');
INSERT INTO NAME_TBL(f1) VALUES ('');
INSERT INTO NAME_TBL(f1) VALUES ('1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ');
-- 预期结果：表`NAME_TBL`创建成功，插入的数据中，超过63字符的部分被截断，插入成功。

