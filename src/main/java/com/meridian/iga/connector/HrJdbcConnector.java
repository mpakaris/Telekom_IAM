package com.meridian.iga.connector;

import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;

public class HrJdbcConnector implements SourceConnector {

    private final String jdbcUrl;
    private final String username;
    private final String password;

    public HrJdbcConnector(String jdbcUrl, String username, String password) {
        this.jdbcUrl = jdbcUrl;
        this.username = username;
        this.password = password;
    }

    @Override
    public String getConnectorName() {
        return "HR_JDBC_CONNECTOR";
    }

    @Override
    public List<AccountData> fetchAccounts() throws ConnectorException {
        List<AccountData> results = new ArrayList<>();
        String sql = "SELECT employee_id, first_name, last_name, email, status FROM hr_employees";

        try (Connection conn = DriverManager.getConnection(jdbcUrl, username, password);
             var stmt = conn.createStatement();
             var rs   = stmt.executeQuery(sql)) {

            while (rs.next()) {
                String empId    = rs.getString("employee_id");
                String firstName = rs.getString("first_name");
                String lastName  = rs.getString("last_name");
                String status    = "TERMINATED".equals(rs.getString("status")) ? "DISABLED" : "ACTIVE";

                results.add(AccountData.builder()
                        .externalId(empId)
                        .employeeId(empId)
                        .username((firstName + "." + lastName).toLowerCase())
                        .firstName(firstName)
                        .lastName(lastName)
                        .email(rs.getString("email"))
                        .status(status)
                        .sourceSystem("HR_SYSTEM")
                        .build());
            }
        } catch (SQLException e) {
            throw new ConnectorException("Failed to fetch accounts from HR database: " + e.getMessage(), e);
        }

        return results;
    }

    @Override
    public List<AccountData> fetchDelta(Instant since) throws ConnectorException {
        throw new UnsupportedOperationException("fetchDelta() not yet implemented — see Take-home Task C");
    }

    @Override
    public void testConnection() throws ConnectorException {
        try (Connection conn = DriverManager.getConnection(jdbcUrl, username, password)) {
            var meta = conn.getMetaData();
            var tables = meta.getTables(null, null, "hr_employees", new String[]{"TABLE"});
            if (!tables.next()) {
                throw new ConnectorException("Connected to database but hr_employees table not found at: " + jdbcUrl);
            }
        } catch (SQLException e) {
            throw new ConnectorException("Cannot connect to HR database: " + e.getMessage(), e);
        }
    }
}
