package com.meridian.iga.model;

import jakarta.persistence.*;
import lombok.*;

import java.io.Serializable;
import java.util.UUID;

@Entity
@Table(name = "user_groups")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserGroup {

    @EmbeddedId
    private UserGroupId id;

    @Embeddable
    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    public static class UserGroupId implements Serializable {
        @Column(name = "user_id")
        private UUID userId;

        @Column(name = "group_id")
        private UUID groupId;
    }
}
