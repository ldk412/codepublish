--  @owner:ruanxiaodong
--  @testpoint:修改行访问控制策略影响的用户

-- 环境准备；expect:成功
DROP TABLE IF EXISTS all_data CASCADE;
CREATE TABLE all_data (
    id INT,
    role VARCHAR(100),
    data VARCHAR(100)
);

ALTER TABLE all_data ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS all_data_rls ON all_data;
CREATE POLICY all_data_rls ON all_data USING (role = CURRENT_USER);

DROP USER IF EXISTS test_user1;
CREATE USER test_user1 PASSWORD 'Xiaxia@123';

-- 修改行访问控制策略影响的用户；expect:成功
DROP POLICY IF EXISTS all_data_rls ON all_data;
CREATE POLICY all_data_rls ON all_data TO test_user1 USING (role = CURRENT_USER);

-- 清理环境；expect:成功
DROP POLICY IF EXISTS all_data_rls ON all_data;

DROP TABLE IF EXISTS all_data CASCADE;

DROP USER IF EXISTS test_user1;