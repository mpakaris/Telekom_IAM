package com.meridian.iga.controller;

import com.meridian.iga.connector.AggregationJob;
import com.meridian.iga.connector.HrJdbcConnector;
import com.meridian.iga.service.AggregationService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/aggregation")
@Tag(name = "Aggregation", description = "Trigger account aggregation from target systems")
public class AggregationController {

    private final AggregationService aggregationService;
    private final String hrJdbcUrl;
    private final String hrUsername;
    private final String hrPassword;

    public AggregationController(
            AggregationService aggregationService,
            @Value("${hr-system.jdbc-url}") String hrJdbcUrl,
            @Value("${hr-system.username}") String hrUsername,
            @Value("${hr-system.password}") String hrPassword) {
        this.aggregationService = aggregationService;
        this.hrJdbcUrl = hrJdbcUrl;
        this.hrUsername = hrUsername;
        this.hrPassword = hrPassword;
    }

    @PostMapping("/run")
    @ResponseStatus(HttpStatus.ACCEPTED)
    @Operation(summary = "Trigger HR system aggregation",
               description = "Starts an aggregation run against the configured HR database. "
                           + "Fetches employee accounts and updates the IGA identity store.")
    @ApiResponse(responseCode = "202", description = "Aggregation job started")
    public AggregationJob runAggregation() {
        HrJdbcConnector connector = new HrJdbcConnector(hrJdbcUrl, hrUsername, hrPassword);
        return aggregationService.runAggregation(connector);
    }

}
