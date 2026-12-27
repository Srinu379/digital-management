package college.medical.project.DAO;
import org.springframework.jdbc.datasource.DriverManagerDataSource;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class DemoDatabase {
    private static String required(String key) {
        String value=System.getenv(key);
        if(value==null || value.isBlank()) throw new IllegalStateException("Required setting missing: "+key);
        return value;
    }
    @Bean public JdbcTemplate jdbcTemplate() {
        String url=required("SPRING_DATASOURCE_URL");
        if(!url.matches("jdbc:mysql://[^/]+/digital_demo(?:[?].*)?")) throw new IllegalStateException("Demo database must be digital_demo");
        String user=required("SPRING_DATASOURCE_USERNAME");
        if(!user.equals("digital_demo_reader")) throw new IllegalStateException("Demo requires dedicated read-only user");
        DriverManagerDataSource dataSource=new DriverManagerDataSource(url,user,required("SPRING_DATASOURCE_PASSWORD"));
        dataSource.setDriverClassName("com.mysql.cj.jdbc.Driver");
        JdbcTemplate jdbc=new JdbcTemplate(dataSource);jdbc.setQueryTimeout(5);return jdbc;
    }
}
