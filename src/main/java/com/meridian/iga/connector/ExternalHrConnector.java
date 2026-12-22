package com.meridian.iga.connector;

import java.time.Instant;
import java.util.List;

public class ExternalHrConnector implements SourceConnector {

    private static final String BASE_URL = "http://external-hr:8090/api/employees";

    @Override
    public String getConnectorName() {
        return "EXTERNAL_HR_CONNECTOR";
    }

    @Override
    public List<AccountData> fetchAccounts() throws ConnectorException {
        throw new UnsupportedOperationException("fetchAccounts() not yet implemented");
    }

    @Override
    public List<AccountData> fetchDelta(Instant since) throws ConnectorException {
        throw new UnsupportedOperationException("fetchDelta() not yet implemented");
    }

    @Override
    public void testConnection() throws ConnectorException {
        throw new UnsupportedOperationException("testConnection() not yet implemented");
    }
}
