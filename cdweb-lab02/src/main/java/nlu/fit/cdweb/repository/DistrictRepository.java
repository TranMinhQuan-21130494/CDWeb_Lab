package nlu.fit.cdweb.repository;

import nlu.fit.cdweb.entity.District;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface DistrictRepository extends JpaRepository<District, Integer> {
    List<District> findByCityId(Integer cityId);
}
