package nlu.fit.cdweb.dto;

import lombok.Data;
import nlu.fit.cdweb.entity.City;
import nlu.fit.cdweb.entity.District;
import nlu.fit.cdweb.entity.Member;
import nlu.fit.cdweb.entity.Ward;

@Data
public class RegisterForm {
    private String email;
    private String password;
    private String fullName;
    private String birthday;
    private String gender;
    private String education;
    private String address;
    private Integer cityId;
    private Integer districtId;
    private Integer wardId;
    private String phone;

    public Member toMember() {
        Member member = new Member();
        member.setEmail(this.email);
        member.setPassword(this.password);
        member.setFullName(this.fullName);
        member.setBirthday(this.birthday);
        member.setGender(this.gender.equals("female") ? "female" : "male");
        member.setEducation(this.education);
        member.setAddress(this.address);
        member.setCity(this.cityId != 0 ? new City(this.cityId) : null);
        member.setDistrict(this.districtId != 0 ? new District(this.districtId) : null);
        member.setWard(this.wardId != 0 ? new Ward(this.wardId): null);
        member.setPhone(this.phone);
        return member;
    }
}
