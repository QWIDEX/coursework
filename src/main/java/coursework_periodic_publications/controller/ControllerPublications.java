package coursework_periodic_publications.controller;

import coursework_periodic_publications.entity.*;
import coursework_periodic_publications.services.CustomerService;
import coursework_periodic_publications.services.UsersService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Controller

public class ControllerPublications {

    private final CustomerService customerService;

    public ControllerPublications(CustomerService customerService) {
        this.customerService = customerService;
    }

    @GetMapping("/publications")
    public String getPublicationPage(Model model,
                                     HttpServletRequest request
    ) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Customers customer = customerService.getCustomerById((long) user);

        if (customer == null) {
            return "redirect:/login";
        }

        List<Subscriptions> subscriptions = customer.getSubscriptions();

        List<Publishers> publishers = new ArrayList<>();

        for (Subscriptions subscription : subscriptions) {
            if (subscription.getDueTo().after(new Date())) {
                publishers.add(subscription.getPublisher());
            }
        }

        model.addAttribute("publishers", publishers);

        return "publications";
    }

    @GetMapping("/publications/{publisherId}")
    public String getPublisherPublicationPage(@PathVariable(name = "publisherId") Long publisherId, Model model, HttpServletRequest request) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Customers customer = customerService.getCustomerById((long) user);

        if (customer == null) {
            return "redirect:/login";
        }

        List<Subscriptions> subscriptions = customer.getSubscriptions();

        Publishers publisher = null;

        Date date = Date.from(LocalDate.now().atStartOfDay(ZoneId.systemDefault()).toInstant());

        for (Subscriptions subscription : subscriptions) {
            if (subscription.getPublisher().getId().equals(publisherId) && subscription.getDueTo().after(date)) {
                publisher = subscription.getPublisher();
                break;
            }
        }

        if (publisher == null) {
            return "redirect:/publications";
        }

        model.addAttribute("publisher", publisher);
        return "/publisherPublications";
    }

    @GetMapping("/publications/{publisherId}/{publicationId}")
    public String getPublicationPage(@PathVariable(name = "publisherId") Long publisherId,
                                     @PathVariable(name = "publicationId") Long publicationId,
                                     Model model,
                                     HttpServletRequest request) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Customers customer = customerService.getCustomerById((long) user);

        if (customer == null) {
            return "redirect:/login";
        }

        List<Subscriptions> subscriptions = customer.getSubscriptions();

        Publishers publisher = null;

        Date date = Date.from(LocalDate.now().atStartOfDay(ZoneId.systemDefault()).toInstant());

        for (Subscriptions subscription : subscriptions) {
            if (subscription.getPublisher().getId().equals(publisherId) && subscription.getDueTo().after(date)) {
                publisher = subscription.getPublisher();
                break;
            }
        }

        if (publisher == null) {
            return "redirect:/publications";
        }

        Publications publication = null;

        for (Publications publication2 : publisher.getPublications()) {
            if (publication2.getId().equals(publicationId)) {
                publication = publication2;
                break;
            }
        }

        if (publication == null) {
            return "redirect:/publications/" + publisherId;
        }

        model.addAttribute("publication", publication);
        model.addAttribute("publisher", publisher);

        return "/publication";
    }

}



