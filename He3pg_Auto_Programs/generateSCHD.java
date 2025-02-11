import java.io.*;
import java.nio.file.*;
import java.util.*;

public class generateSCHD {
    public static void main(String[] args) {
        //Enter the absolute path to the test case folder
        String rootDirectory = "D:/AWorkProjects/TestCommitFile/he3db_pg_public/He3pg_DML";
        //The path to the output file
        String outputFilePath = "output.schd";
        File rootDir = new File(rootDirectory);
        List<String> result = new ArrayList<>();
        listFilesInDirectory(rootDir, "", result);
        writeToFile(outputFilePath, result);
    }
    public static void listFilesInDirectory(File dir, String parentPath, List<String> result) {
        File[] files = dir.listFiles();
        if (files == null) return;
        for (File file : files) {
            if (file.isDirectory()) {
                listFilesInDirectory(file, parentPath + file.getName() + "/", result);
            } else if (file.isFile() && file.getName().endsWith(".sql")) {
                String formattedPath = "test:" + parentPath + file.getName().replace(".sql", "");
                result.add(formattedPath);
            }
        }
    }
    public static void writeToFile(String outputFilePath, List<String> result) {
        try (BufferedWriter writer = Files.newBufferedWriter(Paths.get(outputFilePath))) {
            for (String line : result) {
                writer.write(line);
                writer.newLine();
            }
            System.out.println("Output complete! Save the result in " + outputFilePath);
        } catch (IOException e) {
            System.err.println("An error occurred while writing to the file: " + e.getMessage());
        }
    }
}
