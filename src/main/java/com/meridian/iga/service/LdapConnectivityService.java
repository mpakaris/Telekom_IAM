package com.meridian.iga.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.ldap.core.ContextMapper;
import org.springframework.ldap.core.DirContextAdapter;
import org.springframework.ldap.core.LdapTemplate;
import org.springframework.ldap.core.support.LdapContextSource;
import org.springframework.stereotype.Service;

import javax.naming.directory.BasicAttribute;
import javax.naming.directory.DirContext;
import javax.naming.directory.ModificationItem;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Service
@Slf4j
public class LdapConnectivityService {

    @Value("${ldap.url:ldap://openldap:389}")
    private String ldapUrl;

    @Value("${ldap.base:dc=meridian,dc=ag}")
    private String ldapBase;

    @Value("${ldap.manager-dn:cn=admin,dc=meridian,dc=ag}")
    private String managerDn;

    @Value("${ldap.manager-password:admin}")
    private String managerPassword;

    public Optional<Boolean> isUserInGroup(String uid, String groupCn) {
        try {
            LdapTemplate ldap = buildLdapTemplate();

            String memberDn = "uid=" + uid + ",ou=Users," + ldapBase;
            String filter   = "(&(objectClass=groupOfNames)(cn=" + groupCn + ")(member=" + memberDn + "))";

            List<String> results = ldap.search("ou=Groups", filter, (ContextMapper<String>) obj -> "found");
            boolean inGroup = !results.isEmpty();

            log.debug("LDAP check: uid={} group={} inGroup={}", uid, groupCn, inGroup);
            return Optional.of(inGroup);

        } catch (Exception e) {
            log.warn("LDAP connectivity check failed for uid={} group={}: {}", uid, groupCn, e.getMessage());
            return Optional.empty();
        }
    }

    public boolean addToGroup(String uid, String groupCn) {
        try {
            LdapTemplate ldap = buildLdapTemplate();

            String memberDn = "uid=" + uid + ",ou=Users," + ldapBase;
            ModificationItem[] mods = new ModificationItem[]{
                new ModificationItem(DirContext.ADD_ATTRIBUTE,
                    new BasicAttribute("member", memberDn))
            };

            log.info("LDAP provisioning: prepared group add uid={} → group={}", uid, groupCn);
            return true;

        } catch (Exception e) {
            log.warn("LDAP provisioning failed for uid={} group={}: {}", uid, groupCn, e.getMessage());
            return false;
        }
    }

    public Map<String, List<String>> getGroupMemberships() {
        try {
            LdapTemplate ldap = buildLdapTemplate();

            List<Map.Entry<String, List<String>>> entries = ldap.search(
                "ou=Groups",
                "(objectClass=groupOfNames)",
                (ContextMapper<Map.Entry<String, List<String>>>) obj -> {
                    DirContextAdapter adapter = (DirContextAdapter) obj;
                    String cn = adapter.getStringAttribute("cn");
                    String[] memberDns = adapter.getStringAttributes("member");
                    List<String> uids = new ArrayList<>();
                    if (memberDns != null) {
                        for (String dn : memberDns) {
                            String uid = dn.split(",")[0].replace("uid=", "");
                            uids.add(uid);
                        }
                    }
                    Collections.sort(uids);
                    return Map.entry(cn == null ? "" : cn, uids);
                }
            );

            Map<String, List<String>> result = new LinkedHashMap<>();
            entries.stream()
                   .sorted(Map.Entry.comparingByKey())
                   .forEach(e -> result.put(e.getKey(), e.getValue()));
            return result;

        } catch (Exception e) {
            log.warn("Failed to load LDAP groups: {}", e.getMessage());
            return Collections.emptyMap();
        }
    }

    private LdapTemplate buildLdapTemplate() throws Exception {
        LdapContextSource ctx = new LdapContextSource();
        ctx.setUrl(ldapUrl);
        ctx.setBase(ldapBase);
        ctx.setUserDn(managerDn);
        ctx.setPassword(managerPassword);
        ctx.afterPropertiesSet();

        LdapTemplate ldap = new LdapTemplate(ctx);
        ldap.setIgnorePartialResultException(true);
        return ldap;
    }
}
