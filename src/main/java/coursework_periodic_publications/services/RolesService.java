package coursework_periodic_publications.services;

import coursework_periodic_publications.entity.Roles;
import coursework_periodic_publications.repository.RolesRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service

public class RolesService {
    private final RolesRepository rolesRepository;

    RolesService(RolesRepository rolesRepository) {
        this.rolesRepository = rolesRepository;
    }

    public Roles findByName(String name) {
        return rolesRepository.findByName(name);
    }

    public List<Roles> findAll() {
        return rolesRepository.findAll();
    }

    public Roles updateRoles(Roles roles) {
        return rolesRepository.save(roles);
    }

}
