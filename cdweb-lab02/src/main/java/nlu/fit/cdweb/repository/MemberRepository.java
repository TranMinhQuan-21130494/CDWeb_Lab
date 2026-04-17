package nlu.fit.cdweb.repository;

import nlu.fit.cdweb.entity.Member;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface MemberRepository extends JpaRepository<Member, Integer> {
    boolean existsByEmail(String email);
    List<Member> findByGender(String gender);
}
