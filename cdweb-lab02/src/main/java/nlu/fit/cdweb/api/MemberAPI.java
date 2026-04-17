package nlu.fit.cdweb.api;

import nlu.fit.cdweb.dto.MemberBasicResponse;
import nlu.fit.cdweb.dto.MemberDetailResponse;
import nlu.fit.cdweb.repository.MemberRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/members")
public class MemberAPI {
    @Autowired
    private MemberRepository memberRepository;

    @GetMapping
    public List<MemberBasicResponse> listAll(@RequestParam(required = false) String gender) {
        if(gender == null) {
            return memberRepository.findAll().stream().map(member -> new MemberBasicResponse(member)).toList();
        }
        return memberRepository.findByGender(gender).stream().map(member -> new MemberBasicResponse(member)).toList();
    }

    @GetMapping("/{id}")
    public MemberDetailResponse getById(@PathVariable String id) {
        return memberRepository.findById(Integer.valueOf(id)).map(member -> new MemberDetailResponse(member)).orElse(null);
    }
}
