INSERT INTO locations (id, name, code) VALUES
    ('f0000000-0000-0000-0000-000000000001', 'Vienna',   'VIE'),
    ('f0000000-0000-0000-0000-000000000002', 'Graz',     'GRZ'),
    ('f0000000-0000-0000-0000-000000000003', 'Salzburg', 'SBG');

INSERT INTO applications (id, name, description, type) VALUES
    ('a0000000-0000-0000-0000-000000000001', 'HR System',        'T-Systems primary HR system (source of truth for employee data)', 'HR_SYSTEM'),
    ('a0000000-0000-0000-0000-000000000002', 'Active Directory', 'T-Systems corporate Active Directory / LDAP',                     'ACTIVE_DIRECTORY'),
    ('a0000000-0000-0000-0000-000000000003', 'Internal Portal',  'T-Systems internal web application and self-service portal',      'INTERNAL_APP');

INSERT INTO roles (id, name, description, type, location_id, requires_approval) VALUES
    ('b0000000-0000-0000-0000-000000000001', 'EMPLOYEE',
     'Standard employee — baseline access for all T-Systems staff',
     'BUSINESS', NULL, FALSE),

    ('b0000000-0000-0000-0000-000000000002', 'MANAGER',
     'People manager — additional access for direct report management',
     'BUSINESS', NULL, FALSE),

    ('b0000000-0000-0000-0000-000000000003', 'IT_ADMIN',
     'IT administrator — elevated system access for infrastructure and support tasks',
     'IT', NULL, TRUE),

    ('b0000000-0000-0000-0000-000000000004', 'HR_ADMIN',
     'HR administrator — access to employee data and HR workflows',
     'BUSINESS', NULL, TRUE),

    ('b0000000-0000-0000-0000-000000000005', 'READ_ONLY',
     'Read-only access — contractors and auditors with view-only permissions',
     'IT', NULL, FALSE),

    ('b0000000-0000-0000-0000-000000000006', 'FINANCE_USER',
     'Finance department user — access to financial systems and reporting',
     'BUSINESS', NULL, FALSE),

    ('b0000000-0000-0000-0000-000000000007', 'DEVELOPER',
     'Software developer — access to dev tooling, repos, and non-production environments',
     'IT', NULL, FALSE),

    ('b0000000-0000-0000-0000-000000000008', 'AUDITOR',
     'Internal/external auditor — read access to logs, roles, and compliance reports',
     'BUSINESS', NULL, FALSE),

    ('b0000000-0000-0000-0000-000000000009', 'EMPLOYEE_BASE',
     'Base role for all T-Systems employees — grants Outlook and core system access',
     'BUSINESS', NULL, FALSE),

    ('b0000000-0000-0000-0000-000000000010', 'VPN_ACCESS',
     'Remote VPN access — authorized for employees working from home or travelling',
     'IT', NULL, TRUE),

    ('b0000000-0000-0000-0000-000000000011', 'HELPDESK_TICKET',
     'Helpdesk ticket system access — create and track internal support requests',
     'BUSINESS', NULL, FALSE),

    ('b0000000-0000-0000-0000-000000000018', 'MANAGER_ACCESS',
     'Premium access tier for location heads and executives — includes Outlook 365 and elevated system access',
     'BUSINESS', NULL, FALSE);

INSERT INTO roles (id, name, description, type, location_id, requires_approval) VALUES
    ('b0000000-0000-0000-0000-000000000012', 'FINANCE_VIENNA',
     'Finance role for Vienna office — read/write access to Vienna financial systems and reporting',
     'BUSINESS', 'f0000000-0000-0000-0000-000000000001', TRUE),

    ('b0000000-0000-0000-0000-000000000015', 'BUILDING_ACCESS_VIENNA',
     'Physical badge access for Vienna office (Mariahilfer Str. 42)',
     'IT', 'f0000000-0000-0000-0000-000000000001', FALSE);

INSERT INTO roles (id, name, description, type, location_id, requires_approval) VALUES
    ('b0000000-0000-0000-0000-000000000013', 'FINANCE_GRAZ',
     'Finance role for Graz office — read/write access to Graz financial systems and reporting',
     'BUSINESS', 'f0000000-0000-0000-0000-000000000002', TRUE),

    ('b0000000-0000-0000-0000-000000000016', 'BUILDING_ACCESS_GRAZ',
     'Physical badge access for Graz office (Herrengasse 7)',
     'IT', 'f0000000-0000-0000-0000-000000000002', FALSE);

INSERT INTO roles (id, name, description, type, location_id, requires_approval) VALUES
    ('b0000000-0000-0000-0000-000000000014', 'FINANCE_SALZBURG',
     'Finance role for Salzburg office — read/write access to Salzburg financial systems and reporting',
     'BUSINESS', 'f0000000-0000-0000-0000-000000000003', TRUE),

    ('b0000000-0000-0000-0000-000000000017', 'BUILDING_ACCESS_SALZBURG',
     'Physical badge access for Salzburg office (Getreidegasse 9)',
     'IT', 'f0000000-0000-0000-0000-000000000003', FALSE);

INSERT INTO entitlements (id, name, description, application_id, value) VALUES
    ('c0000000-0000-0000-0000-000000000001', 'PORTAL_LOGIN',       'Basic login to the Internal Portal',                                            'a0000000-0000-0000-0000-000000000003', 'portal:login'),
    ('c0000000-0000-0000-0000-000000000002', 'PORTAL_ADMIN',       'Admin access to the Internal Portal',                                           'a0000000-0000-0000-0000-000000000003', 'portal:admin'),
    ('c0000000-0000-0000-0000-000000000003', 'FINANCE_READ',       'Read access to financial reports',                                              'a0000000-0000-0000-0000-000000000003', 'finance:read'),
    ('c0000000-0000-0000-0000-000000000004', 'FINANCE_WRITE',      'Write access to financial transactions',                                        'a0000000-0000-0000-0000-000000000003', 'finance:write'),
    ('c0000000-0000-0000-0000-000000000005', 'HR_READ',            'Read access to HR data',                                                        'a0000000-0000-0000-0000-000000000003', 'hr:read'),
    ('c0000000-0000-0000-0000-000000000006', 'HR_WRITE',           'Write access to HR records',                                                    'a0000000-0000-0000-0000-000000000003', 'hr:write'),
    ('c0000000-0000-0000-0000-000000000007', 'DEV_TOOLS',          'Access to development tooling and CI/CD',                                       'a0000000-0000-0000-0000-000000000003', 'dev:tools'),
    ('c0000000-0000-0000-0000-000000000008', 'AUDIT_LOG_READ',     'Read access to audit and compliance logs',                                      'a0000000-0000-0000-0000-000000000003', 'audit:read'),
    ('c0000000-0000-0000-0000-000000000009', 'USER_MGMT',          'User management — create and modify accounts',                                  'a0000000-0000-0000-0000-000000000003', 'admin:users'),
    ('c0000000-0000-0000-0000-000000000010', 'SYSTEM_CONFIG',      'System configuration and settings management',                                  'a0000000-0000-0000-0000-000000000003', 'admin:config'),
    ('c0000000-0000-0000-0000-000000000011', 'REPORT_VIEW',        'View standard business reports',                                                'a0000000-0000-0000-0000-000000000003', 'reports:view'),
    ('c0000000-0000-0000-0000-000000000012', 'REPORT_EXPORT',      'Export reports to external formats',                                            'a0000000-0000-0000-0000-000000000003', 'reports:export'),
    ('c0000000-0000-0000-0000-000000000013', 'ENT_OUTLOOK_ACCESS', 'Access to Outlook email via Active Directory group membership',                 'a0000000-0000-0000-0000-000000000002', 'CN=Outlook-Users,OU=Groups,DC=meridian,DC=ag'),
    ('c0000000-0000-0000-0000-000000000014', 'ENT_VPN_ACCESS',     'Remote VPN network access via Active Directory group',                          'a0000000-0000-0000-0000-000000000002', 'CN=VPN-Users,OU=Groups,DC=meridian,DC=ag'),
    ('c0000000-0000-0000-0000-000000000015', 'ENT_FINANCE_READ',   'Finance system read access — view transactions and reports',                    'a0000000-0000-0000-0000-000000000003', 'finance:read:standard'),
    ('c0000000-0000-0000-0000-000000000016', 'ENT_FINANCE_WRITE',  'Finance system write access — post and approve transactions',                   'a0000000-0000-0000-0000-000000000003', 'finance:write:standard'),
    ('c0000000-0000-0000-0000-000000000017', 'ENT_REPORTING_BASIC','Basic financial reporting — standard business reports',                         'a0000000-0000-0000-0000-000000000003', 'reports:finance:basic'),
    ('c0000000-0000-0000-0000-000000000018', 'ENT_BUILDING_ACCESS','Physical badge access — office building entry system',                          'a0000000-0000-0000-0000-000000000002', 'CN=Building-Access,OU=Groups,DC=meridian,DC=ag'),
    ('c0000000-0000-0000-0000-000000000019', 'ENT_HELPDESK_ACCESS','Helpdesk ticket system — view and create support tickets',                      'a0000000-0000-0000-0000-000000000003', 'helpdesk:access'),
    ('c0000000-0000-0000-0000-000000000020', 'ENT_OUTLOOK_PREMIUM','Outlook 365 premium access for location heads and executives — AD group membership required', 'a0000000-0000-0000-0000-000000000002', 'CN=Outlook-Managers,OU=Groups,DC=meridian,DC=ag');

