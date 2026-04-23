package nlu.fit.cdweb.controller;

import nlu.fit.cdweb.model.Person;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.List;

@Controller
public class MainController {
    private static List<Person> persons;
    static {
        persons = new ArrayList<>();
        persons.add(new Person("Bill", "Gates"));
        persons.add(new Person("Steve", "Jobs"));
    }

    @GetMapping(value = {"/", "/index"})
    public String index(Model model) {
        String message = "Hello Spring Boot + JSP";
        model.addAttribute("message", message);
        return "index";
    }

    @GetMapping("/personList")
    public String personList(Model model) {
        model.addAttribute("persons", persons);
        return "personList";
    }

}
