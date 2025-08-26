package coursework_periodic_publications.repository;

import coursework_periodic_publications.entity.Publications;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface PublicationsRepository extends JpaRepository<Publications, Long> {

    @Query("SELECT p FROM Publications p ORDER BY p.publicationDate DESC")
    List<Publications> findAllPublicationsByDateDesc();
}
