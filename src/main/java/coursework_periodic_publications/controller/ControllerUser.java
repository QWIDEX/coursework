package coursework_periodic_publications.controller;

import coursework_periodic_publications.entity.Customers;
import coursework_periodic_publications.entity.Publishers;
import coursework_periodic_publications.entity.Roles;
import coursework_periodic_publications.entity.Users;
import coursework_periodic_publications.services.CustomerService;
import coursework_periodic_publications.services.PublishersService;
import coursework_periodic_publications.services.RolesService;
import coursework_periodic_publications.services.UsersService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.HashSet;
import java.util.Set;

@Controller
public class ControllerUser {

    private final UsersService userService;
    private final CustomerService customerService;
    private final PublishersService publishersService;
    private final RolesService rolesService;

    public ControllerUser(UsersService userService, CustomerService customerService, PublishersService publishersService, RolesService rolesService) {
        this.userService = userService;
        this.customerService = customerService;
        this.publishersService = publishersService;
        this.rolesService = rolesService;
    }

    @GetMapping("/registration")
    public String getPageRegistration(Model model) {

        model.addAttribute("customers", new Customers());
        model.addAttribute("users", new Users());

        return "registration";
    }

    @GetMapping("/login")
    public String getPageLogin(Model model) {
        return "login";
    }

    @GetMapping("/registration/publisher")
    public String getPagePublisher(Model model) {

        model.addAttribute("publishers", new Publishers());
        model.addAttribute("users", new Users());

        return "registrationPublisher";
    }

    @PostMapping("/registration/publisher")
    public String registrationPublisher(@Valid Publishers publishers, BindingResult bindingResult1, @Valid Users user, BindingResult bindingResult2, Model model) {
        if (bindingResult1.hasErrors()) {
            return "registration";
        }

        if (bindingResult2.hasErrors()) {
            return "registration";
        }

        if (userService.getClientByLogin(user.getUsername())) {
            return "redirect:/registration";
        }

        PasswordEncoder encoder = new BCryptPasswordEncoder();

        user.setPassword(encoder.encode(user.getPassword()));

        Roles role = rolesService.findByName("ROLE_PUBLISHER");
        Roles roleCustomer = rolesService.findByName("ROLE_CUSTOMER");

        Set<Roles> rolesSet = new HashSet<>();
        rolesSet.add(role);
        rolesSet.add(roleCustomer);

        user.setRolesset(rolesSet);

        Set<Users> usersSet = role.getUsersset();
        if (usersSet == null) {
            usersSet = new HashSet<>();
            role.setUsersset(usersSet);
        }
        usersSet.add(user);

        rolesService.updateRoles(role);
        Users users = userService.saveNewUser(user);

        publishers.setUsers(users);
        publishersService.save(publishers);

        return "redirect:/";
    }

    @PostMapping("/registration")
    public String registrationNewUser(@Valid Customers customer,
                                      BindingResult bindingResult1,
                                      @Valid Users user,
                                      BindingResult bindingResult2
    ) {

        if (bindingResult1.hasErrors()) {
            return "registration";
        }

        if (bindingResult2.hasErrors()) {
            return "registration";
        }

        // Перевірка чи існує login
        if (userService.getClientByLogin(user.getUsername())) {
            return "redirect:/registration";
        }

        PasswordEncoder encoder = new BCryptPasswordEncoder();

        user.setPassword(encoder.encode(user.getPassword()));

        Roles role = rolesService.findByName("ROLE_CUSTOMER");

        Set<Roles> rolesSet = new HashSet<>();
        rolesSet.add(role);
        user.setRolesset(rolesSet);

        Set<Users> usersSet = role.getUsersset();
        if (usersSet == null) {
            usersSet = new HashSet<>();
            role.setUsersset(usersSet);
        }
        usersSet.add(user);

        rolesService.updateRoles(role);
        Users users = userService.saveNewUser(user);

        customer.setUsers(users);

        customerService.saveNewCustomer(customer);

        return "redirect:/login";
    }


    @PostMapping("/login")
    public String getAuth(
            @RequestParam(name = "username") String username,
            @RequestParam(name = "password") String password,
            HttpServletRequest request
    ) {
        HttpSession session = request.getSession();

        if (userService.getClientByLoginAndPassword(username, password)) {

            session.setAttribute("user", userService.getClientByUsername(username).getId());

            return "redirect:/";
        } else {
            return "redirect:/registration";
        }

    }
}