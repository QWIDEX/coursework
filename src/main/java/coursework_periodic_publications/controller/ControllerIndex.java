package coursework_periodic_publications.controller;

import coursework_periodic_publications.entity.Publishers;
import coursework_periodic_publications.repository.PublishersRepository;
import coursework_periodic_publications.services.CategoryService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Controller

public class ControllerIndex {
    private final CategoryService categoryService;
    private final PublishersRepository publishersRepository;

    public ControllerIndex(CategoryService categoryService, PublishersRepository publishersRepository) {
        this.categoryService = categoryService;
        this.publishersRepository = publishersRepository;
    }

    @GetMapping("/")
    public String getHomePage(Model model, @RequestParam(name = "category", required = false) List<String> categories,
                              @RequestParam(name = "frequency", required = false) List<String> frequencies) {
        final List<String> safeCategories = (categories != null) ? categories : new ArrayList<>();
        final List<String> safeFrequencies = (frequencies != null) ? frequencies : new ArrayList<>();

        List<Publishers> allPublishers = publishersRepository.findAll();
        if (!safeCategories.isEmpty() || !safeFrequencies.isEmpty()) {

            List<Publishers> filteredPublishers = allPublishers.stream()
                    .filter(publisher ->
                            safeFrequencies.isEmpty() || safeFrequencies.contains(publisher.getFrequency())
                    )
                    .filter(publisher ->
                            safeCategories.isEmpty() || publisher.getCategories().stream()
                                    .anyMatch(cat -> safeCategories.contains(cat.getName()))
                    )
                    .toList();
            model.addAttribute("publishers", filteredPublishers);
        } else {
            model.addAttribute("publishers", allPublishers);
        }

        model.addAttribute("paramCategory", safeCategories);
        model.addAttribute("paramFrequency", safeFrequencies);
        model.addAttribute("categories", categoryService.findAll());
        return "index";
    }

}
