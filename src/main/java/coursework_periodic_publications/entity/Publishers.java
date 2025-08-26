package coursework_periodic_publications.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;
import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor

@Entity
@Table(name = "publishers")
public class Publishers {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long Id;

    @Size(min = 2, max = 50, message = "The minimum name length is 2")
    private String name;
    @Size(max = 300,message = "The maximum description length is 300")
    private String description;
    private float subscription_price;
    private String frequency;
    private String logoImg;

    @OneToMany(mappedBy = "publisher")
    private List<Publications> publications;

    @OneToMany(mappedBy = "publisher")
    private List<Subscriptions> subscriptions;

    @ManyToMany(fetch = FetchType.EAGER)
    private List<Categories> categories;

    @OneToOne
    @MapsId
    @JoinColumn(name = "Id")
    private Users users;
}
