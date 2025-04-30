package coursework_periodic_publications.services;

import coursework_periodic_publications.entity.Customers;
import coursework_periodic_publications.repository.CustomersRepository;
import org.springframework.stereotype.Service;

@Service

public class CustomerService {

    private final CustomersRepository customersRepository;

    public CustomerService(CustomersRepository customersRepository) {
        this.customersRepository = customersRepository;
    }

    public Customers saveNewCustomer(Customers customer) {
        return customersRepository.save(customer);
    }

    public Customers getCustomerById(long id) {
        return customersRepository.findById(id).orElse(null);
    }
}
