package com.meridian.iga.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI meridianOpenAPI() {
        return new OpenAPI()
                .info(new Info()
                        .title("T-Systems IAM API")
                        .version("1.0")
                        .description("""
                                REST API for the T-Systems Identity and Access Management platform.

                                This system manages users, accounts, roles, and entitlements across three target systems:
                                - HR System (source of truth for employee data)
                                - Active Directory (authentication and group membership)
                                - Internal Portal (application-level entitlements)

                                Use this API to explore the data model, trigger aggregations, and manage identity lifecycle.
                                """));
    }
}
