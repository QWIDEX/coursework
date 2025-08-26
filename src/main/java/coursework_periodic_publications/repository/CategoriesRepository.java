package coursework_periodic_publications.repository;

import coursework_periodic_publications.entity.Categories;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoriesRepository extends JpaRepository<Categories, Long> {

    Categories findByName(String name);

}
