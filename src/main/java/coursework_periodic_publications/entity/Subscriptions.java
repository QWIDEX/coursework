package coursework_periodic_publications.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.Date;
import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor

@Entity
@Table(name = "subscriptions")
public class Subscriptions {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long Id;

    private Date DueTo;

    @ManyToOne()
    private Publishers publisher;

    @OneToMany(mappedBy = "subscriptions")
    private List<Payments> payments;

    @ManyToOne()
    private Customers customer;
}
