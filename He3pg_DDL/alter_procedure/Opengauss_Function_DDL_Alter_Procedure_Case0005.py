"""
Copyright (c) 2022 Huawei Technologies Co.,Ltd.

openGauss is licensed under Mulan PSL v2.
You can use this software according to the terms and conditions of the Mulan PSL v2.
You may obtain a copy of Mulan PSL v2 at:

          http://license.coscl.org.cn/MulanPSL2

THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
See the Mulan PSL v2 for more details.
"""
"""
Case Type   : ALTER PROCEDURE
Case Name   : 非存储过程所有者系统管理员修改存储过程名称
Create At   : 2022/05/10
Owner       : opentestcase004
Description :
    1.创建用户
    2.新建用户创建procedure
    3.系统管理员修改存储过程名称
    4.查询系统表pg_proc中存储过程名称
    5.清理环境
Expect      :
    1.成功
    2.成功
    3.成功
    4.返回修改后的名称
    5.成功
History     :
"""

import os
import unittest
from yat.test import macro
from testcase.utils.Constant import Constant
from testcase.utils.CommonSH import CommonSH
from testcase.utils.Logger import Logger


class PROCEDURE(unittest.TestCase):
    def setUp(self):
        self.logger = Logger()
        self.primary_sh = CommonSH('PrimaryDbUser')
        self.Con = Constant()
        self.user = 'u_alter_procedure_0005'
        self.table = 't_alter_procedure_0005'
        self.procedure = 'p_alter_procedure_0005_01'
        self.procedure1 = 'p_alter_procedure_0005_02'

    def test_alter_procedure(self):
        self.logger.info(f'-----{os.path.basename(__file__)} start-----')
        step = 'step1:创建用户 expect:成功'
        self.logger.info(step)
        create_user = self.primary_sh.execut_db_sql(f'''
            drop user if exists {self.user} cascade;
            create user {self.user} with password '{macro.PASSWD_REPLACE}';''')
        self.logger.info(create_user)
        self.assertIn(self.Con.CREATE_ROLE_SUCCESS_MSG, create_user,
                      '执行失败' + step)

        step = 'step2:新建用户创建procedure expect:成功'
        self.logger.info(step)
        create_pro = self.primary_sh.execut_db_sql(
            f'''create or replace procedure {self.procedure}()
            is
            var1 int:= 1;
            var2 int:= 2;
            begin
            drop table if exists {self.table};
            create table {self.table}(c_int int);
            insert into {self.table} values(var1),(var2);
            end;''',
            sql_type=f" -U {self.user} -W '{macro.PASSWD_REPLACE}'")
        self.logger.info(create_pro)
        self.assertIn(self.Con.CREATE_PROCEDURE_SUCCESS_MSG, create_pro,
                      '执行失败' + step)

        step = 'step3:系统管理员修改存储过程名称 expect:成功'
        self.logger.info(step)
        alter_procedure = self.primary_sh.execut_db_sql(
            f'''set current_schema = {self.user};
            alter procedure {self.procedure}() rename to {self.procedure1};''')
        self.logger.info(alter_procedure)
        self.assertIn(self.Con.ALTER_FUNCTION_SUCCESS_MSG, alter_procedure,
                      '执行失败' + step)

        step = 'step4:查询系统表pg_proc中存储过程名称 expect:返回修改后的名称'
        self.logger.info(step)
        select_proname = self.primary_sh.execut_db_sql(f'''
            select proname from pg_proc where pronamespace = 
            (select oid from pg_namespace where nspname = '{self.user}');''')
        self.logger.info(select_proname)
        self.assertIn(self.procedure1, select_proname, '执行失败' + step)

    def tearDown(self):
        step = 'step5:清理环境 expect:清理环境成功'
        self.logger.info(step)
        clean_environment = self.primary_sh.execut_db_sql(
            f'''drop procedure {self.procedure1};''',
            sql_type=f" -U {self.user} -W '{macro.PASSWD_REPLACE}'")
        self.logger.info(clean_environment)
        clean_environment1 = self.primary_sh.execut_db_sql(
            f'''drop user {self.user};''')
        self.logger.info(clean_environment1)
        self.assertIn(self.Con.DROP_PROCEDURE_SUCCESS_MSG, clean_environment,
                      '执行失败' + step)
        self.assertIn(self.Con.DROP_ROLE_SUCCESS_MSG, clean_environment1,
                      '执行失败' + step)
        self.logger.info(f'-----{os.path.basename(__file__)} end-----')
