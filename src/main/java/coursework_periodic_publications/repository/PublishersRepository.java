package coursework_periodic_publications.repository;

import coursework_periodic_publications.entity.Publishers;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PublishersRepository extends JpaRepository<Publishers, Long> {
}
