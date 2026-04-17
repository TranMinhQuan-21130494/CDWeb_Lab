package nlu.fit.cdweb.controller;

import nlu.fit.cdweb.dto.MemberDetailResponse;
import nlu.fit.cdweb.dto.RegisterForm;
import nlu.fit.cdweb.entity.Member;
import nlu.fit.cdweb.repository.MemberRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.Optional;

@Controller
public class MainController {
    @Autowired
    private MemberRepository memberRepository;

    @GetMapping("/register")
    public String register() {
        return "register";
    }

    @PostMapping("/register")
    public String handleRegister(RegisterForm registerForm, Model model) {
        if (registerForm.getGender() == null) {
            registerForm.setGender("male");
        }
        memberRepository.save(registerForm.toMember());
        model.addAttribute("fullName", registerForm.getFullName());
        model.addAttribute("email", registerForm.getEmail());
        model.addAttribute("password", registerForm.getPassword());
        return "success";
    }

    @GetMapping("/list")
    public String list() {
        return "list";
    }

    @GetMapping("/detail/{id}")
    public String detail(@PathVariable String id, Model model) {
        Optional<Member> member = memberRepository.findById(Integer.valueOf(id));
        if (member.isPresent()) {
            MemberDetailResponse memberDetailResponse = new MemberDetailResponse(member.get());
            model.addAttribute("member", memberDetailResponse);
        }
        return "detail";
    }
}
