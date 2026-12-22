package com.meridian.iga.model;

import jakarta.persistence.*;
import lombok.*;

import java.io.Serializable;
import java.util.UUID;

@Entity
@Table(name = "role_entitlements")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RoleEntitlement {

    @EmbeddedId
    private RoleEntitlementId id;

    @Embeddable
    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    public static class RoleEntitlementId implements Serializable {
        @Column(name = "role_id")
        private UUID roleId;

        @Column(name = "entitlement_id")
        private UUID entitlementId;
    }
}