INSERT INTO role_entitlements (role_id, entitlement_id) VALUES
    ('b0000000-0000-0000-0000-000000000001', 'c0000000-0000-0000-0000-000000000001'),
    ('b0000000-0000-0000-0000-000000000001', 'c0000000-0000-0000-0000-000000000011'),
    ('b0000000-0000-0000-0000-000000000002', 'c0000000-0000-0000-0000-000000000001'),
    ('b0000000-0000-0000-0000-000000000002', 'c0000000-0000-0000-0000-000000000005'),
    ('b0000000-0000-0000-0000-000000000002', 'c0000000-0000-0000-0000-000000000011'),
    ('b0000000-0000-0000-0000-000000000002', 'c0000000-0000-0000-0000-000000000012'),
    ('b0000000-0000-0000-0000-000000000003', 'c0000000-0000-0000-0000-000000000001'),
    ('b0000000-0000-0000-0000-000000000003', 'c0000000-0000-0000-0000-000000000009'),
    ('b0000000-0000-0000-0000-000000000003', 'c0000000-0000-0000-0000-000000000010'),
    ('b0000000-0000-0000-0000-000000000003', 'c0000000-0000-0000-0000-000000000008'),
    ('b0000000-0000-0000-0000-000000000004', 'c0000000-0000-0000-0000-000000000001'),
    ('b0000000-0000-0000-0000-000000000004', 'c0000000-0000-0000-0000-000000000005'),
    ('b0000000-0000-0000-0000-000000000004', 'c0000000-0000-0000-0000-000000000006'),
    ('b0000000-0000-0000-0000-000000000004', 'c0000000-0000-0000-0000-000000000002'),
    ('b0000000-0000-0000-0000-000000000005', 'c0000000-0000-0000-0000-000000000001'),
    ('b0000000-0000-0000-0000-000000000005', 'c0000000-0000-0000-0000-000000000011'),
    ('b0000000-0000-0000-0000-000000000006', 'c0000000-0000-0000-0000-000000000001'),
    ('b0000000-0000-0000-0000-000000000006', 'c0000000-0000-0000-0000-000000000003'),
    ('b0000000-0000-0000-0000-000000000006', 'c0000000-0000-0000-0000-000000000004'),
    ('b0000000-0000-0000-0000-000000000006', 'c0000000-0000-0000-0000-000000000012'),
    ('b0000000-0000-0000-0000-000000000007', 'c0000000-0000-0000-0000-000000000001'),
    ('b0000000-0000-0000-0000-000000000007', 'c0000000-0000-0000-0000-000000000007'),
    ('b0000000-0000-0000-0000-000000000008', 'c0000000-0000-0000-0000-000000000001'),
    ('b0000000-0000-0000-0000-000000000008', 'c0000000-0000-0000-0000-000000000008'),
    ('b0000000-0000-0000-0000-000000000008', 'c0000000-0000-0000-0000-000000000011'),
    ('b0000000-0000-0000-0000-000000000008', 'c0000000-0000-0000-0000-000000000012'),
    ('b0000000-0000-0000-0000-000000000009', 'c0000000-0000-0000-0000-000000000013'),
    ('b0000000-0000-0000-0000-000000000009', 'c0000000-0000-0000-0000-000000000011'),
    ('b0000000-0000-0000-0000-000000000010', 'c0000000-0000-0000-0000-000000000014'),
    ('b0000000-0000-0000-0000-000000000011', 'c0000000-0000-0000-0000-000000000019'),
    ('b0000000-0000-0000-0000-000000000018', 'c0000000-0000-0000-0000-000000000020'),
    ('b0000000-0000-0000-0000-000000000012', 'c0000000-0000-0000-0000-000000000015'),
    ('b0000000-0000-0000-0000-000000000012', 'c0000000-0000-0000-0000-000000000016'),
    ('b0000000-0000-0000-0000-000000000012', 'c0000000-0000-0000-0000-000000000017'),
    ('b0000000-0000-0000-0000-000000000013', 'c0000000-0000-0000-0000-000000000015'),
    ('b0000000-0000-0000-0000-000000000013', 'c0000000-0000-0000-0000-000000000016'),
    ('b0000000-0000-0000-0000-000000000013', 'c0000000-0000-0000-0000-000000000017'),
    ('b0000000-0000-0000-0000-000000000014', 'c0000000-0000-0000-0000-000000000015'),
    ('b0000000-0000-0000-0000-000000000014', 'c0000000-0000-0000-0000-000000000016'),
    ('b0000000-0000-0000-0000-000000000014', 'c0000000-0000-0000-0000-000000000017'),
    ('b0000000-0000-0000-0000-000000000015', 'c0000000-0000-0000-0000-000000000018'),
    ('b0000000-0000-0000-0000-000000000016', 'c0000000-0000-0000-0000-000000000018'),
    ('b0000000-0000-0000-0000-000000000017', 'c0000000-0000-0000-0000-000000000018');

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000001', 'sarah.mueller',  'sarah.mueller@meridian.ag',  'EMP-001', 'Sarah',  'Mueller',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'HR',  NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000002', 'thomas.becker',  'thomas.becker@meridian.ag',  'EMP-002', 'Thomas', 'Becker',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'HR',  NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000003', 'anna.schneider', 'anna.schneider@meridian.ag', 'EMP-003', 'Anna',   'Schneider','ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'HR',  NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000004', 'peter.hoffmann', 'peter.hoffmann@meridian.ag', 'EMP-004', 'Peter',  'Hoffmann', 'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'HR',  NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000024', 'angela.roth',    'angela.roth@meridian.ag',    'EMP-024', 'Angela', 'Roth',     'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'HR',  NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000028', 'ursula.frank',   'ursula.frank@meridian.ag',   'EMP-028', 'Ursula', 'Frank',    'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'HR',  NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000034', 'heike.kunze',    'heike.kunze@meridian.ag',    'EMP-034', 'Heike',  'Kunze',    'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'HR',  NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000042', 'birgit.paul',    'birgit.paul@meridian.ag',    'EMP-042', 'Birgit', 'Paul',     'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'HR',  NULL, FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000021', 'dieter.vogel',   'dieter.vogel@meridian.ag',   'EMP-021', 'Dieter',    'Vogel',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'Management', NULL, FALSE, TRUE),
('d0000000-0000-0000-0000-000000000022', 'monika.henning', 'monika.henning@meridian.ag', 'EMP-022', 'Monika',    'Henning', 'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'Management', NULL, TRUE,  FALSE),
('d0000000-0000-0000-0000-000000000023', 'christian.pohl', 'christian.pohl@meridian.ag', 'EMP-023', 'Christian', 'Pohl',    'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'Management', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000038', 'erika.arnold',   'erika.arnold@meridian.ag',   'EMP-038', 'Erika',     'Arnold',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'Management', NULL, FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000005', 'max.weber',      'max.weber@meridian.ag',      'EMP-005', 'Max',   'Weber',    'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'IT', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000006', 'lisa.fischer',   'lisa.fischer@meridian.ag',   'EMP-006', 'Lisa',  'Fischer',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'IT', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000039', 'ralf.pfeiffer',  'ralf.pfeiffer@meridian.ag',  'EMP-039', 'Ralf',  'Pfeiffer', 'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'IT', NULL, FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000026', 'petra.gunther',  'petra.gunther@meridian.ag',  'EMP-026', 'Petra', 'Gunther',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'Finance', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000030', 'ute.lorenz',     'ute.lorenz@meridian.ag',     'EMP-030', 'Ute',   'Lorenz',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'Finance', NULL, FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000010', 'karin.braun',      'karin.braun@meridian.ag',      'EMP-010', 'Karin',  'Braun',      'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000011', 'stefan.zimmermann','stefan.zimmermann@meridian.ag', 'EMP-011', 'Stefan', 'Zimmermann', 'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000012', 'claudia.schwarz',  'claudia.schwarz@meridian.ag',  'EMP-012', 'Claudia','Schwarz',    'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000013', 'michael.krause',   'michael.krause@meridian.ag',   'EMP-013', 'Michael','Krause',     'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000014', 'sabine.wolf',      'sabine.wolf@meridian.ag',      'EMP-014', 'Sabine', 'Wolf',       'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000036', 'renate.gross',     'renate.gross@meridian.ag',     'EMP-036', 'Renate', 'Gross',      'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000040', 'sigrid.winter',    'sigrid.winter@meridian.ag',    'EMP-040', 'Sigrid', 'Winter',     'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance', NULL, FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000007', 'jan.meyer',    'jan.meyer@meridian.ag',    'EMP-007', 'Jan',    'Meyer',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'IT', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000008', 'nina.schulz',  'nina.schulz@meridian.ag',  'EMP-008', 'Nina',   'Schulz', 'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'IT', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000009', 'oliver.wagner','oliver.wagner@meridian.ag','EMP-009', 'Oliver', 'Wagner', 'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'IT', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000025', 'bernd.engel',  'bernd.engel@meridian.ag',  'EMP-025', 'Bernd',  'Engel',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'IT', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000044', 'ilse.otto',    'ilse.otto@meridian.ag',    'EMP-044', 'Ilse',   'Otto',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'IT', NULL, FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000031', 'gerhard.schmitt','gerhard.schmitt@meridian.ag','EMP-031', 'Gerhard','Schmitt','ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Compliance', NULL, TRUE,  FALSE),
('d0000000-0000-0000-0000-000000000032', 'inga.simon',     'inga.simon@meridian.ag',    'EMP-032', 'Inga',   'Simon',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Compliance', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000043', 'werner.jung',    'werner.jung@meridian.ag',   'EMP-043', 'Werner', 'Jung',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Compliance', NULL, FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000015', 'felix.richter',  'felix.richter@meridian.ag',  'EMP-015', 'Felix',    'Richter',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, TRUE,  FALSE),
('d0000000-0000-0000-0000-000000000016', 'julia.klein',    'julia.klein@meridian.ag',    'EMP-016', 'Julia',    'Klein',    'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000017', 'markus.neumann', 'markus.neumann@meridian.ag', 'EMP-017', 'Markus',   'Neumann',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000018', 'laura.lange',    'laura.lange@meridian.ag',    'EMP-018', 'Laura',    'Lange',    'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000019', 'tobias.haas',    'tobias.haas@meridian.ag',    'EMP-019', 'Tobias',   'Haas',     'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000020', 'sandra.fritz',   'sandra.fritz@meridian.ag',   'EMP-020', 'Sandra',   'Fritz',    'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000027', 'hans.seidel',    'hans.seidel@meridian.ag',    'EMP-027', 'Hans',     'Seidel',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000033', 'martin.busch',   'martin.busch@meridian.ag',   'EMP-033', 'Martin',   'Busch',    'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000037', 'hubert.schwab',  'hubert.schwab@meridian.ag',  'EMP-037', 'Hubert',   'Schwab',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000041', 'norbert.bohn',   'norbert.bohn@meridian.ag',   'EMP-041', 'Norbert',  'Bohn',     'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000045', 'horst.bergmann', 'horst.bergmann@meridian.ag', 'EMP-045', 'Horst',    'Bergmann', 'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000029', 'detlef.bauer',   'detlef.bauer@meridian.ag',   'EMP-029', 'Detlef',   'Bauer',    'ACTIVE',   'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'IT',          NULL,         FALSE, FALSE),
('d0000000-0000-0000-0000-000000000035', 'waldemar.stein', 'waldemar.stein@meridian.ag', 'EMP-035', 'Waldemar', 'Stein',    'ACTIVE',   'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'IT',          NULL,         FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000046', 'ralph.sommer',   'ralph.sommer@meridian.ag',   'EMP-046', 'Ralph',    'Sommer',   'INACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'IT',          NULL,         FALSE, FALSE),
('d0000000-0000-0000-0000-000000000047', 'gabi.ernst',     'gabi.ernst@meridian.ag',     'EMP-047', 'Gabi',     'Ernst',    'INACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance',     NULL,         FALSE, FALSE),
('d0000000-0000-0000-0000-000000000048', 'franz.kiefer',   'franz.kiefer@meridian.ag',   'EMP-048', 'Franz',    'Kiefer',   'LOCKED',   'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL,         FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000103', 'a.schneider', 'a.schneider@meridian.ag',      'EMP-003', 'A.', 'Schneider', 'ACTIVE', 'ACTIVE_DIRECTORY', 'f0000000-0000-0000-0000-000000000001', 'HR',          NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000112', 'c.schwarz',   'c.schwarz@corp.meridian.ag',   'EMP-012', 'C.', 'Schwarz',   'ACTIVE', 'ACTIVE_DIRECTORY', 'f0000000-0000-0000-0000-000000000002', 'Finance',     NULL, FALSE, FALSE),
('d0000000-0000-0000-0000-000000000127', 'h.seidel',    'h.seidel@meridian.ag',         'EMP-027', 'H.', 'Seidel',    'ACTIVE', 'ACTIVE_DIRECTORY', 'f0000000-0000-0000-0000-000000000003', 'Engineering', NULL, FALSE, FALSE);

INSERT INTO users (id, username, email, employee_id, first_name, last_name, status, source_system, location_id, department, exit_date, is_location_head, is_ceo) VALUES
('d0000000-0000-0000-0000-000000000051', 'tgruber',  't.gruber@meridian.ag',  'EMP-061', 'Tobias', 'Gruber',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance',    '2024-11-15', FALSE, FALSE),
('d0000000-0000-0000-0000-000000000052', 'jkramer',  'j.kramer@meridian.ag',  'EMP-062', 'Josef',  'Kramer',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'IT',         '2024-10-01', FALSE, FALSE),
('d0000000-0000-0000-0000-000000000053', 'rpeter',   'r.peter@meridian.ag',   'EMP-063', 'Roland', 'Peter',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000003', 'Management', '2024-09-15', FALSE, FALSE),
('d0000000-0000-0000-0000-000000000054', 'mhofer',   'm.hofer@meridian.ag',   'EMP-064', 'Markus', 'Hofer',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance',    NULL,         FALSE, FALSE),
('d0000000-0000-0000-0000-000000000055', 'lmayr',    'l.mayr@meridian.ag',    'EMP-065', 'Luisa',  'Mayr',    'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance',    NULL,         FALSE, FALSE),
('d0000000-0000-0000-0000-000000000056', 'abauer',   'a.bauer@meridian.ag',   'EMP-066', 'Anna',   'Bauer',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'Engineering',NULL,         FALSE, FALSE),
('d0000000-0000-0000-0000-000000000057', 'k.berger', 'k.berger@meridian.ag',  'EMP-067', 'Klaus',  'Berger',  'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000001', 'IT',         NULL,         FALSE, FALSE),
('d0000000-0000-0000-0000-000000000058', 'p.novak',  'p.novak@meridian.ag',   'EMP-068', 'Pavel',  'Novak',   'ACTIVE', 'HR_SYSTEM', 'f0000000-0000-0000-0000-000000000002', 'Finance',    NULL,         FALSE, FALSE);

INSERT INTO accounts (id, username, user_id, application_id, status, source_system, external_id, last_aggregated) VALUES
    ('e0000000-0000-0000-0000-000000000001', 'sarah.mueller',    'd0000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Sarah Mueller,OU=Users,DC=meridian,DC=ag',       now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000002', 'thomas.becker',    'd0000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Thomas Becker,OU=Users,DC=meridian,DC=ag',       now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000003', 'anna.schneider',   'd0000000-0000-0000-0000-000000000003', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Anna Schneider,OU=Users,DC=meridian,DC=ag',      now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000004', 'peter.hoffmann',   'd0000000-0000-0000-0000-000000000004', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Peter Hoffmann,OU=Users,DC=meridian,DC=ag',      now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000005', 'max.weber',        'd0000000-0000-0000-0000-000000000005', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Max Weber,OU=Users,DC=meridian,DC=ag',           now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000006', 'lisa.fischer',     'd0000000-0000-0000-0000-000000000006', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Lisa Fischer,OU=Users,DC=meridian,DC=ag',        now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000007', 'jan.meyer',        'd0000000-0000-0000-0000-000000000007', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Jan Meyer,OU=Users,DC=meridian,DC=ag',           now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000008', 'nina.schulz',      'd0000000-0000-0000-0000-000000000008', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Nina Schulz,OU=Users,DC=meridian,DC=ag',         now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000009', 'oliver.wagner',    'd0000000-0000-0000-0000-000000000009', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Oliver Wagner,OU=Users,DC=meridian,DC=ag',       now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000010', 'karin.braun',      'd0000000-0000-0000-0000-000000000010', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Karin Braun,OU=Users,DC=meridian,DC=ag',         now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000011', 'stefan.zimmermann','d0000000-0000-0000-0000-000000000011', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Stefan Zimmermann,OU=Users,DC=meridian,DC=ag',   now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000012', 'claudia.schwarz',  'd0000000-0000-0000-0000-000000000012', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Claudia Schwarz,OU=Users,DC=meridian,DC=ag',     now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000013', 'michael.krause',   'd0000000-0000-0000-0000-000000000013', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Michael Krause,OU=Users,DC=meridian,DC=ag',      now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000014', 'sabine.wolf',      'd0000000-0000-0000-0000-000000000014', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Sabine Wolf,OU=Users,DC=meridian,DC=ag',         now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000015', 'felix.richter',    'd0000000-0000-0000-0000-000000000015', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Felix Richter,OU=Users,DC=meridian,DC=ag',       now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000016', 'julia.klein',      'd0000000-0000-0000-0000-000000000016', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Julia Klein,OU=Users,DC=meridian,DC=ag',         now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000017', 'markus.neumann',   'd0000000-0000-0000-0000-000000000017', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Markus Neumann,OU=Users,DC=meridian,DC=ag',      now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000018', 'laura.lange',      'd0000000-0000-0000-0000-000000000018', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Laura Lange,OU=Users,DC=meridian,DC=ag',         now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000019', 'tobias.haas',      'd0000000-0000-0000-0000-000000000019', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Tobias Haas,OU=Users,DC=meridian,DC=ag',         now() - interval '3 days'),
    ('e0000000-0000-0000-0000-000000000020', 'sandra.fritz',     'd0000000-0000-0000-0000-000000000020', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Sandra Fritz,OU=Users,DC=meridian,DC=ag',        now() - interval '3 days');

INSERT INTO accounts (id, username, user_id, application_id, status, source_system, external_id, last_aggregated) VALUES
    ('e0000000-0000-0000-0001-000000000001', 'sarah.mueller', 'd0000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000003', 'ACTIVE', 'INTERNAL_APP', 'portal-10001', now() - interval '3 days'),
    ('e0000000-0000-0000-0001-000000000002', 'max.weber',     'd0000000-0000-0000-0000-000000000005', 'a0000000-0000-0000-0000-000000000003', 'ACTIVE', 'INTERNAL_APP', 'portal-10005', now() - interval '3 days'),
    ('e0000000-0000-0000-0001-000000000003', 'karin.braun',   'd0000000-0000-0000-0000-000000000010', 'a0000000-0000-0000-0000-000000000003', 'ACTIVE', 'INTERNAL_APP', 'portal-10010', now() - interval '3 days'),
    ('e0000000-0000-0000-0001-000000000004', 'felix.richter', 'd0000000-0000-0000-0000-000000000015', 'a0000000-0000-0000-0000-000000000003', 'ACTIVE', 'INTERNAL_APP', 'portal-10015', now() - interval '3 days'),
    ('e0000000-0000-0000-0001-000000000005', 'dieter.vogel',  'd0000000-0000-0000-0000-000000000021', 'a0000000-0000-0000-0000-000000000003', 'ACTIVE', 'INTERNAL_APP', 'portal-10021', now() - interval '3 days'),
    ('e0000000-0000-0000-0001-000000000006', 'ralph.sommer',  'd0000000-0000-0000-0000-000000000046', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Ralph Sommer,OU=Users,DC=meridian,DC=ag', now() - interval '3 days'),
    ('e0000000-0000-0000-0001-000000000007', 'gabi.ernst',    'd0000000-0000-0000-0000-000000000047', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Gabi Ernst,OU=Users,DC=meridian,DC=ag',   now() - interval '3 days');

INSERT INTO accounts (id, username, user_id, application_id, status, source_system, external_id, last_aggregated) VALUES
    ('e0000000-0000-0000-0002-000000000001', 'j.kowalski',    NULL, 'a0000000-0000-0000-0000-000000000002', 'ORPHANED', 'ACTIVE_DIRECTORY', 'CN=J. Kowalski,OU=Users,DC=meridian,DC=ag',   now() - interval '3 days'),
    ('e0000000-0000-0000-0002-000000000002', 'old.admin',     NULL, 'a0000000-0000-0000-0000-000000000002', 'ORPHANED', 'ACTIVE_DIRECTORY', 'CN=old.admin,OU=Users,DC=meridian,DC=ag',     now() - interval '3 days'),
    ('e0000000-0000-0000-0002-000000000003', 'svc.backup',    NULL, 'a0000000-0000-0000-0000-000000000003', 'ORPHANED', 'INTERNAL_APP',     'portal-svc-002',                              now() - interval '3 days'),
    ('e0000000-0000-0000-0002-000000000004', 'temp.user99',   NULL, 'a0000000-0000-0000-0000-000000000003', 'ORPHANED', 'INTERNAL_APP',     'portal-tmp-099',                              now() - interval '3 days'),
    ('e0000000-0000-0000-0002-000000000005', 'migration.svc', NULL, 'a0000000-0000-0000-0000-000000000002', 'ORPHANED', 'ACTIVE_DIRECTORY', 'CN=migration.svc,OU=Users,DC=meridian,DC=ag', now() - interval '3 days');

INSERT INTO accounts (id, username, user_id, application_id, status, source_system, external_id, last_aggregated) VALUES
    ('e0000000-0000-0000-0003-000000000001', 'tgruber', 'd0000000-0000-0000-0000-000000000051', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Tobias Gruber,OU=Users,DC=meridian,DC=ag', now() - interval '90 days'),
    ('e0000000-0000-0000-0003-000000000002', 'tgruber', 'd0000000-0000-0000-0000-000000000051', 'a0000000-0000-0000-0000-000000000003', 'ACTIVE', 'INTERNAL_APP',     'portal-10051',                               now() - interval '90 days'),
    ('e0000000-0000-0000-0003-000000000003', 'jkramer', 'd0000000-0000-0000-0000-000000000052', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Josef Kramer,OU=Users,DC=meridian,DC=ag',  now() - interval '90 days'),
    ('e0000000-0000-0000-0003-000000000004', 'rpeter',  'd0000000-0000-0000-0000-000000000053', 'a0000000-0000-0000-0000-000000000002', 'ACTIVE', 'ACTIVE_DIRECTORY', 'CN=Roland Peter,OU=Users,DC=meridian,DC=ag',  now() - interval '90 days');

INSERT INTO user_roles (user_id, role_id, assigned_at, assigned_by) VALUES
('d0000000-0000-0000-0000-000000000001', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000001', 'b0000000-0000-0000-0000-000000000004', now(), 'system'),
('d0000000-0000-0000-0000-000000000002', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000002', 'b0000000-0000-0000-0000-000000000004', now(), 'system'),
('d0000000-0000-0000-0000-000000000003', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000004', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),

('d0000000-0000-0000-0000-000000000005', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000005', 'b0000000-0000-0000-0000-000000000003', now(), 'system'),
('d0000000-0000-0000-0000-000000000006', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000006', 'b0000000-0000-0000-0000-000000000003', now(), 'system'),
('d0000000-0000-0000-0000-000000000007', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000007', 'b0000000-0000-0000-0000-000000000003', now(), 'system'),
('d0000000-0000-0000-0000-000000000008', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000009', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),

('d0000000-0000-0000-0000-000000000010', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000010', 'b0000000-0000-0000-0000-000000000006', now(), 'system'),
('d0000000-0000-0000-0000-000000000010', 'b0000000-0000-0000-0000-000000000013', now(), 'system'),
('d0000000-0000-0000-0000-000000000011', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000011', 'b0000000-0000-0000-0000-000000000006', now(), 'system'),
('d0000000-0000-0000-0000-000000000011', 'b0000000-0000-0000-0000-000000000013', now(), 'system'),
('d0000000-0000-0000-0000-000000000012', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000012', 'b0000000-0000-0000-0000-000000000006', now(), 'system'),
('d0000000-0000-0000-0000-000000000012', 'b0000000-0000-0000-0000-000000000013', now(), 'system'),
('d0000000-0000-0000-0000-000000000013', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000013', 'b0000000-0000-0000-0000-000000000006', now(), 'system'),
('d0000000-0000-0000-0000-000000000013', 'b0000000-0000-0000-0000-000000000013', now(), 'system'),
('d0000000-0000-0000-0000-000000000014', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000014', 'b0000000-0000-0000-0000-000000000006', now(), 'system'),
('d0000000-0000-0000-0000-000000000014', 'b0000000-0000-0000-0000-000000000013', now(), 'system'),

('d0000000-0000-0000-0000-000000000015', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000015', 'b0000000-0000-0000-0000-000000000007', now(), 'system'),
('d0000000-0000-0000-0000-000000000016', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000016', 'b0000000-0000-0000-0000-000000000007', now(), 'system'),
('d0000000-0000-0000-0000-000000000017', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000017', 'b0000000-0000-0000-0000-000000000007', now(), 'system'),
('d0000000-0000-0000-0000-000000000018', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000018', 'b0000000-0000-0000-0000-000000000007', now(), 'system'),
('d0000000-0000-0000-0000-000000000019', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000019', 'b0000000-0000-0000-0000-000000000007', now(), 'system'),
('d0000000-0000-0000-0000-000000000020', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000020', 'b0000000-0000-0000-0000-000000000007', now(), 'system'),

('d0000000-0000-0000-0000-000000000021', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000021', 'b0000000-0000-0000-0000-000000000002', now(), 'system'),
('d0000000-0000-0000-0000-000000000022', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000022', 'b0000000-0000-0000-0000-000000000002', now(), 'system'),
('d0000000-0000-0000-0000-000000000023', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000023', 'b0000000-0000-0000-0000-000000000002', now(), 'system'),

('d0000000-0000-0000-0000-000000000024', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000025', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000026', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000027', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000028', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000029', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),
('d0000000-0000-0000-0000-000000000030', 'b0000000-0000-0000-0000-000000000001', now(), 'system'),

('d0000000-0000-0000-0000-000000000031', 'b0000000-0000-0000-0000-000000000005', now(), 'system'),
('d0000000-0000-0000-0000-000000000031', 'b0000000-0000-0000-0000-000000000008', now(), 'system'),
('d0000000-0000-0000-0000-000000000032', 'b0000000-0000-0000-0000-000000000005', now(), 'system'),
('d0000000-0000-0000-0000-000000000032', 'b0000000-0000-0000-0000-000000000008', now(), 'system'),

('d0000000-0000-0000-0000-000000000011', 'b0000000-0000-0000-0000-000000000003', now(), 'system'),
('d0000000-0000-0000-0000-000000000005', 'b0000000-0000-0000-0000-000000000006', now(), 'system'),

('d0000000-0000-0000-0000-000000000026', 'b0000000-0000-0000-0000-000000000012', now(), 'system'),
('d0000000-0000-0000-0000-000000000030', 'b0000000-0000-0000-0000-000000000012', now(), 'system'),

('d0000000-0000-0000-0000-000000000001', 'b0000000-0000-0000-0000-000000000015', now(), 'system'),
('d0000000-0000-0000-0000-000000000005', 'b0000000-0000-0000-0000-000000000015', now(), 'system'),
('d0000000-0000-0000-0000-000000000021', 'b0000000-0000-0000-0000-000000000015', now(), 'system'),
('d0000000-0000-0000-0000-000000000022', 'b0000000-0000-0000-0000-000000000015', now(), 'system'),
('d0000000-0000-0000-0000-000000000010', 'b0000000-0000-0000-0000-000000000016', now(), 'system'),
('d0000000-0000-0000-0000-000000000011', 'b0000000-0000-0000-0000-000000000016', now(), 'system'),
('d0000000-0000-0000-0000-000000000007', 'b0000000-0000-0000-0000-000000000016', now(), 'system'),
('d0000000-0000-0000-0000-000000000008', 'b0000000-0000-0000-0000-000000000016', now(), 'system'),

('d0000000-0000-0000-0000-000000000005', 'b0000000-0000-0000-0000-000000000010', now(), 'system'),
('d0000000-0000-0000-0000-000000000006', 'b0000000-0000-0000-0000-000000000010', now(), 'system'),
('d0000000-0000-0000-0000-000000000007', 'b0000000-0000-0000-0000-000000000010', now(), 'system'),
('d0000000-0000-0000-0000-000000000039', 'b0000000-0000-0000-0000-000000000010', now(), 'system'),
('d0000000-0000-0000-0000-000000000027', 'b0000000-0000-0000-0000-000000000010', now(), 'system'),

('d0000000-0000-0000-0000-000000000022', 'b0000000-0000-0000-0000-000000000018', now(), 'system'),
('d0000000-0000-0000-0000-000000000015', 'b0000000-0000-0000-0000-000000000018', now(), 'system'),
('d0000000-0000-0000-0000-000000000021', 'b0000000-0000-0000-0000-000000000018', now(), 'system'),

('d0000000-0000-0000-0000-000000000051', 'b0000000-0000-0000-0000-000000000009', now(), 'system'),
('d0000000-0000-0000-0000-000000000051', 'b0000000-0000-0000-0000-000000000013', now(), 'system'),
('d0000000-0000-0000-0000-000000000052', 'b0000000-0000-0000-0000-000000000009', now(), 'system'),
('d0000000-0000-0000-0000-000000000053', 'b0000000-0000-0000-0000-000000000009', now(), 'system'),
('d0000000-0000-0000-0000-000000000054', 'b0000000-0000-0000-0000-000000000009', now(), 'system'),
('d0000000-0000-0000-0000-000000000054', 'b0000000-0000-0000-0000-000000000012', now(), 'system'),
('d0000000-0000-0000-0000-000000000055', 'b0000000-0000-0000-0000-000000000009', now(), 'system'),
('d0000000-0000-0000-0000-000000000055', 'b0000000-0000-0000-0000-000000000013', now(), 'system'),
('d0000000-0000-0000-0000-000000000055', 'b0000000-0000-0000-0000-000000000011', now(), 'system'),
('d0000000-0000-0000-0000-000000000056', 'b0000000-0000-0000-0000-000000000009', now(), 'system'),
('d0000000-0000-0000-0000-000000000057', 'b0000000-0000-0000-0000-000000000009', now(), 'system'),
('d0000000-0000-0000-0000-000000000057', 'b0000000-0000-0000-0000-000000000015', now(), 'system');

INSERT INTO sod_rules (id, role_id_a, role_id_b, description) VALUES
    ('20000000-0000-0000-0000-000000000001',
     'b0000000-0000-0000-0000-000000000013',
     'b0000000-0000-0000-0000-000000000011',
     'Finance roles must not hold helpdesk ticket access — financial transactions could be manipulated through self-raised IT tickets (SoD conflict: FINANCE_GRAZ x HELPDESK_TICKET)');

INSERT INTO connectivity_checks (id, user_id, service_name, status, message, last_checked) VALUES
    ('cc000000-0000-0000-0000-000000000001',
     'd0000000-0000-0000-0000-000000000056',
     'EMAIL', 'GREEN',
     'AD group membership confirmed: uid=abauer found in CN=Outlook-Users,OU=Groups,DC=meridian,DC=ag',
     now() - interval '1 day'),
    ('cc000000-0000-0000-0000-000000000002',
     'd0000000-0000-0000-0000-000000000056',
     'VPN', 'GREEN',
     'VPN access confirmed: uid=abauer is a member of CN=VPN-Users,OU=Groups,DC=meridian,DC=ag',
     now() - interval '18 days'),
    ('cc000000-0000-0000-0000-000000000003',
     'd0000000-0000-0000-0000-000000000005',
     'EMAIL', 'GREEN',
     'AD group membership confirmed: uid=max.weber found in CN=Outlook-Users,OU=Groups,DC=meridian,DC=ag',
     now() - interval '18 days'),
    ('cc000000-0000-0000-0000-000000000004',
     'd0000000-0000-0000-0000-000000000010',
     'EMAIL', 'GREEN',
     'AD group membership confirmed: uid=karin.braun found in CN=Outlook-Users,OU=Groups,DC=meridian,DC=ag',
     now() - interval '18 days'),
    ('cc000000-0000-0000-0000-000000000006',
     'd0000000-0000-0000-0000-000000000022',
     'EMAIL', 'GREEN',
     'AD group membership confirmed: uid=monika.henning found in CN=Outlook-Managers,OU=Groups,DC=meridian,DC=ag',
     now() - interval '18 days'),
    ('cc000000-0000-0000-0000-000000000005',
     'd0000000-0000-0000-0000-000000000031',
     'EMAIL', 'RED',
     'AD group membership check failed: uid=gerhard.schmitt not found in CN=Outlook-Users,OU=Groups,DC=meridian,DC=ag',
     now() - interval '1 day');

INSERT INTO system_logs (id, event_time, level, source_class, message) VALUES
    ('00000000-0000-0000-0000-000000000004',
     now() - interval '1 day', 'INFO',
     'com.meridian.iga.connector.HrJdbcConnector',
     'Starting HR system aggregation run — connector: HR_JDBC_CONNECTOR'),

    ('00000000-0000-0000-0000-000000000005',
     now() - interval '19 days', 'INFO',
     'com.meridian.iga.service.RoleAssignmentService',
     'Role EMPLOYEE_BASE assigned to userId=d0000000-0000-0000-0000-000000000055 by system'),

    ('00000000-0000-0000-0000-000000000006',
     now() - interval '19 days' + interval '1 minute', 'INFO',
     'com.meridian.iga.service.RoleAssignmentService',
     'Role FINANCE_GRAZ assigned to userId=d0000000-0000-0000-0000-000000000055 by system'),

    ('00000000-0000-0000-0000-000000000007',
     now() - interval '18 days', 'INFO',
     'com.meridian.iga.service.LeaverService',
     'Leaver processing job started — checking 54 users for pending exit-date deactivations'),

    ('00000000-0000-0000-0000-000000000008',
     now() - interval '18 days' + interval '1 second', 'INFO',
     'com.meridian.iga.service.LeaverService',
     'Leaver check complete — 0 accounts deactivated, 0 access revocations triggered');

INSERT INTO system_logs (id, event_time, level, source_class, message) VALUES
    ('00000000-0000-0000-0000-000000000001',
     now() - interval '18 days' + interval '1 hour', 'ERROR',
     'com.meridian.iga.service.LeaverService',
     E'AccountDeactivationSkipped: exitDate validation returned false for userId=d0000000-0000-0000-0000-000000000051\n'
     'Expected: account deactivation triggered when exitDate <= today\n'
     'Actual:   condition evaluated to false — exitDate check inverted, past exit dates not caught\n'
     'Impact:   user tgruber retains active access after employment end date'),

    ('00000000-0000-0000-0000-000000000002',
     now() - interval '1 day' + interval '5 minutes', 'WARN',
     'com.meridian.iga.connector.HrJdbcConnector',
     E'DataSourceConnectionFailed: could not acquire connection from pool\n'
     'url=jdbc:postgresql://target-hr-db:5432/wrong_schema_name\n'
     'Cause: FATAL: database "wrong_schema_name" does not exist\n'
     'Result: aggregation job aborted — IGA data may be stale'),

    ('00000000-0000-0000-0000-000000000003',
     now() - interval '19 days' + interval '3 hours', 'ERROR',
     'com.meridian.iga.service.RoleAssignmentService',
     E'RoleAssigned without SoDCheck: userId=d0000000-0000-0000-0000-000000000055 roleId=HELPDESK_TICKET\n'
     'Warning: sod_rules table was not consulted during this assignment\n'
     'User lmayr now holds FINANCE_GRAZ + HELPDESK_TICKET — this combination is a registered SoD violation'),

    ('00000000-0000-0000-0000-000000000009',
     now() - interval '7 days', 'ERROR',
     'com.meridian.iga.service.LeaverService',
     E'AccountDeprovisioningSkipped: leaver processing completed but target system accounts were not disabled\n'
     'Roles revoked:    YES — revokeAllRoles() executed for all detected leavers\n'
     'Accounts disabled: NO — LeaverService has no account deprovisioning step\n'
     'Accounts still ACTIVE after leaver run:\n'
     '  tgruber  → ACTIVE_DIRECTORY, INTERNAL_APP\n'
     '  jkramer  → ACTIVE_DIRECTORY\n'
     '  rpeter   → ACTIVE_DIRECTORY\n'
     'Compliance gap: terminated employees retain login credentials in connected target systems');

INSERT INTO assessment_tickets (ticket_number, display_name, encrypted_payload) VALUES
('INC-4471', 'Task 01', 'LH/BZhusd2qshXNNeALPk2IYmdNtjAbyhky5M3xC3BYRWJDgc+7oNlV1PNpU0NOwlGhNOr1ycBNObAWYm8YH3KHLLXsv7UDRJWPYBuzscggn5piMq/9R31RJVv8SxVCvTF7PHbBGGF8UliHiFMdieygjU87lnX2gHZSA04nmrW2F/9lpPvlWs6pxJprJOUd4LrbbrP9Rejb+vl54sWMyHA6wOGVd45RZwMHunclfOqMXLbykNss1k6YmUsoXZ658W3/pnY7Vrte7h/Ba05e2sVFqGRs4NSKpPLOwB0sPHcBUdgyDBWB5smEGRob4cUKhpiJusLFT6jWa/TMdDL5YoYDGyvcyEwjojnhSV50woafsjOfMSdHxRofWI26EHPXCraqX77tNaAsZoaEWXRfqHdcnq/kk6eFiAOJuJhnPDM6BVgz79daHAEOGHmXMMJsC/X2mcqkUICZDiF3HnagKmZ34qWOusp/OXjEQLqIJcnVfNvDqW553LrtQZGJXwP3ZzYORD3WueAISWE2jKJOsaQG8+VlVL8JEGL4hdwPH9fnvnQryEd5h3e5qAMQBo6XFsQpGJRA='),
('ESC-3382', 'Task 02', 'dcSI20oFWkhXIjpZucssqEiNYf+Z7u760knVZbdH+S1Se2AAl+uwU7K2DqXVQcpue++uUN+2bCgpAMrDVltUDmhuOX00xG5itLWQJ1b9vuS50ucjS+8ZhgwmNEElWe7//epmI9R2qyf/tMMW5poqfzruAuz1IfM8I08FuiuOT1/ynKNimpBN8H9NAsEuxC9JZaBLyZssgMClvJMHmeYHfEhiodvbVNg5nRi3SzunTROPyLp27G37XgK9wk7BVTOOLDY2RPJpyBet+aRBI6s0Y2ygbWMYo2c2e1rAtBCui4AHf18fAPztFC/ptvs73ZU1+CeULKH+nVmPWPXgYf2t1SFjl/Il5aj8pB0qrq2iZ7T9O8zw7Ai8nI6KJALffb0x16Kw3y8m94VQwL3hozRE47f8DQh6lEFVsEQwnubbh8J7KeI4cKjzajlGgAbjqeXyfV3qnOuyFyLMwWV4rfH+rDeiawkJhJJU684UTrOV5Sc+hhKOo2F2VBiRFhEQhxytcUQSB9ITJjLvK0DfaTCHguvkpQiTPikFvOuYJCK41u96KwcAGkhQukCtc+3xMEyfXK/vglB0t4wlINRUpwdZH8gIkW52JraTLXtpzB6Z20zh49Lw/1VOmeS+AUo9NQ=='),
('CMP-7701', 'Task 03', '9dRO8Eiz24ZilC0tPrkPZYdKetNem1wyE/qhotjmmmrEjNFLjdYT1E0s0p22ktx9ZG90t1icgIerlS5Gegu6yY22n2JCT5JQ/rczoIgGZ4XmIh72gnj4ZRU8+YPZiOV37ApKI5EVgIsF0XVuBVQx7f+KX4dYPhiZhrD9Sz6h7Wr5dWX+w+I2WGcVIEY4A3diuU1IZg+YN3PYZLmGehEtykxRQsuVYZbo/vOZswi11zJMb0oSI5tB8tgHLKv0Bo8nBOvcwxBfo2XmsUDe8i7oih7ug9/z4hHD4dc7Dm+SfZ4wvWw6QrD1KkR9M7urJJJZnhbeAYcscwO8Hqxlo9NDjnmtcARfhtjc5L3Z1xGbay6YdLG5Dh8AIL5pq2qel0v7naIcytjPe73gP/DYHma1VJvgLZuu/k1sodYaAXp//7CNm10JxA34YLm/G2f+TIUPYEO3o9bBM/fEEF7q/Uef8xuAULvgd6/ChLYXk7fXwanrXIrQOhwa2hj7iq3ryy/P0etZ2DQ0d58I4K4kGIRulcHl2PnA4W4FhA79kwy/kllddmXMFpf2UF+5MPkblg4WXwKvCBna2S293vcmxsFIf1SecdHaya+L1pwX1mJjfCGDpXzPhImQl/D0qdSrUoCzUp/ht57kSP7Rn/w+iD2kCNwzM1L4mOZfp/A4jwXgvpAMMcSiCUeCTdQ2J7yIwVJ49Vlfpmus2QgitusSlbZxMCgezQ=='),
('CMP-7702', 'Task 04', 'gJErGEuFycDAkYGjpuNXecnAXdBoD8jPwFkvGdvsw2b04EFHnwSSO30RKpQGoziZntmZPZH5lGn+hzQS9EEJyXQpanm/xlANiHoXEsTpPM1iQFE2CgYjLZsyn+CIgOGTOXq73xEjMzalsLOOjVDMv6dZHL9dtXr9C0xPGW3hue9cYfP0sC9UXuhQJ/MWIlLyvLLtK7Jrn8tmC7IoBdZf1WbQibOSR62BjIVeejG3vn2mMHYy9SaRapGCCYxj5WAKgj6gDHd+0/UdBt2tJHinVoxqchCHEmUai8lwut9wcOJcrXlrb20aCQEe2So/mjWS2zubKvndPGTIzx3lVW6nBqB3kkW6VQL8LAZg0nTv+FhKihc3Jm2t5DiOoaZE/pbAb7IwT8AKuznyxbcPPsVMH/03z4fmo0twOjiS/Z3pEvmLQ66ZzFUM5lxTfeyfibEmipFyNaGX/fIEBTu1XuWBb7OyvzjEg3t/fVuPOK2w3imjY0CfZLoAzQN6Ps8oyB/FmArvwcn9NR+QRBpAn0dz5AzokwBVK1DZNcjD0ehh9weWhGWf7OnhuipepzXAoaMn6k9VvyCvUAUorVw8FlhbByWoBPaPa3DX5JoSK4m/eihHli9D3naQ6Zs4wDhpFbX3rSBkPAgdaCBlLO0SIATltrI4y2XUyiWOkg=='),
('TSK-8801', 'Task 05', 'O6JdbXS9gsCRA6Aeh5LBGhm1bj6gv8i8qlM1xM/iycYtz3GCZB8Nm4Xs6xR8uo681BZsEevXLz3O1yEa2Mk9wHZtnQ96DBQ2uFRR/MOVaNsARTyHaI18hXkNFRUVJA9GPnj0MtF0hR8wuXILCyiLv3HnBVrg5JFelnviGhyAWKdzJaSGzScji3UkbR1s2ij7otRZsmrdJwYX1IdrdpoOLsskSpEnk5n3mitQWtTvGV7CP7gwKwcfPfTT8VfwiIDJJEXIe0pPjdgo/pvYyQaLvLcaGHtMJ9nwGMd7TDh1vTYImLt8Q64RGVrCRI484q3sdnKvNz91Y3ZNxRVzpjzVzgP9aX4eHwlJ2EVDo8wQ234inQy9dnFNOFggw7qL16h8iCGfBNlEFo4MwovxKofCqgEKbUKp2o6OnWJmO5AP9kiu4l2SZgIqaMadahiXmOSIvBCq+5CUN6IpdYaFun36FZjne+Kr4kEkGHY80yGIWmRw8S3hZXzCs4RimUa5bC8Iu+dvzrUAIKCq463mBz0JWX4iK0U+LLKAddgMIqifgUMkZFRpDEoknOmt3amYTARcsGQFdDqgsk/esBMoWIpjPCbn3EoHZJxzretnhsq++kw3taxJXyH4/B0jvm5r//H7t3WAgzgmqLeeSDtq5pQLapuC+VzVdoppqQUC9k1EctH1mjhaRi/CH/q6Hx6eVW0rekrt'),
('CHG-6612', 'Task 06', 'ZbKh6/RIJwxHJQKs0GZh7qgh6CzDBn02dWqUjahnsXzkvpk6/sCLyAvQ3aw8HJOO5xd2ccE47EYo8GcK+zIldWc0QsvJF0qFXwkLEU7vyyG1uA1MmQ02z+f7ymHw0PIbH+QDHumkwYkn2yBiTtzfPtnLU5OyiUGgeodfx9XR2BQyP887VHVYUZsAPQKFT9d9ZCQABKt9Y3G4J6ehnP4PMNsxRpdaGfMJp7AFV8KRce1TKstsvVSspSOtNsT/6dy8VA8hh7ZjKuJO4wtxRKWKfJ7VCeRwX9GR0LH18tLPQYdF6clJanwX/6Rw0MGpaIFEVQUxvt+Wkgo52p8ym8/z+gKuBvJJJwS6zMdgOc80EQ1DPmTtxnegabpQ+tSV8TrzSJAYp6HII7kjfFdYsB/j/fuPmSFKKrvzP8J6IRlkQmmCSIajGwSW4X8tv7QNaoGt0LHaMJUaA0ena271Jd7tlpGIOjQaMdynZOPssJY2uT6k+MnFGALtNKraTBcpYLmuml6xmulrAtLHBrFM7V0UreZ7wOPLD65c/wmZyAEj5gQiEEN3jEq/kVjihiMhtehdTkTGcOv17vB1N3JyMrfR0qztwGw2+4Ibv4blgZR6RckL0ffAwC9tXQHOrskEvokZAIEDVsQ6bwqg1xFlOjaTh63fovDQE7oiqC+K2JEZKbvPFTipGGhtt9qz8fXB8LrA/6U+qQ8Xj6w1o7wzrPVTgRv5Ib2TkuFh6ZvfQIkOwf/8Et/LvA=='),
('CHG-6613', 'Task 07', '1zACEuf4cBOVQKW1KzXULuJv1oLSVJv17fqUPZCUbkw5YYzFiLyoQF4eN8wf3bjBOH6jGcqPXenEjaiySetT7LTsPB/zYoy2lzrL3AcUG060dWl+yClx0iBqkEGdi5MgMQL6dlF1c06UMNvx9NA2i9KkvmgbOccfz/Qyr+Ft8fGki5c3sFmkMcimfWw5JVUzzM6Kyeg2LSe8I4bTWjbs5jGD7plSX8aCgN8Va/mKzWXgWBDfEvpqoJAoRYdj6Ytkq6b96PXfx44IaCaOTEfBmAiF2qVsFOKfDrmAqV9YBHUoUrlT0TxUQBPFmNMgvXCkeuMTD7wnBdXLLlFMLNC3PBhWMI8haOCJJqHQ+unn61w2ab76lnpvAwv1/gv/bHCRUzYsqiSMRqgAw5ol9sxbrEDTYpsgUPTRbUzLvrrvboGK4+dTXPwuKqe4v9ZLICsVllmMf9ha5erxGWGzVlEwMpKHJnxRnPPD8HrF/0H23aR0nu8vLaEpok0cQq3IxakDThJj5fDZhk/9vElPv73wHrcn6bRtqyTqk1Na4fep2cFqlg9Xt8bv0jB45bkMKY2JOu5lFrhv7diqWGbfQ1tBPIeMMDF0dIhGntgYKHYl/OburHU4km34LlGWNvrlnkDZMPzm5w/3stknMDeNmnjUcLVXpscZZshedZyK8kTlZGlZTlQeWcQ4q0jGLgvJ8J6/WeqPI6wwjz1XbFLjGgGdN48B+RjIrhEXBXHHib97'),
('INC-5503', 'Task 08', '6KNZykgOWr7+4hfyWd4EpMEOyiWfrpkGLBQ3/gspc+7EJDFRBOS8e6QdQZ1sFELzQXTvtQm5EsTtmE1BeKQqM+UHut5VE641f7MKdDUwWRZkx4HqT/1ph4hUVXanmCQ75YSt6H69M6Dl+lmNMUPwO7R8vK5E6neMfoCvGVNX1m4pVeDYG3bGc5MscaBs3tNNMaQ/FY4Z7/jupSua/Paj2UpLVdi9Hh9A7e9GDwLqbntR9sZTeSlKbGkfWoGY8kNi78L6RUliTpHuWNbi5qVmsYZ6vYqqr8UfT8ebRUNz37+aSxOp4oVFsk+Zb7mnULoollSYhU8jRXskYC6lsfnzAsHy39pLpwuHVtbWhxaq61JeRqApITVoZQ2tVxZU/of2OxkaBbO0EXtXVPnY8JB5hF58Y6fsB6NCuu7dzklswi2DbX9EcZrL2HjbdmY2JWUpHEYFBsTEW8EM3S01pySGga7uLG8LzSl2J2PraMNkxNgXdXcf+n+Dsh29uuPzQfnz2DpGC90o5gm84B8IqK1l2HLXkQzcMX6OYuO+LBga0/6echjJbqhqk1XJ9NSOn8Xh53yARwivrsEYUWCiD7+fZLe+2QVB879qJkkPCPY+vkBoLkgRPlcGVDKe5ivWIn08iHQJCBCHoy6tgQoCz+yAepjQNnPubWs0jAalRyoD4C+AsNdFzx2Bu4pwNsO0ert1ZwGGwg=='),
('TSK-9901', 'Task 09', 'UasEK1fmjR0bGRYzHEq/04BUzEZuXH5jASdd3kY+Fj7Sh3LzTidxXVzmSSk1d/egsBoUpKYUbLfpwq6Zh6603PI6LBgalIYX0NWR0bsLeXo8ofuFgFSk+Z6r71i7M5joUz3Gcp3Fx7o9fRJ1HOp5kqCgU8nnMMg+eK4EHUvbfLrV8N1mZS93Ma1DYglpcd8Cu1cvKfce1kHsMnwzUSji3pPmW9hSztxLhMyB1zDpSrIDSS0ka391LGJk6qSCsKGWTJJUab5AqiH7NuMUXzI2C9O4HmOapsNHtouD4uDh4pGaaPV0413uHtJmEHuhBQHgYh3rElwfbRhE0/QxUgq6cRAd+2QpRFFOMTFIbaVmqKH5eT32wDjQ17o9FWvaMOre9TfY3bxUN06ux9cpfnmbbIsPPb6F310aBHPEKi1kziwyOBzwIRZuUOjEJaNvAucEx1JX0WfGUdhJDoHpgCjB0bEBflXnhvxGLPctzjRxBnMHfj+fyBCmaGjHi/SUnflIx8IblM5lAbNDTiXNRcwlWCF+opvDBQ1QPH9bloT4gvpPBINroNdNd/2+H59lax9q9qksa/V2fSCDy79GnEdkzYIUNGzFGR4YbHh+EsNwbPfVd4XSsusNjaPgoM192nY67PTNvCpmFyqpVSCz5RomZkc7I4Xo/q4O1bLwVni4eJxKs5AaZqk1FGbqbGCC7cThIA=='),
('INC-5504', 'Task 10', 'CV3EMXPN2MEdPEBbCbx4dlU6GyeQ01fS+MJeIDf161Vj8QvlAu75O6UOCA6EhZGvyeO8Qeb6dzG37D6zv3vX5eJ12P62hfgPDo0SQwGaloymy+pPxk1PIsZGqEdip0cihroCq/USlZBOwkz1zmXaFEDtDIKVMsMyhNfMqK9hfbb0FvtW3G4i31ZTYUrnB9Ne99U//zLdSelgvPuy7Df/jvNA0Gagrpd2UqwqT2I0+PbzyghMwqeNKY+wxN6b3bA9Ihy/Rxu+EN/KXgVX8qCbiIerXnyZ7fIGGI8YlY/HKKatyf6pjJx0p6iGkeqrI2BzitSVSApuoeXsizDK0ZeMqLqPNJY95JsampLg2hI1K0EeKsISlHLRjGyTI4c+uwnnA1Ff0e3FbjYxLRR4k9m5GNk0PXaMi7svsldM0l8cNLdSw7Ax/Ldes5pyB5gLSGtGOnXV28AJ93rzbwQzDhzBy4YwnZtVyU5a0C6dbfoqfp/xBU2oJ84zQlyn3L9owM+qVu8HpBYwBuy6YNnXqRYhS8zTssevkkMHUF/S0X9xY1Q5O14K1uy6yI6P7ZnT1KJVFLjxulo+8/1OkQ7VujY+p8FMYbndQco9Q+0GKuw3n15VZwXpi0Ne6kdDbCRgjE3URRiincoovzFZaqQkhcEgcHE0QGcylix+HS453qIFhydA1vgvKeo1P1GwX2XyluXxIeNOt3+Rs7vBbWlyNNe3/SZ4CAwh82o='),
('INC-4472', 'Task 11', 'QaTokRbWM3uwBWUGDQ2bBFG0jx4ww6tNN6StFEw9fvdcHl74tdCRPpFf4BxluP7K+aTmaHW1nnqDgjLZigM9USOWWddQP0cl/tgHbr+D0avQiIKZjZhc0JHWNw/srUPYrPrxtuntBjQX0e/+aoDymYLZL8FYaK4mBVxuspRiXQ415Bb3LCJgf+B/yRDwQ+dxqoJCyRhBSz3rI3qGFfgRP14ftukEaiq/PHDN1oRpTtBR08anLHLVzSjVaOmxDB47wvwfn8eIMKrX+akCgqAI5Gtn60zFlCdbEONbJuR6b2TgfIh3xW7VEVIJVKMB+yZms/KkKM89PBxqxFVmujQPzIknG+I8yBSTc4hcBuNuIzSkB6m0mIeBXfOmfCTsENCFXAwlhwn4AXGrOdM3b7aWHOdbfNelhE5URDuWhpGZOjSqp0P4WK3UsIV32IZhs7lcDSg/9uo7OvMrYCPUk0KZK+1Lji8BNdNrdUYxAjsC58v2xaD8HSah395Tqjuy7f+9T5zYq0EWclU0qPkjCcJCUPfkFjKXU3X/+V9JzmDNOZyNwyfkXnvUFjyAucpBXb/ptuZlmwtb8THdQoHgX7YiBgDLdyqcumrExtg4UQnEpaU='),
('TSK-8802', 'Task 12', 'zsvZFRZVGUKFwHPqdHsSWrU6Oy7GyW3v/SotMnPnuw8tpoZhWqFtTrqb+kEPWZQXQ4N2RGmoQagnFHU5QL5O6vPG9kFPcox/MLQc/7UHA0tjqvWC37UlBX9aSPq0DaTR/mFInde64SfcsBbMbjoTUD3Lhc14a7lV8AoBDG/Rfvd4CXacpcT/ZlYWWGRanrqenKH0j3HcEt3GSg1rzYryCXtxmRSZyO7E1wfvzgVy0SIkFT2nCrmmBx0I2+/E+ZrIV9cGjKUXUWe7Rcx1+NXyRjbZf9xp69/7u6GktqifQ89U0LqdOsvHCfopsmDNelKoGNpLEWS8zOlCDjiM3K/caw8mo3Ssxc4Hgl5D1g79+qxDDbriMSvXPY6A5qoTfGrdma2wej8zKYW21FPnmaMIA11ahu+beRt4p5w3S6vSI+ip6c+r/u2bcUhnpnDmp3kgNmyfKDd8Itivbi+6hCZXvr23eM00hBx76zjH0NhK13rnFkznqMt816un6IjGapNtp1WMcKpZArU6p9X6Js7qGKucKg8oOrtFmQ936yHkFsNshzbri1AreEQtOorXQIZHWKRosXKRWgNhl7jvSIZGTkgMVyR6NmyVUDYknB1Nt1/Jcas+mGOsO2wwug/ffW133d8BOpowZFRm');
