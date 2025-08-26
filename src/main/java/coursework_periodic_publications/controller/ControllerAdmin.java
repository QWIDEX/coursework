package coursework_periodic_publications.controller;

import coursework_periodic_publications.entity.*;
import coursework_periodic_publications.services.*;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.*;


@Controller

public class ControllerAdmin {
    private final PublishersService publishersService;
    private final UsersService usersService;
    private final PublicationsService publicationsService;
    private final CategoryService categoryService;
    private final RolesService rolesService;
    private final CustomerService customerService;
    private final SubscriptionService subscriptionService;

    public ControllerAdmin(PublishersService publishersService, UsersService usersService, PublicationsService publicationsService, CategoryService categoryService, RolesService rolesService, CustomerService customerService, SubscriptionService subscriptionService) {
        this.publishersService = publishersService;
        this.usersService = usersService;
        this.publicationsService = publicationsService;
        this.categoryService = categoryService;
        this.rolesService = rolesService;
        this.customerService = customerService;
        this.subscriptionService = subscriptionService;
    }

    @GetMapping("/admin")
    public String getAdminPage(Model model) {
        model.addAttribute("recentPubs", publicationsService.getRecentPublications());
        return "admin/index";
    }

    @GetMapping("/admin/users")
    public String getUsersPage(Model model) {
        model.addAttribute("users", usersService.getAllUsers());
        model.addAttribute("roles", rolesService.findAll());
        return "admin/users";
    }

    @PostMapping("/admin/users")
    public String updateUser(@RequestParam(name = "id") String userId,
                             @RequestParam(name = "username") String username,
                             @RequestParam(name = "email") String email,
                             @RequestParam(name = "password", required = false) String password,
                             @RequestParam(name = "roles", required = false) List<String> roles) {
        Users user = usersService.getUserById(Long.parseLong(userId));

        Set<Roles> rolesSet = new HashSet<>();
        if (roles != null && !roles.isEmpty()) {
            Set<Roles> prevRolesSet = user.getRolesset();

            for (Roles role : prevRolesSet) {
                role.getUsersset().remove(user);
                rolesService.updateRoles(role);
            }

            for (String role : roles) {
                rolesSet.add(rolesService.findByName(role));
            }
        }

        user.setRolesset(rolesSet);
        user.setUsername(username);
        user.setEmail(email);
        if (password != null && !password.isEmpty()) {
            PasswordEncoder encoder = new BCryptPasswordEncoder();

            user.setPassword(encoder.encode(user.getPassword()));
        }
    
        usersService.updateUser(user);

        return "redirect:/admin/users";
    }

    @GetMapping("/admin/customers")
    public String getCustomersPage(Model model) {
        model.addAttribute("customers", customerService.getAllCustomers());
        return "admin/customers";
    }

    @PostMapping("admin/customers/{customerId}")
    public String updateCustomer(@PathVariable long customerId, @RequestParam(name = "name") String name, @RequestParam(name = "address") String address) {
        Customers customer = customerService.getCustomerById(customerId);
        customer.setName(name);
        customer.setAddress(address);
        customerService.updateCustomer(customer);

        return "redirect:/admin/customers";
    }

    @GetMapping("/admin/customers/edit-subscriptions/{customerId}")
    public String getSubscriptionsPage(Model model, @PathVariable long customerId) {
        model.addAttribute("customer", customerService.getCustomerById(customerId));
        return "admin/customerEditSubs";
    }

    @PostMapping("/admin/customers/edit-subscriptions/{subscriptionId}")
    public String updateSubscription(@PathVariable long subscriptionId, @RequestParam(name = "dueTo") String dueTo) {
        Subscriptions subscription = subscriptionService.getSubscriptionById(subscriptionId);

        try {
            SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd");
            Date parsedDate = formatter.parse(dueTo);

            subscription.setDueTo(parsedDate);
            subscriptionService.saveSubscription(subscription);

            return "redirect:/admin/customers/edit-subscriptions/" + subscription.getCustomer().getId();
        } catch (ParseException e) {
            e.printStackTrace();
            return "redirect:/admin/customers/edit-subscriptions/" + subscription.getCustomer().getId();
        }
    }

    @GetMapping("/admin/publishers")
    public String getPublishersPage(Model model) {
        model.addAttribute("publishers", publishersService.listAll());
        return "admin/publishers";
    }

