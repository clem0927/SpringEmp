package min.spring.emp.dao;

import min.spring.emp.dto.EmpDTO;

import java.util.List;

public interface EmpDAO {
    public List<EmpDTO> selectAll();
    public EmpDTO selectOne(int empno);
    public void insert(EmpDTO empDTO);
    public void update(EmpDTO empDTO);
    public void delete(int empno);
}
