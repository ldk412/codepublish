import java.io.*;
import java.nio.file.*;
import java.nio.file.attribute.BasicFileAttributes;

public class generateSCHD {

    public static void main(String[] args) {
        // 设置文件夹 A 的路径（替换为实际路径）
        String folderA = "D:\\AWorkProjects\\TestCommitFile\\he3db_pg_public\\He3pg_Regress";
        String outputFile = "schedule1.schd";  // 输出的文件名

        try {
            // 获取文件夹 A 的名称
            String folderName = new File(folderA).getName();

            // 使用 Files.walkFileTree 遍历文件夹
            Path startPath = Paths.get(folderA);
            BufferedWriter writer = new BufferedWriter(new FileWriter(outputFile));

            Files.walkFileTree(startPath, new SimpleFileVisitor<Path>() {
                @Override
                public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) throws IOException {
                    // 检查文件是否以 .sql 结尾
                    if (file.toString().endsWith(".sql")) {
                        // 获取相对路径，并格式化为 test:A/B/function001 的格式
                        Path relativePath = startPath.relativize(file);
                        String formattedPath = "test:" + folderName + "/" + relativePath.toString().replace("\\", "/").replace(".sql", "");

                        // 写入到文件
                        writer.write(formattedPath);
                        writer.newLine();
                    }
                    return FileVisitResult.CONTINUE;
                }
            });

            writer.close();
            System.out.println("输出结果已保存到 " + outputFile);

        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
