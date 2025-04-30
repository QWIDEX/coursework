package coursework_periodic_publications.repository;

import coursework_periodic_publications.entity.Publications;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PublicationsRepository extends JpaRepository<Publications, Long> {
}
