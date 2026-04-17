package nlu.fit.cdweb.api;

import nlu.fit.cdweb.repository.MemberRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/api/validate")
public class RegisterValidationAPI {
    @Autowired
    private MemberRepository memberRepository;

    @PostMapping
    public Map<String, Object> checkEmailExist(@RequestParam("email") String email) {
        Map<String, Object> response = Map.of("exists", memberRepository.existsByEmail(email));
        return response;
    }
}
