package coursework_periodic_publications.security;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import jakarta.servlet.http.HttpServletResponse;

@Component
@Order(Ordered.LOWEST_PRECEDENCE - 100)
public class SessionSynchronizationFilter extends OncePerRequestFilter {

    private final SecurityUtils securityUtils;

    public SessionSynchronizationFilter(SecurityUtils securityUtils) {
        this.securityUtils = securityUtils;
    }

    @Override
    protected void doFilterInternal(HttpServletRequest request,
                                    HttpServletResponse response,
                                    FilterChain filterChain)
            throws ServletException, java.io.IOException {

        // Skip for static resources
        String path = request.getRequestURI();
        if (!path.startsWith("/css/") && !path.startsWith("/js/") &&
                !path.startsWith("/img/") && !path.equals("/favicon.ico")) {

            //checks if a user is authenticated
            Authentication auth = SecurityContextHolder.getContext().getAuthentication();
            if (auth != null && auth.isAuthenticated() &&
                    !"anonymousUser".equals(auth.getPrincipal())) {
                //synchronizes the session data with the current authentication
                securityUtils.synchronizeSession(request);
            }
        }

        filterChain.doFilter(request, response);
    }
}
