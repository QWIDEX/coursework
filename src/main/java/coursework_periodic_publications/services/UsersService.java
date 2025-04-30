package coursework_periodic_publications.services;

import coursework_periodic_publications.entity.Users;
import coursework_periodic_publications.repository.UsersRepository;
import org.springframework.stereotype.Service;

@Service

public class UsersService {
    private final UsersRepository usersRepository;

    public UsersService(UsersRepository usersRepository) {
        this.usersRepository = usersRepository;
    }

    public Users getUserById(Long id) {
        return usersRepository.findById(id).orElse(null);
    }

    public boolean getUserByLogin(String username){
        return !usersRepository.findAllByUsername(username).isEmpty();
    }

    public Users saveNewUser(Users user) {
        return usersRepository.save(user);
    }

    public boolean getClientByLogin(String username){
        return !usersRepository.findAllByUsername(username).isEmpty();
    }

    public boolean getClientByLoginAndPassword(String username, String password){
        return !usersRepository.findAllByUsernameAndPassword(username, password).isEmpty();
    }

    public Users getClientByUsername(String username){
        return usersRepository.findByUsername(username);
    }
}
