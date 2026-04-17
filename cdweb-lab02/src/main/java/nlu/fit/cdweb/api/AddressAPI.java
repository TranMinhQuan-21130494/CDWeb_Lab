package nlu.fit.cdweb.api;

import nlu.fit.cdweb.entity.City;
import nlu.fit.cdweb.entity.District;
import nlu.fit.cdweb.entity.Ward;
import nlu.fit.cdweb.repository.CityRepository;
import nlu.fit.cdweb.repository.DistrictRepository;
import nlu.fit.cdweb.repository.WardRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api")
public class AddressAPI {

    @Autowired
    private CityRepository cityRepository;
    @Autowired
    private DistrictRepository districtRepository;
    @Autowired
    private WardRepository wardRepository;

    @GetMapping("/hello")
    public String hello() {
        return "hello";
    }

    @GetMapping("/cities")
    public List<City> findAll() {
        return cityRepository.findAll();
    }

    @GetMapping("/cities/{cityId}/districts")
    public List<District> getDistrictsByCityId(@PathVariable Integer cityId) {
        return districtRepository.findByCityId(cityId);
    }

    @GetMapping("/districts/{districtId}/wards")
    public List<Ward> getWardsByDistrictId(@PathVariable Integer districtId) {
        return wardRepository.findByDistrictId(districtId);
    }
}
