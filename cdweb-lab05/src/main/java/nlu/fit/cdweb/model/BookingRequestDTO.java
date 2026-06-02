package nlu.fit.cdweb.model;

import lombok.Getter;
import lombok.Setter;

import java.sql.Date;

@Getter
@Setter
public class BookingRequestDTO {

    private Long tourId;

    private String fullName;

    private String address;

    private String email;

    private String phone;

    private Date departureDate;

    private Integer adultCount;

    private Integer childCount;

    public BookingRequestDTO() {
    }
}