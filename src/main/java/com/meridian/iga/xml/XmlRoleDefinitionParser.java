package com.meridian.iga.xml;

import com.meridian.iga.model.Role;
import com.meridian.iga.repository.RoleRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.core.io.Resource;
import org.springframework.core.io.support.PathMatchingResourcePatternResolver;
import org.springframework.stereotype.Component;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

import javax.xml.parsers.DocumentBuilderFactory;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

@Component
@RequiredArgsConstructor
@Slf4j
public class XmlRoleDefinitionParser {

    private final RoleRepository roleRepository;

    @EventListener(ApplicationReadyEvent.class)
    public void loadRoleDefinitions() {
        log.info("Loading XML role definitions...");
        try {
            PathMatchingResourcePatternResolver resolver = new PathMatchingResourcePatternResolver();
            Resource[] resources = resolver.getResources("classpath:roles/*.xml");

            for (Resource resource : resources) {
                if (resource.getFilename() != null && resource.getFilename().startsWith("legacy")) {
                    log.debug("Skipping legacy file: {}", resource.getFilename());
                    continue;
                }
                log.info("Parsing role file: {}", resource.getFilename());
                List<RoleDefinition> definitions = parse(resource.getInputStream());
                reconcile(definitions);
            }
        } catch (Exception e) {
            log.error("Failed to load XML role definitions: {}", e.getMessage(), e);
        }
    }

    private List<RoleDefinition> parse(InputStream xml) throws Exception {
        Document doc = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(xml);
        doc.getDocumentElement().normalize();

        List<RoleDefinition> result = new ArrayList<>();
        NodeList roleNodes = doc.getElementsByTagName("role");

        for (int i = 0; i < roleNodes.getLength(); i++) {
            Element roleEl = (Element) roleNodes.item(i);
            RoleDefinition def = new RoleDefinition();
            def.setName(roleEl.getAttribute("name"));
            def.setType(roleEl.getAttribute("type"));

            NodeList descNodes = roleEl.getElementsByTagName("description");
            if (descNodes.getLength() > 0) {
                def.setDescription(descNodes.item(0).getTextContent().trim());
            }

            List<EntitlementRef> entitlements = new ArrayList<>();
            NodeList entNodes = roleEl.getElementsByTagName("entitlement");
            for (int j = 0; j < entNodes.getLength(); j++) {
                Element entEl = (Element) entNodes.item(j);
                EntitlementRef ref = new EntitlementRef();
                ref.setRef(entEl.getAttribute("ref"));
                entitlements.add(ref);
            }
            def.setEntitlements(entitlements);

            List<PolicyCondition> conditions = new ArrayList<>();
            NodeList condNodes = roleEl.getElementsByTagName("condition");
            for (int j = 0; j < condNodes.getLength(); j++) {
                Element condEl = (Element) condNodes.item(j);
                PolicyCondition cond = new PolicyCondition();
                cond.setType(condEl.getAttribute("type"));
                cond.setValue(condEl.getAttribute("value"));
                conditions.add(cond);
            }
            def.setConditions(conditions);

            List<String> sodExclusions = new ArrayList<>();
            NodeList sodNodes = roleEl.getElementsByTagName("sodExclusion");
            for (int j = 0; j < sodNodes.getLength(); j++) {
                Element sodEl = (Element) sodNodes.item(j);
                sodExclusions.add(sodEl.getAttribute("role"));
            }
            def.setSodExclusions(sodExclusions);

            result.add(def);
        }

        return result;
    }

    private void reconcile(List<RoleDefinition> definitions) {
        for (RoleDefinition def : definitions) {
            roleRepository.findByName(def.getName()).ifPresentOrElse(
                existing -> {
                    existing.setDescription(def.getDescription());
                    roleRepository.save(existing);
                    log.info("Updated role from XML: {}", def.getName());
                },
                () -> {
                    Role role = Role.builder()
                            .name(def.getName())
                            .description(def.getDescription())
                            .type(Role.RoleType.valueOf(def.getType()))
                            .build();
                    roleRepository.save(role);
                    log.info("Created role from XML: {}", def.getName());
                }
            );
        }
    }
}
