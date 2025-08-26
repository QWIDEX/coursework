package coursework_periodic_publications.controller;

import coursework_periodic_publications.entity.*;
import coursework_periodic_publications.services.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Objects;

@Controller
public class ControllerPublisher {
    private final PublishersService publishersService;
    private final PublicationsService publicationsService;
    private final CategoryService categoryService;
    private final SubscriptionService subscriptionService;

    public ControllerPublisher(PublishersService publishersService, PublicationsService publicationsService, CategoryService categoryService, SubscriptionService subscriptionService) {
        this.publishersService = publishersService;
        this.publicationsService = publicationsService;
        this.categoryService = categoryService;
        this.subscriptionService = subscriptionService;
    }

    @GetMapping("/publisher")
    public String getPublisherPage(Model model, HttpServletRequest request) {
        HttpSession session = request.getSession();

        Object user = session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Publishers publisher = publishersService.getPublisherById((long) user);

        if (publisher == null) {
            return "redirect:/login";
        }

        model.addAttribute("publisher", publisher);

        return "/publisher/index";
    }

    @GetMapping("/publisher/edit")
    public String getPublisherEditPage(Model model, HttpServletRequest request) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        Publishers publisher = publishersService.getPublisherById((long) user);
        if (publisher == null) {
            return "redirect:/login";
        }
        model.addAttribute("publisher", publisher);
        model.addAttribute("categories", categoryService.findAll());

        List<String> categories = new ArrayList<>();

        for (Categories category : publisher.getCategories()) {
            categories.add(category.getName());
        }

        model.addAttribute("publisherCategories", categories);

