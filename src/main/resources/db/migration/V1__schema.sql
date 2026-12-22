CREATE TABLE locations (
    id   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL UNIQUE,
    code VARCHAR(10)  NOT NULL UNIQUE
);

CREATE TABLE applications (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name        VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(500),
    type        VARCHAR(50)  NOT NULL,
    created_at  TIMESTAMP WITH TIME ZONE DEFAULT now(),
    updated_at  TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE users (
    id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username         VARCHAR(100) NOT NULL UNIQUE,
    email            VARCHAR(200) NOT NULL UNIQUE,
    employee_id      VARCHAR(20),
    first_name       VARCHAR(100) NOT NULL,
    last_name        VARCHAR(100) NOT NULL,
    status           VARCHAR(20)  NOT NULL,
    source_system    VARCHAR(50)  NOT NULL,
    location_id      UUID REFERENCES locations(id),
    department       VARCHAR(100),
    exit_date        DATE,
    is_location_head BOOLEAN NOT NULL DEFAULT FALSE,
    is_ceo           BOOLEAN NOT NULL DEFAULT FALSE,
    created_at       TIMESTAMP WITH TIME ZONE DEFAULT now(),
    updated_at       TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE accounts (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username        VARCHAR(100) NOT NULL,
    user_id         UUID REFERENCES users(id),
    application_id  UUID NOT NULL REFERENCES applications(id),
    status          VARCHAR(20)  NOT NULL,
    source_system   VARCHAR(50)  NOT NULL,
    external_id     VARCHAR(100),
    last_aggregated TIMESTAMP WITH TIME ZONE,
    created_at      TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE roles (
    id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name             VARCHAR(100) NOT NULL UNIQUE,
    description      VARCHAR(500),
    type             VARCHAR(20)  NOT NULL,
    owner_id         UUID,
    location_id      UUID REFERENCES locations(id),
    requires_approval BOOLEAN NOT NULL DEFAULT FALSE,
    created_at       TIMESTAMP WITH TIME ZONE DEFAULT now(),
    updated_at       TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE groups (
    id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name           VARCHAR(100) NOT NULL,
    description    VARCHAR(500),
    application_id UUID NOT NULL REFERENCES applications(id),
    created_at     TIMESTAMP WITH TIME ZONE DEFAULT now(),
    updated_at     TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE entitlements (
    id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name           VARCHAR(100) NOT NULL UNIQUE,
    description    VARCHAR(500),
    application_id UUID NOT NULL REFERENCES applications(id),
    value          VARCHAR(200),
    created_at     TIMESTAMP WITH TIME ZONE DEFAULT now(),
    updated_at     TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE user_roles (
    user_id     UUID NOT NULL REFERENCES users(id),
    role_id     UUID NOT NULL REFERENCES roles(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
    expires_at  TIMESTAMP WITH TIME ZONE,
    assigned_by VARCHAR(100),
    PRIMARY KEY (user_id, role_id)
);

CREATE TABLE user_groups (
    user_id  UUID NOT NULL REFERENCES users(id),
    group_id UUID NOT NULL REFERENCES groups(id),
    PRIMARY KEY (user_id, group_id)
);

CREATE TABLE role_entitlements (
    role_id        UUID NOT NULL REFERENCES roles(id),
    entitlement_id UUID NOT NULL REFERENCES entitlements(id),
    PRIMARY KEY (role_id, entitlement_id)
);

CREATE TABLE sod_rules (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    role_id_a   UUID NOT NULL REFERENCES roles(id),
    role_id_b   UUID NOT NULL REFERENCES roles(id),
    description VARCHAR(500),
    created_at  TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE access_requests (
    id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id          UUID NOT NULL REFERENCES users(id),
    role_id          UUID NOT NULL REFERENCES roles(id),
    status           VARCHAR(20)  NOT NULL DEFAULT 'PENDING',
    requested_by     VARCHAR(100) NOT NULL,
    approved_by      VARCHAR(100),
    justification    TEXT,
    rejection_reason TEXT,
    requested_at     TIMESTAMP WITH TIME ZONE DEFAULT now(),
    resolved_at      TIMESTAMP WITH TIME ZONE
);

CREATE TABLE system_logs (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event_time   TIMESTAMP WITH TIME ZONE NOT NULL,
    level        VARCHAR(10)  NOT NULL,
    source_class VARCHAR(200) NOT NULL,
    message      TEXT         NOT NULL,
    stack_trace  TEXT,
    created_at   TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE connectivity_checks (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id      UUID NOT NULL REFERENCES users(id),
    service_name VARCHAR(50)  NOT NULL,
    status       VARCHAR(10)  NOT NULL DEFAULT 'UNKNOWN',
    message      TEXT,
    last_checked TIMESTAMP WITH TIME ZONE DEFAULT now(),
    UNIQUE (user_id, service_name)
);

CREATE TABLE assessment_tickets (
    id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ticket_number     VARCHAR(20) NOT NULL UNIQUE,
    display_name      VARCHAR(20) NOT NULL,
    encrypted_payload TEXT        NOT NULL
);

CREATE VIEW v_active_users AS
    SELECT u.id, u.username, u.email, u.first_name, u.last_name, u.status,
           ur.role_id
    FROM users u
    LEFT JOIN user_roles ur ON u.id = ur.user_id
    WHERE u.status = 'ACTIVE';

CREATE INDEX idx_users_employee_id      ON users(employee_id);
CREATE INDEX idx_users_status           ON users(status);
CREATE INDEX idx_users_source_system    ON users(source_system);
CREATE INDEX idx_users_location_id      ON users(location_id);
CREATE INDEX idx_accounts_user_id       ON accounts(user_id);
CREATE INDEX idx_accounts_status        ON accounts(status);
CREATE INDEX idx_accounts_application_id ON accounts(application_id);
CREATE INDEX idx_roles_location_id      ON roles(location_id);
CREATE INDEX idx_sod_rules_role_a       ON sod_rules(role_id_a);
CREATE INDEX idx_sod_rules_role_b       ON sod_rules(role_id_b);
CREATE INDEX idx_access_requests_status    ON access_requests(status);
CREATE INDEX idx_access_requests_user_id   ON access_requests(user_id);
CREATE INDEX idx_access_requests_requested ON access_requests(requested_at);
CREATE INDEX idx_system_logs_level         ON system_logs(level);
CREATE INDEX idx_system_logs_event_time    ON system_logs(event_time DESC);
CREATE INDEX idx_connectivity_checks_status  ON connectivity_checks(status);
CREATE INDEX idx_connectivity_checks_user_id ON connectivity_checks(user_id);
