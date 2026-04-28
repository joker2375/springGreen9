import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

public class DbUpdate {
    public static void main(String[] args) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/springGreen9?useSSL=false&allowPublicKeyRetrieval=true", "root", "1234");
            Statement stmt = conn.createStatement();
            
            try { stmt.execute("ALTER TABLE ai_profiles ADD COLUMN affinity INT DEFAULT 0"); System.out.println("affinity added"); } catch(Exception e) { System.out.println(e.getMessage()); }
            try { stmt.execute("ALTER TABLE ai_profiles ADD COLUMN isPublic CHAR(1) DEFAULT 'N'"); System.out.println("isPublic added"); } catch(Exception e) { System.out.println(e.getMessage()); }
            try { stmt.execute("CREATE TABLE bad_words (idx INT NOT NULL AUTO_INCREMENT PRIMARY KEY, word VARCHAR(50) NOT NULL)"); System.out.println("bad_words created"); } catch(Exception e) { System.out.println(e.getMessage()); }
            try { stmt.execute("INSERT INTO bad_words (word) VALUES ('바보'), ('멍청이')"); } catch(Exception e) {}
            
            stmt.close();
            conn.close();
            System.out.println("Done!");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