        return "/publisher/publisherEdit";
    }

    @PostMapping("/publisher/edit/{publisherId}")
    public String publisherEdit(@PathVariable long publisherId, HttpServletRequest request,
                                @RequestParam(name = "name") String name,
                                @RequestParam(name = "description") String description,
                                @RequestParam(name = "logoImg") String logoImg,
                                @RequestParam(name = "category") List<String> categories,
                                @RequestParam(name = "frequency") String frequency,
                                @RequestParam(name = "subscription_price") float subscription_price) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        Publishers publisher = publishersService.getPublisherById((long) user);
        if (publisher == null) {
            return "redirect:/login";
        }

        if (publisherId != publisher.getId()) {
            return "redirect:/login";
        }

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

        return "redirect:/publisher";
    }

    @GetMapping("/publisher/publications")
    public String getPublicationsPage(Model model, HttpServletRequest request) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        Publishers publisher = publishersService.getPublisherById((long) user);
        if (publisher == null) {
            return "redirect:/login";
        }
        model.addAttribute("publisher", publisher);
        return "/publisher/publications";
    }

    @GetMapping("/publisher/new-publication")
    public String getNewPublicationPage(Model model, HttpServletRequest request) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        Publishers publisher = publishersService.getPublisherById((long) user);
        if (publisher == null) {
            return "redirect:/login";
        }

        return "/publisher/new-publication";
    }

    @PostMapping("/publisher/new-publication")
    public String savePublication(@RequestParam(name = "title") String title, @RequestParam(name = "desc") String desc, @RequestParam(name = "text") String text, @RequestParam(name = "imageUrl") String imageUrl, HttpServletRequest request) {
        HttpSession session = request.getSession();

        Object user = session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Publishers publisher = publishersService.getPublisherById((long) user);

        if (publisher == null) {
            return "redirect:/login";
        }

        Publications publication = new Publications();
        publication.setName(title);
        publication.setText(text);
        publication.setShortDesc(desc);
        publication.setPostImage(imageUrl);
        publication.setPublicationDate(new Date());
        publication.setPublisher(publisher);

        Publications savedPublication = publicationsService.addPublication(publication);

        return "redirect:/publisher/publications/" + savedPublication.getId();
    }

    @GetMapping("/publisher/publications/{publicationId}")
    public String getPublicationPage(Model model, @PathVariable long publicationId, HttpServletRequest request) {
        HttpSession session = request.getSession();

        Object user = session.getAttribute("user");

        if (user == null) {
            return "redirect:/login";
        }

        Publishers publisher = publishersService.getPublisherById((long) user);

        if (publisher == null) {
            return "redirect:/login";
        }

        Publications publication = publicationsService.getPublicationById(publicationId);

        if (!Objects.equals(publication.getPublisher().getId(), publisher.getId())) {
            return "redirect:/publisher/publications";
        }

        model.addAttribute("publication", publication);
        model.addAttribute("publisher", publisher);
        return "/publisher/publication";
    }

    @GetMapping("/publisher/publications/edit/{publicationId}")
    public String getPublicationEditPage(Model model, @PathVariable long publicationId, HttpServletRequest request) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        Publishers publisher = publishersService.getPublisherById((long) user);
        if (publisher == null) {
            return "redirect:/login";
        }
        Publications publication = null;
        for (Publications publication2 : publisher.getPublications()) {
            if (publication2.getId().equals(publicationId)) {
                publication = publication2;
            }
        }
        model.addAttribute("publication", publication);
        model.addAttribute("publisher", publisher);
        return "/publisher/publicationEdit";
    }

    @PostMapping("/publisher/publications/edit/{publicationId}")
    public String editPublication(@PathVariable long publicationId, HttpServletRequest request,
                                  @RequestParam(name = "name") String name,
                                  @RequestParam(name = "desc") String desc,
                                  @RequestParam(name = "text") String text,
                                  @RequestParam(name = "postImage") String postImage) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        Publishers publisher = publishersService.getPublisherById((long) user);
        if (publisher == null) {
            return "redirect:/login";
        }
        Publications publication = publicationsService.getPublicationById(publicationId);
        if (!Objects.equals(publication.getPublisher().getId(), publisher.getId())) {
            return "redirect:/publisher/publications";
        }

        publication.setName(name);
        publication.setPostImage(postImage);
        publication.setShortDesc(desc);
        publication.setText(text);

        publicationsService.updatePublication(publication);

        return "redirect:/publisher/publications/" + publication.getId();
    }

    @PostMapping("/publisher/publications/delete/{publicationId}")
    public String deletePublication(@PathVariable long publicationId, HttpServletRequest request) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        Publishers publisher = publishersService.getPublisherById((long) user);
        if (publisher == null) {
            return "redirect:/login";
        }
        Publications publication = publicationsService.getPublicationById(publicationId);
        if (!Objects.equals(publication.getPublisher().getId(), publisher.getId())) {
            return "redirect:/publisher/publications";
        }

        publicationsService.deletePublication(publicationId);

        return "redirect:/publisher/publications";
    }

    @GetMapping("/publisher/subscribers")
    public String getSubscribersPage(HttpServletRequest request, Model model) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        Publishers publisher = publishersService.getPublisherById((long) user);
        if (publisher == null) {
            return "redirect:/login";
        }

        model.addAttribute("subscriptions", publisher.getSubscriptions());

        return "publisher/subscribers";
    }

    @PostMapping("/publisher/subscribers/edit/{subscriptionId}")
    public String editSubscriber(HttpServletRequest request, @PathVariable long subscriptionId, @RequestParam(name = "dueTo") String dueTo) {
        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        Publishers publisher = publishersService.getPublisherById((long) user);
        if (publisher == null) {
            return "redirect:/login";
        }

        Subscriptions subscription = subscriptionService.getSubscriptionById(subscriptionId);
        if (!Objects.equals(subscription.getPublisher().getId(), publisher.getId())) {
            return "redirect:/publisher/subscribers";
        }

        try {
            SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd");
            Date parsedDate = formatter.parse(dueTo);

            subscription.setDueTo(parsedDate);
            subscriptionService.saveSubscription(subscription);

            return "redirect:/publisher/subscribers";
        } catch (ParseException e) {
            e.printStackTrace();
            return "redirect:/publisher/subscribers";
        }

    }

}
