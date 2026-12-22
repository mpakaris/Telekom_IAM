package com.meridian.iga.connector;

import java.time.Instant;
import java.util.List;

public interface SourceConnector {

    String getConnectorName();

    List<AccountData> fetchAccounts() throws ConnectorException;

    List<AccountData> fetchDelta(Instant since) throws ConnectorException;

    void testConnection() throws ConnectorException;
}
