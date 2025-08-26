package coursework_periodic_publications.services;

import coursework_periodic_publications.entity.Users;
import coursework_periodic_publications.repository.UsersRepository;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.List;

@Service

public class UsersService implements UserDetailsService {
    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        Users user = usersRepository.findByUsername(username);

        if (user == null) {
            throw new UsernameNotFoundException(username + " not found");
        }
        return user;
    }

    private final UsersRepository usersRepository;

    public long getUserIdByUsername(String username) {
        return usersRepository.findByUsername(username).getId();
    }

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

    public List<Users> getAllUsers(){
        return usersRepository.findAll();
    }

    public Users updateUser(Users user) {
        return usersRepository.save(user);
    }

    public Users getClientByUsername(String username){
        return usersRepository.findByUsername(username);
    }
}
