import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

public class OwnerFileCounter {
    private Map<String, Integer> ownerCountMap = new HashMap<>();
    private List<String> developerList = new ArrayList<>(
            Arrays.asList("fanfada", "jikang", "liangxiaohai", "guochongtao", "zhangshuai3", "yuchen", "huangwei", "lvweijie", "ruanxiaodong", "chenyingrui",
                    "zhangwenlin", "xuhaixia", "zhangtao", "chaiziqi", "zhouwen", "chenxumei", "lijing", "zhongshikang", "jiamin", "liangjingwen",
                    "lidiankun", "sunhuiying", "zhangrongzhen", "wuxiaofeng"));
    public void traverseDirectory(String folderPath) throws IOException {
        Path path = Paths.get(folderPath);
        Files.walk(path)
                .filter(Files::isRegularFile)
                .filter(file -> file.toString().endsWith(".sql"))
                .forEach(file -> {
                    try {
                        processFile(file);
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                });
    }

    private void processFile(Path file) throws IOException {
        BufferedReader reader = Files.newBufferedReader(file);
        String line;
        Pattern ownerPattern = Pattern.compile("--?\\s*@owner\\s*[:]?\\s*(\\S+)");
        while ((line = reader.readLine()) != null) {
            Matcher matcher = ownerPattern.matcher(line);
            while (matcher.find()) {
                String owner = matcher.group(1).trim();
                ownerCountMap.put(owner, ownerCountMap.getOrDefault(owner, 0) + 1);
            }
        }
        reader.close();
    }

    public void printOwnerStatistics() {
        Integer count = 0;
        System.out.println("Owner Statistics:");
        for (Map.Entry<String, Integer> entry : ownerCountMap.entrySet()) {
            if (developerList.contains(entry.getKey())) {
                count += entry.getValue();
            }
            System.out.println("Owner: " + entry.getKey() + " -> " + entry.getValue() + " files");
        }

        System.out.println("Modified counts: " + count.toString());
    }

    public static void main(String[] args) {
        //Replace with the local absolute path of the use case repository
        String folderPath = "D:\\AWorkProjects\\TestCommitFile\\he3db_pg_public";
        OwnerFileCounter counter = new OwnerFileCounter();
        try {
            counter.traverseDirectory(folderPath);
            counter.printOwnerStatistics();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
