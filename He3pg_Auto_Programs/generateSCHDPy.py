# -*- coding: utf-8 -*-
import os


def get_sql_files_in_folder(root_folder):
    """
    遍历文件夹，获取所有 .sql 文件的路径，并按顺序格式化路径
    """
    result = []

    # 获取文件夹A的名称
    folder_name = os.path.basename(root_folder)

    # 使用 os.walk 遍历文件夹及其子文件夹
    for dirpath, dirnames, filenames in os.walk(root_folder):
        for filename in filenames:
            # 判断文件是否是 .sql 文件
            if filename.endswith(".sql"):
                # 获取相对路径并格式化输出
                relative_path = os.path.relpath(dirpath, root_folder)
                relative_path = relative_path.replace("\\", "/")  # 保证路径统一为正斜杠
                formatted_path = f"test:{folder_name}/{relative_path}/{filename[:-4]}"  # 加上文件夹A并去掉 .sql 后缀

                # 将结果保存到列表中
                result.append(formatted_path)

    return result


def write_to_file(output_file, lines):
    """
    将结果写入输出文件
    """
    with open(output_file, "w") as f:
        for line in lines:
            f.write(line + "\n")


def main():
    # 设置文件夹 A 的路径（替换为实际路径）
    folder_A = r'D:\AWorkProjects\TestCommitFile\he3db_pg_public\He3pg_Regress'
    output_file = 'schedule2.schd'  # 输出的文件名

    # 获取文件夹内的所有 .sql 文件，并格式化路径
    sql_files = get_sql_files_in_folder(folder_A)

    # 将结果写入输出文件
    write_to_file(output_file, sql_files)
    print(f"输出结果已保存到 {output_file}")


if __name__ == "__main__":
    main()
