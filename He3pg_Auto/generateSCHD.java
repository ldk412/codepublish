import java.io.*;
import java.nio.file.*;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.ArrayList;
import java.util.List;

/**
 * @author fanfada@cmss.chinamobile.com
 * @date 2024/11/19 11:26
 */
public class generateSCHD {
    public static void main(String[] args) {

        String inputDir = "D:/AWorkProjects/TestCommitFile/he3db_pg_public/He3pg_DDL/partition/Hash";
        String[] path = inputDir.split("/");
        String outputFilePath = "D:\\SQL\\schedule\\" + path[path.length - 1] + ".schd";

        try {
            List<String> sqlFilePaths = findSqlFiles(inputDir);
            writeToFile(sqlFilePaths, outputFilePath);
            System.out.println("文件处理完成，结果已写入 " + outputFilePath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static void createFolders() {
        String sqlFolderPath = "D:/SQL";
        String testcaseFolderPath = sqlFolderPath + "/testcase";
        String scheduleFolderPath = sqlFolderPath + "/schedule";
        String expectFolderPath = sqlFolderPath + "/expect";
        createFolder(sqlFolderPath);
        createFolder(testcaseFolderPath);
        createFolder(scheduleFolderPath);
        createFolder(expectFolderPath);
    }

    public static void createFolder(String folderPath) {
        File folder = new File(folderPath);

        if (!folder.exists()) {
            if (folder.mkdirs()) {
                System.out.println("Folder created successfully: " + folderPath);
            } else {
                System.out.println("Folder creation failed: " + folderPath);
            }
        } else {
            System.out.println("The folder already exists: " + folderPath);
        }
    }

    public static void listFiles(File folder, PrintWriter writer, String path) {
        File[] files = folder.listFiles();
        if (files != null) {
            for (File file : files) {
                if (file.isFile()) {
                    String fileName = file.getName();
                    if (fileName.endsWith(".sql")) {
                        fileName = fileName.substring(0, fileName.length() - 4);
//                        fileName = fileName.toLowerCase();
                        writer.println("test:" + path + "/" + fileName);
                    }
                } else if (file.isDirectory()) {
                    String[] subpath = path.split("/");
                    listFiles(file, writer, path);
                }
            }
        }
    }

    public static List<String> findSqlFiles(String dirPath) throws IOException {
        List<String> sqlFilePaths = new ArrayList<>();
        Path startPath = Paths.get(dirPath);
        Files.walkFileTree(startPath, new SimpleFileVisitor<Path>() {
            @Override
            public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) throws IOException {

                if (file.toString().endsWith(".sql")) {

                    String relativePath = startPath.relativize(file).toString();
                    String fileNameWithoutExtension = relativePath.substring(0, relativePath.lastIndexOf(".sql"));
                    sqlFilePaths.add(fileNameWithoutExtension.replace("\\", "/"));
                }
                return FileVisitResult.CONTINUE;
            }
        });

        return sqlFilePaths;
    }
    public static void writeToFile(List<String> sqlFilePaths, String outputFilePath) throws IOException {
        try (BufferedWriter writer = Files.newBufferedWriter(Paths.get(outputFilePath))) {
            for (String path : sqlFilePaths) {
                writer.write("test:" + path);
                writer.newLine();
            }
        }
    }
}
