package coursework_periodic_publications.controller;

import coursework_periodic_publications.entity.Customers;
import coursework_periodic_publications.entity.Publishers;
import coursework_periodic_publications.entity.Subscriptions;
import coursework_periodic_publications.services.CustomerService;
import coursework_periodic_publications.services.PublishersService;
import coursework_periodic_publications.services.SubscriptionService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

@Controller

public class ControllerSubscriptions {

    private PublishersService publishersService;
    private CustomerService customerService;
    private SubscriptionService subscriptionService;

    public ControllerSubscriptions(PublishersService publishersService, CustomerService customerService, SubscriptionService subscriptionService) {
        this.publishersService = publishersService;
        this.customerService = customerService;
        this.subscriptionService = subscriptionService;
    }

    @GetMapping("/subscriptions")
    public String getSubscriptions(
            Model model,
            HttpServletRequest request
    ) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Customers customer = customerService.getCustomerById((Long) user);

        model.addAttribute("subscriptions", customer.getSubscriptions());

        return "subscriptions";
    }

    @PostMapping("/subscriptions")
    public String getHomePage(
            @RequestParam(name = "ids") List<Integer> publisherIds,
            HttpServletRequest request
    ) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        List<Publishers> publishers = publishersService.getPublishersByIds(publisherIds);
        Customers customer = customerService.getCustomerById((Long) user);
        for (Publishers publisher : publishers) {
            Subscriptions subscription = new Subscriptions();

            subscription.setCustomer(customer);
            subscription.setPublisher(publisher);

            LocalDate localDate = LocalDate.of(1970, 1, 1);
            Date date = Date.from(localDate.atStartOfDay(ZoneId.systemDefault()).toInstant());
            subscription.setDueTo(date);

            subscriptionService.saveSubscription(subscription);
        }

        return "redirect:/subscriptions";
    }

}
