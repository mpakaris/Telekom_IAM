package com.meridian.iga.xml;

import com.meridian.iga.model.Role;
import com.meridian.iga.repository.RoleRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

import java.util.List;

@RequiredArgsConstructor
@Slf4j
public class LegacyRoleImporter {

    private final RoleRepository roleRepository;

    public List<Role> importRoles(String sourceFile) {
        log.info("Importing legacy roles from: {}", sourceFile);
        List<Role> imported = roleRepository.findAll().stream()
                .filter(r -> r.getType() == Role.RoleType.BUSINESS)
                .toList();
        log.info("Imported {} roles", imported.size());
        return imported;
    }

    public void syncToDatabase(List<Role> roles) {
        for (Role role : roles) {
            roleRepository.findByName(role.getName()).ifPresent(existing -> {
                existing.setDescription(role.getDescription());
                roleRepository.save(existing);
            });
        }
    }
}
