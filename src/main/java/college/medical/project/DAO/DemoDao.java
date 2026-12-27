package college.medical.project.DAO;

import java.util.List;
import java.util.Map;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class DemoDao {
    private final JdbcTemplate jdbc;
    public DemoDao(JdbcTemplate jdbc) { this.jdbc = jdbc; }
    private static final String STUDENTS = "SELECT s.rollNo AS rollNo,s.studentName AS studentName,s.department,s.gender,i.description,i.medicines AS medicine,i.createdAt AS createdAt FROM Issues i JOIN Students s ON i.rollNo=s.rollNo";
    private static final String FACULTY = "SELECT f.id,f.facultyName AS facultyName,f.department,f.gender,i.description,i.medicines AS medicine,i.createdAt AS createdAt FROM FacultyIssues i JOIN faculty f ON i.faculty_id=f.id";
    private static final String STAFF = "SELECT f.id,f.facultyName AS facultyName,f.department,f.gender,i.description,i.medicines AS medicine,i.createdAt AS createdAt FROM NonTeachingStaffIssues i JOIN NonTeachingStaff f ON i.faculty_id=f.id";
    private static final String MEDICINES = "SELECT id,MedicineName AS medicineName,quantity,description,expiryDate AS expiryDate,createdAt AS createdAt FROM Medicines";
    private static final String ORDER = " ORDER BY createdAt DESC LIMIT 100";

    public List<Map<String,Object>> students(String gender, String id) {
        if (id != null) return jdbc.queryForList(STUDENTS + " WHERE s.rollNo=?" + ORDER, id);
        if (gender != null) return jdbc.queryForList(STUDENTS + " WHERE s.gender=?" + ORDER, gender);
        return jdbc.queryForList(STUDENTS + ORDER);
    }
    public List<Map<String,Object>> faculty(String gender, String id) {
        if (id != null) return jdbc.queryForList(FACULTY + " WHERE f.id=?" + ORDER,id);
        if (gender != null) return jdbc.queryForList(FACULTY + " WHERE f.gender=?" + ORDER,gender);
        return jdbc.queryForList(FACULTY + ORDER);
    }
    public List<Map<String,Object>> staff(String gender, String id) {
        if (id != null) return jdbc.queryForList(STAFF + " WHERE f.id=?" + ORDER,id);
        if (gender != null) return jdbc.queryForList(STAFF + " WHERE f.gender=?" + ORDER,gender);
        return jdbc.queryForList(STAFF + ORDER);
    }
    public List<Map<String,Object>> medicines(String query) {
        if (query != null) return jdbc.queryForList(MEDICINES + " WHERE LOCATE(?,MedicineName)>0 ORDER BY id LIMIT 100",query);
        return jdbc.queryForList(MEDICINES + " ORDER BY id LIMIT 100");
    }
}
