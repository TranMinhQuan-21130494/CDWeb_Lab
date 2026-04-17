package nlu.fit.cdweb.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class Ward {
    @Id
    private Integer id;
    private Integer districtId;
    private String name;

    public Ward(Integer id) {
        this.id = id;
    }
}
