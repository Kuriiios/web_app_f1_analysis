package testing_folder;

import jakarta.persistence.*;
import lombok.Data;

import java.time.LocalDateTime;

@Entity
@Table(name = "session")
@Data
public class SessionEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "session_id")
    private Long id;

    @Column(name = "session_name", nullable = false)
    private String name;

    @Column(name = "session_date", nullable = false)
    private LocalDateTime date;
}
