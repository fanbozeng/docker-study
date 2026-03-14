public class Main {
    public static void main(String[] args) {
        System.out.println("Starting Java application in Docker...");
        while (true) {
            try {
                System.out.println("zengfanbo! Time: " + new java.util.Date());
                Thread.sleep(5000);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    }
}
