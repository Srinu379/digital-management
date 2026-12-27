package college.medical.project.controllers;

import college.medical.project.DAO.DemoDao;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class DemoController {
    private final DemoDao dao;
    public DemoController(DemoDao dao) { this.dao = dao; }
    @GetMapping("/") public String landing() { return "landing-page"; }
    @GetMapping("/health") @ResponseBody public String health() { dao.medicines(null); return "ok"; }
    @GetMapping("/e-homepage") public String dashboard(Model model) {
        int male = dao.students("male",null).size() + dao.faculty("male",null).size() + dao.staff("male",null).size();
        int female = dao.students("female",null).size() + dao.faculty("female",null).size() + dao.staff("female",null).size();
        model.addAttribute("totalCount",male+female);
        model.addAttribute("maleCount",male);
        model.addAttribute("femaleCount",female);
        return "homepage";
    }
    private String all(Model model, String gender, String view) {
        model.addAttribute("students",dao.students(gender,null));
        model.addAttribute("faculty",dao.faculty(gender,null));
        model.addAttribute("staff",dao.staff(gender,null));
        return view;
    }
    private String clean(String q) {
        return q == null || q.isBlank() ? null : q.substring(0,Math.min(q.length(),64)).strip();
    }
    @GetMapping("/view-issues-page") public String issues(){return "issue";}
    @GetMapping("/view-all-issues") public String allIssues(Model m){return all(m,null,"view-all-issues");}
    @GetMapping("/view-male-issues") public String male(Model m){return all(m,"male","male-issues");}
    @GetMapping("/view-female-issues") public String female(Model m){return all(m,"female","female-issues");}
    @GetMapping({"/view-student-issues","/search-student"})
    public String students(Model m,@RequestParam(name="id",required=false) String id){
        m.addAttribute("students",dao.students(null,clean(id)));return "student-issues";
    }
    @GetMapping({"/view-faculty-issues","/search-faculty"})
    public String faculty(Model m,@RequestParam(name="id",required=false) String id){
        m.addAttribute("faculty",dao.faculty(null,clean(id)));return "faculty-issues";
    }
    @GetMapping({"/view-non-teaching-staff-issues","/search-staff"})
    public String staff(Model m,@RequestParam(name="id",required=false) String id){
        m.addAttribute("staff",dao.staff(null,clean(id)));return "non-teaching-staff-issues";
    }
    @GetMapping({"/view-medical","/search-medicine"})
    public String medicines(Model m,@RequestParam(name="query",required=false) String q){
        m.addAttribute("medicines",dao.medicines(clean(q)));return "medical";
    }
}