    @GetMapping("/admin/publishers/{publisherId}")
    public String getPublicationsPage(Model model, @PathVariable long publisherId) {
        model.addAttribute("publisher", publishersService.getPublisherById(publisherId));
        return "admin/publications";
    }

    @GetMapping("/admin/publisher/edit/{publisherId}")
    public String getEditPublishersPage(Model model, @PathVariable long publisherId) {
        Publishers publisher = publishersService.getPublisherById(publisherId);
        model.addAttribute("publisher", publisher);
        model.addAttribute("categories", categoryService.findAll());
        List<String> categories = new ArrayList<>();

        for (Categories category : publisher.getCategories()) {
            categories.add(category.getName());
        }

        model.addAttribute("publisherCategories", categories);


        return "admin/publisherEdit";
    }

    @PostMapping("/admin/publisher/edit/{publisherId}")
    public String editPublisher(@PathVariable long publisherId,
                                @RequestParam(name = "name") String name,
                                @RequestParam(name = "description") String description,
                                @RequestParam(name = "logoImg") String logoImg,
                                @RequestParam(name = "category") List<String> categories,
                                @RequestParam(name = "frequency") String frequency,
                                @RequestParam(name = "subscription_price") float subscription_price) {
        Publishers publisher = publishersService.getPublisherById(publisherId);
        publisher.setName(name);
        publisher.setDescription(description);
        publisher.setLogoImg(logoImg);
        publisher.setFrequency(frequency);
        publisher.setSubscription_price(subscription_price);

        List<Categories> categoriesList = new ArrayList<>();

        for (String category : categories) {
            categoriesList.add(categoryService.findByName(category));
        }

        publisher.setCategories(categoriesList);

        publishersService.update(publisher);

        return "redirect:/admin/publishers";
    }

    @GetMapping("/admin/publisher/new-publication/{publisherId}")
    public String getNewPublicationPage(Model model, @PathVariable long publisherId) {
        Publishers publisher = publishersService.getPublisherById(publisherId);

        model.addAttribute("publisher", publisher);
        return "admin/publicationNew";
    }

    @PostMapping("/admin/publisher/new-publication/{publisherId}")
    public String newPublication(@PathVariable long publisherId, @RequestParam(name = "title") String title, @RequestParam(name = "desc") String desc, @RequestParam(name = "text") String text, @RequestParam(name = "imageUrl") String imageUrl) {
        Publishers publisher = publishersService.getPublisherById(publisherId);

        Publications publication = new Publications();
        publication.setName(title);
        publication.setText(text);
        publication.setShortDesc(desc);
        publication.setPostImage(imageUrl);
        publication.setPublicationDate(new Date());
        publication.setPublisher(publisher);

        publicationsService.addPublication(publication);

        return "redirect:/admin/publications/" + publisherId + "/" + publication.getId();
    }

    @GetMapping("/admin/publications/{publisherId}/{publicationId}")
    public String getPublicationPage(@PathVariable(name = "publisherId") Long publisherId,
                                     @PathVariable(name = "publicationId") Long publicationId,
                                     Model model,
                                     HttpServletRequest request) {
        model.addAttribute("publication", publicationsService.getPublicationById(publicationId));
        model.addAttribute("publisher", publishersService.getPublisherById(publisherId));

        return "/admin/publication";
    }

    @GetMapping("/admin/publications/edit/{publicationId}")
    public String getPublicationEditPage(Model model, @PathVariable long publicationId) {
        Publications publication = publicationsService.getPublicationById(publicationId);
        model.addAttribute("publication", publication);
        model.addAttribute("publisher", publication.getPublisher());

        return "/admin/publicationEdit";
    }

    @PostMapping("/admin/publications/edit/{publicationId}")
    public String postPublicationEditPage(Model model, @PathVariable long publicationId,
                                          @RequestParam(name = "name") String name,
                                          @RequestParam(name = "desc") String desc,
                                          @RequestParam(name = "text") String text,
                                          @RequestParam(name = "postImage") String postImage) {
        Publications publication = publicationsService.getPublicationById(publicationId);

        publication.setName(name);
        publication.setPostImage(postImage);
        publication.setShortDesc(desc);
        publication.setText(text);
        publicationsService.updatePublication(publication);

        return "redirect:/admin/publications/" + publication.getPublisher().getId() + "/" + publication.getId();
    }

    @PostMapping("/admin/publications/delete/{publicationId}")
    public String deletePublication(@PathVariable(name = "publicationId") Long publicationId) {
        publicationsService.deletePublication(publicationId);

        return "redirect:/admin";
    }

}
