package min.spring.emp.dao;

import lombok.RequiredArgsConstructor;
import min.spring.emp.dto.EmpDTO;
import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
@Repository
@RequiredArgsConstructor
public class EmpDAOImp implements EmpDAO{

    @Autowired
    private final SqlSessionTemplate sqlSessionTemplate;

    @Override
    public List<EmpDTO> selectAll() {
        return sqlSessionTemplate.selectList("min.spring.emp.selectAll");
    }

    @Override
    public EmpDTO selectOne(int empno) {
        return sqlSessionTemplate.selectOne("min.spring.emp.select", empno);
    }

    @Override
    public void insert(EmpDTO empDTO) {
        sqlSessionTemplate.insert("min.spring.emp.insert", empDTO);
    }

    @Override
    public void update(EmpDTO empDTO) {
        sqlSessionTemplate.update("min.spring.emp.update", empDTO);
    }

    @Override
    public void delete(int empno) {
        sqlSessionTemplate.delete("min.spring.emp.delete", empno);
    }


}
