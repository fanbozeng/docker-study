public class Main {
    public static void main(String[] args) {
        String dbHost = System.getenv("DB_HOST");
        String dbPort = System.getenv("DB_PORT");
        String dbUser = System.getenv("DB_USER");
        String dbPass = System.getenv("DB_PASS");

        System.out.println("Java Application Starting...");
        System.out.println("Connecting to Database at: " + dbHost + ":" + dbPort);
        System.out.println("Database User: " + dbUser);
        
        // Simulating a database connection check
        System.out.println("Status: Successfully reached " + dbHost + " (simulated)");
        
        while (true) {
            try {
                Thread.sleep(10000);
                System.out.println("App is running...");
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    }
}
