package com.meridian.iga.connector;

import lombok.Data;

import java.time.Instant;
import java.util.UUID;

@Data
public class AggregationJob {

    public enum Status { RUNNING, COMPLETED, FAILED }

    private final UUID id;
    private final String connectorName;
    private final Instant startedAt;
    private Instant finishedAt;
    private Status status;
    private int recordsProcessed;
    private String errorMessage;

    private AggregationJob(String connectorName) {
        this.id = UUID.randomUUID();
        this.connectorName = connectorName;
        this.startedAt = Instant.now();
        this.status = Status.RUNNING;
    }

    public static AggregationJob start(String connectorName) {
        return new AggregationJob(connectorName);
    }

    public void finish() {
        this.finishedAt = Instant.now();
        this.status = Status.COMPLETED;
    }

    public void fail(String errorMessage) {
        this.finishedAt = Instant.now();
        this.status = Status.FAILED;
        this.errorMessage = errorMessage;
    }
}
