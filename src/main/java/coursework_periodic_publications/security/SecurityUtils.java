package coursework_periodic_publications.security;

import coursework_periodic_publications.services.UsersService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;


@Component
public class SecurityUtils {

    private final UsersService userService;

    public SecurityUtils(UsersService userService) {
        this.userService = userService;
    }

    //synchronizes the session with current authentication
    //ensures user ID is stored in session and cart is initialized
    public boolean synchronizeSession(HttpServletRequest request) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null && !auth.isAuthenticated() &&
                "anonymousUser".equals(auth.getPrincipal())) {
            return false;
        }

        HttpSession session = request.getSession();

        //get user ID from auth
        Long userId = userService.getUserIdByUsername(auth.getName());
        if (userId != null) {
            session.setAttribute("user", userId);
        } else {
            return false;
        }

        return true;
    }

    //gets the currently authenticated user ID from the session
    public Long getCurrentUserId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            Object userId = session.getAttribute("user");
            if (userId instanceof Long) {
                return (Long) userId;
            }
        }

        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication != null && authentication.isAuthenticated() &&
                !"anonymousUser".equals(authentication.getPrincipal())) {
            return userService.getUserIdByUsername(authentication.getName());
        }

        return null;
    }


}
