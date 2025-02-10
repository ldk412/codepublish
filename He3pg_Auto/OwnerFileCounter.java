import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.regex.*;
import java.util.stream.Collectors;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class OwnerFileCounter {
    private Map<String, Integer> ownerCountMap = new HashMap<>();
    private List<String> developerList = new ArrayList<>(
            Arrays.asList("fanfada", "jikang", "liangxiaohai", "guochongtao", "zhangshuai3", "yuchen", "huangwei", "lvweijie", "ruanxiaodong", "chenyingrui", "linruichao",
                    "zhangwenlin", "wuxiaofeng", "xuhaixia", "zhangtao", "chenxumei", "chaiziqi", "zhouwen", "lijing3", "jiamin", "zhongshikang",
                    "lidiankun", "sunhuiying", "zhangrongzhen", "liangjingwen"));

    {
        for (String developer : developerList) {
            ownerCountMap.put(developer, 0);
        }
    }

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
//        //descending sort
//        ownerCountMap = ownerCountMap.entrySet()
//                .stream()
//                .sorted((entry1, entry2) -> entry2.getValue().compareTo(entry1.getValue()))  // Öµ½µÐòÅÅÐò
//                .collect(Collectors.toMap(
//                        Map.Entry::getKey,
//                        Map.Entry::getValue,
//                        (e1, e2) -> e1,
//                        LinkedHashMap::new
//                ));
    }

    public void printOwnerStatistics() {
        List<Integer> res = new ArrayList<>();
        System.out.println("Owner Statistics:");
        for (Map.Entry<String, Integer> entry : ownerCountMap.entrySet()) {
            if (developerList.contains(entry.getKey())) {
                res.add(entry.getValue());
            }
            if(!entry.getKey().equals("zhouwen")){
                System.out.printf("Owner: %-20s -> %-5d files\n", entry.getKey(), entry.getValue());
            }
        }
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        String formattedDateTime = now.format(formatter);
        System.out.println("Modified counts: " + res.stream().mapToInt(Integer::intValue).sum() + ", statistical time: " + formattedDateTime);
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
