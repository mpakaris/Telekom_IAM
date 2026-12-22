package com.meridian.iga.xml;

import lombok.Data;

import java.util.List;

@Data
public class RoleDefinition {
    private String name;
    private String type;
    private String description;
    private List<EntitlementRef> entitlements;
    private List<PolicyCondition> conditions;
    private List<String> sodExclusions;
}
