package coursework_periodic_publications.repository;

import coursework_periodic_publications.entity.Customers;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CustomersRepository extends JpaRepository<Customers, Long> {
}
