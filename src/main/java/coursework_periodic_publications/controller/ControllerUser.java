package coursework_periodic_publications.controller;

import coursework_periodic_publications.entity.Customers;
import coursework_periodic_publications.entity.Users;
import coursework_periodic_publications.services.CustomerService;
import coursework_periodic_publications.services.UsersService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class ControllerUser {

    private final UsersService userService;
    private final CustomerService customerService;

    public ControllerUser(UsersService userService, CustomerService customerService) {
        this.userService = userService;
        this.customerService = customerService;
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

        Users clients = userService.saveNewUser(user);
        customer.setUsers(clients);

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