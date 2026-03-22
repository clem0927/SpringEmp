package min.spring.emp.service;

import min.spring.emp.dao.EmpDAO;
import min.spring.emp.dto.EmpDTO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class EmpServiceImp implements EmpService{
    private final EmpDAO empDAO;
    @Autowired
    public EmpServiceImp(EmpDAO empDAO){
        this.empDAO = empDAO;
    }

    @Override
    public List<EmpDTO> empSelectAll() {
        return empDAO.selectAll();
    }

    @Override
    public EmpDTO empSelect(int empno) {
        return empDAO.selectOne(empno);
    }

    @Override
    public void empInsert(EmpDTO empDTO) {
        try{
            empDAO.insert(empDTO);
        }catch(DataIntegrityViolationException e){
            e.printStackTrace();
        }
    }

    @Override
    public void empUpdate(EmpDTO empDTO) {
        try{
            empDAO.update(empDTO);
        }catch(DataIntegrityViolationException e){
            e.printStackTrace();
        }
    }

    @Override
    public void empDelete(int empno) {
        try{
            empDAO.delete(empno);
        }catch(DataIntegrityViolationException e){
            e.printStackTrace();
        }
    }
}
