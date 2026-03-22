package min.spring.emp.controller;

import lombok.RequiredArgsConstructor;
import min.spring.emp.dto.EmpDTO;
import min.spring.emp.service.EmpServiceImp;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;


@Controller
@RequiredArgsConstructor
public class EmpController {
    private static final Logger logger= LoggerFactory.getLogger(EmpController.class);

    @Autowired
    private final EmpServiceImp empServiceImpl;

    @GetMapping("/EmpSelect")
    public String list(Model model){
        model.addAttribute("list",empServiceImpl.empSelectAll());
        logger.info("list",model);
        return "/emps/emp_select_view";
    }
    @GetMapping("/EmpSelectDetail")
    public String detail(Model model,EmpDTO empDTO){
        model.addAttribute("empDTO",empServiceImpl.empSelect(empDTO.getEmpno()));
        return "/emps/emp_select_detail_view";
    }
    @GetMapping("/EmpInsert")
    public String insert(){
        return "/emps/emp_insert";
    }
    @PostMapping("/EmpInsert")
    public String insert(Model model,EmpDTO empDTO){
            model.addAttribute("list",empServiceImpl.empSelectAll());
            empServiceImpl.empInsert(empDTO);
        return "/emps/emp_insert_view";
    }
    @GetMapping("/EmpUpdate")
    public String update(Model model,EmpDTO empDTO){
        model.addAttribute("empDTO",empServiceImpl.empSelect(empDTO.getEmpno()));
        return "/emps/emp_update";
    }
    @PostMapping("/EmpUpdate")
    public String update(EmpDTO empDTO){
        empServiceImpl.empUpdate(empDTO);
        return "/emps/emp_update_view";
    }
    @GetMapping("/EmpDelete")
    public String delete(){
        return "/emps/emp_delete";
    }
    @PostMapping("/EmpDelete")
    public String delete(EmpDTO empDTO){
        empServiceImpl.empDelete(empDTO.getEmpno());
        return "/emps/emp_delete_view";
    }
}
