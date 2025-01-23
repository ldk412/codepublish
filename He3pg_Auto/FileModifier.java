import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.regex.*;

public class FileModifier {
    public static void main(String[] args) {
        //Replace with an absolute path that requires adding owner information
        String folderPath = "D:\\AWorkProjects\\TestCommitFile\\he3db_pg_public\\He3pg_DML\\explain_plan_checked";
        Pattern pattern = Pattern.compile("--\\s*@testpoint.*");
        File folder = new File(folderPath);
        File[] files = folder.listFiles();

        if (files != null) {
            for (File file : files) {
                
                if (file.isFile()) {
                    try {
                        
                        BufferedReader reader = new BufferedReader(
                                new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8));
                        StringBuilder content = new StringBuilder();
                        String line;
                        while ((line = reader.readLine()) != null) {
                            content.append(line).append(System.lineSeparator());
                        }
                        reader.close();
                        String updatedContent = addOwnerAfterTestpoint(content.toString(), pattern);
                        if (!content.toString().equals(updatedContent)) {
                            BufferedWriter writer = new BufferedWriter(
                                    new OutputStreamWriter(new FileOutputStream(file), StandardCharsets.UTF_8));
                            writer.write(updatedContent);
                            writer.close();
                        }
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                }
            }
        }
    }
    private static String addOwnerAfterTestpoint(String content, Pattern pattern) {
        StringBuffer updatedContent = new StringBuffer();
        String[] lines = content.split(System.lineSeparator());
        for (String line : lines) {
            updatedContent.append(line).append(System.lineSeparator());
            
            if (pattern.matcher(line).matches()) {
                //Replace with personal information
                updatedContent.append("-- @owner: fanfada").append(System.lineSeparator());
            }
        }
        return updatedContent.toString();
    }
}
