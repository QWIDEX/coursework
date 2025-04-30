package coursework_periodic_publications.services;

import coursework_periodic_publications.entity.Subscriptions;
import coursework_periodic_publications.repository.SubscriptionsRepository;
import org.springframework.stereotype.Service;

@Service
public class SubscriptionService {
    private final SubscriptionsRepository subscriptionsRepository;

    public SubscriptionService(SubscriptionsRepository subscriptionsRepository) {
        this.subscriptionsRepository = subscriptionsRepository;
    }

    public Subscriptions saveSubscription(Subscriptions subscription) {
        return subscriptionsRepository.save(subscription);
    }

    public Subscriptions getSubscriptionById(Long id) {
        return subscriptionsRepository.findById(id).orElse(null);
    }

}
