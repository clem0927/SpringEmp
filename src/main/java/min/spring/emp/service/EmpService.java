package min.spring.emp.service;

import min.spring.emp.dto.EmpDTO;

import java.util.List;

public interface EmpService {
    List<EmpDTO> empSelectAll();
    EmpDTO empSelect(int empno);
    void empInsert(EmpDTO empDTO);
    void empUpdate(EmpDTO empDTO);
    void empDelete(int empno);
}
