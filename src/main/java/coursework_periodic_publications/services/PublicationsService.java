package coursework_periodic_publications.services;

import coursework_periodic_publications.entity.Publications;
import coursework_periodic_publications.repository.PublicationsRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service

public class PublicationsService {
    private final PublicationsRepository publicationsRepository;
    public PublicationsService(PublicationsRepository publicationsRepository) {
        this.publicationsRepository = publicationsRepository;
    }

    public List<Publications> getRecentPublications() {
        return publicationsRepository.findAllPublicationsByDateDesc();
    }

    public Publications getPublicationById(long id) {
        return publicationsRepository.findById(id).orElse(null);
    }

    public Publications addPublication(Publications publication) {
        return publicationsRepository.save(publication);
    }

    public Publications updatePublication(Publications publication) {
        return publicationsRepository.save(publication);
    }

    public void deletePublication(long id) {
        publicationsRepository.deleteById(id);
    }
}
