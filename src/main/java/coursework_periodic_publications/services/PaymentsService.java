package coursework_periodic_publications.services;

import coursework_periodic_publications.entity.Payments;
import coursework_periodic_publications.repository.PaymentsRepository;
import org.springframework.stereotype.Service;

@Service

public class PaymentsService {
    private final PaymentsRepository paymentsRepository;

    public PaymentsService(PaymentsRepository paymentsRepository) {
        this.paymentsRepository = paymentsRepository;
    }

    public Payments savePayment(Payments payment) {
        return paymentsRepository.save(payment);
    }

    public Payments getPaymentById(long id) {
        return paymentsRepository.findById(id).orElse(null);
    }

    public Payments updatePayment(Payments payment) {
        return paymentsRepository.save(payment);
    }
}
