package nlu.fit.cdweb.dto;

import lombok.Data;
import nlu.fit.cdweb.entity.Member;

@Data
public class MemberBasicResponse {
    private Integer id;
    private String fullName;
    private String birthday;
    private String gender;
    private String email;

    public MemberBasicResponse(Member member) {
        this.id = member.getId();
        this.fullName = member.getFullName();
        this.gender = member.getGender();
        this.birthday = member.getBirthday();
        this.email = member.getEmail();
    }

    public String getGender() {
        return gender.equals("male") ? "Nam" : "Nữ";
    }
}
