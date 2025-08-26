package coursework_periodic_publications.services;

import coursework_periodic_publications.entity.Publishers;
import coursework_periodic_publications.repository.PublishersRepository;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
@Service
public class PublishersService {
    private final PublishersRepository publishersRepository;

    public PublishersService(PublishersRepository publishersRepository) {
        this.publishersRepository = publishersRepository;
    }

    public List<Publishers> listAll() {
        return publishersRepository.findAll();
    }

    public Publishers getPublisherById(long id) {
        return publishersRepository.findById(id).orElse(null);
    }

    public List<Publishers> getPublishersByIds(List<Integer> ids) {
        List<Publishers> publishers;
        publishers =  new ArrayList<>();
        for (int i : ids) {
            publishers.add(getPublisherById((long) i));
        }
        return publishers;
    }

    public Publishers save(Publishers publishers) {
        return publishersRepository.save(publishers);
    }

    public Publishers update(Publishers publishers) {
        return publishersRepository.save(publishers);
    }

//    public List<Publishers> filterPublishers(List<Categories> categories, List<String> frequencies) {
//        for (Publishers publisher : listAll()) {
//            categories.contains(publisher.get);
//        }
//    }
}
