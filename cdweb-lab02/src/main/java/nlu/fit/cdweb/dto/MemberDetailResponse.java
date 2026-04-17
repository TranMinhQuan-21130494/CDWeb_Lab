package nlu.fit.cdweb.dto;

import lombok.Data;
import nlu.fit.cdweb.entity.Member;

@Data
public class MemberDetailResponse {
    private Integer id;
    private String fullName;
    private String gender;
    private String education;
    private String address;
    private String phone;
    private String email;

    public MemberDetailResponse(Member member) {
        this.id = member.getId();
        this.fullName = member.getFullName();
        this.gender = member.getGender();
        this.education = member.getEducation();
        this.address = buildFullAddress(member.getAddress(), member.getCity() != null ? member.getCity().getName() : null, member.getDistrict() != null ? member.getDistrict().getName() : null, member.getWard() != null ? member.getWard().getName() : null);
        this.phone = member.getPhone();
        this.email = member.getEmail();
    }

    public String buildFullAddress(String address, String city, String district, String ward) {
        StringBuilder fullAddress = new StringBuilder();
        if (address != null && !address.isEmpty()) {
            fullAddress.append(address);
        }
        if (ward != null && !ward.isEmpty()) {
            if (!fullAddress.isEmpty()) fullAddress.append(", ");
            fullAddress.append(ward);
        }
        if (district != null && !district.isEmpty()) {
            if (!fullAddress.isEmpty()) fullAddress.append(", ");
            fullAddress.append(district);
        }
        if (city != null && !city.isEmpty()) {
            if (!fullAddress.isEmpty()) fullAddress.append(", ");
            fullAddress.append(city);
        }
        return fullAddress.toString();
    }

    public String getGender() {
        return gender.equals("male") ? "Nam" : "Nữ";
    }

    public String getEducation() {
        switch (education) {
            case "NO":
                return "Không";
            case "THPT":
                return "Trung học phổ thông";
            case "CD":
                return "Cao đẳng";
            case "DH":
                return "Đại học";
            case "THS":
                return "Thạc sĩ";
            case "TS":
                return "Tiến sĩ";
            default:
                return education;
        }
    }
}
