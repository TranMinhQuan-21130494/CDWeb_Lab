package nlu.fit.cdweb.controller;

import nlu.fit.cdweb.model.Booking;
import nlu.fit.cdweb.model.BookingRequestDTO;
import nlu.fit.cdweb.model.Customer;
import nlu.fit.cdweb.model.Tour;
import nlu.fit.cdweb.services.TourService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.Arrays;
import java.util.List;

@Controller
public class MVCController {
    private TourService tourService = new TourService();

    @RequestMapping("/")
    public String index() {
        return "redirect:/listTours";
    }

    @GetMapping("/listTours")
    public String listTours(Model model) {
        model.addAttribute("tours", tourService.getAllTours());
        return "listTours";
    }

    @GetMapping("/tourDetails/{id}")
    public String tourDetails(@PathVariable("id") Long tourId, Model model) {
        model.addAttribute("tour", tourService.getTour(tourId));
        return "tourDetails";
    }

    @GetMapping("/bookTour/{id}")
    public String bookTour(@PathVariable("id") Long tourId, Model model) {
        model.addAttribute("tour", tourService.getTour(tourId));
        return "bookTour";
    }

    @PostMapping("/confirm")
    public String confirmBooking(@ModelAttribute BookingRequestDTO bookingRequest, Model model) {
        Tour tour = tourService.getTour(bookingRequest.getTourId());
        model.addAttribute("bookingRequest", bookingRequest);
        model.addAttribute("tour", tour);
        return "confirm";
    }

    @PostMapping("/confirmSuccess")
    public String confirmBookingSuccess(@ModelAttribute BookingRequestDTO bookingRequest, Model model) {
        Tour tour = tourService.getTour(bookingRequest.getTourId());
        Customer customer = new Customer();
        customer.setName(bookingRequest.getFullName());
        customer.setAddress(bookingRequest.getAddress());
        customer.setEmail(bookingRequest.getEmail());
        customer.setPhone(bookingRequest.getPhone());
        tourService.saveCustomer(customer);
        Booking booking = new Booking(customer, bookingRequest.getDepartureDate(), bookingRequest.getAdultCount(), bookingRequest.getChildCount(), tour);
        tourService.saveBooking(booking);
        model.addAttribute("booking", booking);
        return "confirmSuccess";
    }
}
