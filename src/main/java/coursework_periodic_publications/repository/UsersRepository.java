package coursework_periodic_publications.repository;

import coursework_periodic_publications.entity.Users;
import jakarta.transaction.Transactional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface UsersRepository extends JpaRepository<Users, Long> {
    List<Users> findAllByUsername(String username);

    List<Users> findAllByUsernameAndPassword(String username, String password);

    Users findByUsername(String username);

}
