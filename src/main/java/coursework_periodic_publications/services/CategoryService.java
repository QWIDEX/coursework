package coursework_periodic_publications.services;

import coursework_periodic_publications.entity.Categories;
import org.springframework.stereotype.Service;
import coursework_periodic_publications.repository.CategoriesRepository;

import java.util.List;

@Service

public class CategoryService {
    private final CategoriesRepository categoriesRepository;

    public CategoryService(CategoriesRepository categoriesRepository) {
        this.categoriesRepository = categoriesRepository;
    }

    public Categories save(Categories category) {
        return categoriesRepository.save(category);
    }

    public Categories findByName(String name) {
        return categoriesRepository.findByName(name);
    }

    public List<Categories> findAll() {
        return categoriesRepository.findAll();
    };
}
