package coursework_periodic_publications.controller;

import coursework_periodic_publications.entity.Payments;
import coursework_periodic_publications.entity.Subscriptions;
import coursework_periodic_publications.services.PaymentsService;
import coursework_periodic_publications.services.SubscriptionService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Calendar;
import java.util.Date;

@Controller

public class ControllerPayments {
    private PaymentsService paymentsService;
    private SubscriptionService subscriptionService;

    public ControllerPayments(PaymentsService paymentsService, SubscriptionService subscriptionService) {
        this.paymentsService = paymentsService;
        this.subscriptionService = subscriptionService;
    }

    @GetMapping("/final/{id}")
    public String confirmsSubscriptionPage(@PathVariable(name = "id") Long id, Model model) {
        Payments payments = paymentsService.getPaymentById(id);
        model.addAttribute("payment", payments);
        return "/paymentsFinal";
    }

    @PostMapping("/final")
    public String confirmsSubscription(@RequestParam(name = "id") long id) {
        Payments payment = paymentsService.getPaymentById(id);
        payment.setFinished(true);
        paymentsService.updatePayment(payment);

        Subscriptions subscription = payment.getSubscriptions();
        Date toUpdate = subscription.getDueTo();

        LocalDate neverLocalDate = LocalDate.of(1970, 1, 1);
        Date neverDate = Date.from(neverLocalDate.atStartOfDay(ZoneId.systemDefault()).toInstant());

        if (!toUpdate.equals(neverDate)) {
            Calendar calendar = Calendar.getInstance();
            calendar.add(Calendar.DAY_OF_YEAR, 30);
            subscription.setDueTo(calendar.getTime());
        }

        subscriptionService.saveSubscription(subscription);

        return "redirect:/subscriptions";
    }

    @PostMapping("/payment")
    public String extendSubscription(
            @RequestParam(name = "id") int subscriptionId
    ) {
        Subscriptions subscription = subscriptionService.getSubscriptionById((long) subscriptionId);
        Payments payment = new Payments();

        payment.setAmount(subscription.getPublisher().getSubscription_price());
        payment.setSubscriptions(subscription);
        payment.setDate(new Date());
        payment.setFinished(false);

        Payments resPayment = paymentsService.savePayment(payment);
        return "redirect:/final/" + resPayment.getId();
    }
}
