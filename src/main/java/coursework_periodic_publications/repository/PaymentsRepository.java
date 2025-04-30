package coursework_periodic_publications.repository;

import coursework_periodic_publications.entity.Payments;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PaymentsRepository extends JpaRepository<Payments, Long> {
}
