CREATE TABLE KLS_PERFILES (
    nombre VARCHAR2(50) PRIMARY KEY,
    perm_alimentos NUMBER(1) DEFAULT 0,
    perm_usuarios NUMBER(1) DEFAULT 0,
    perm_auditoria NUMBER(1) DEFAULT 0
);

INSERT INTO KLS_PERFILES (nombre, perm_alimentos, perm_usuarios, perm_auditoria) VALUES ('admin', 1, 1, 1);
INSERT INTO KLS_PERFILES (nombre, perm_alimentos, perm_usuarios, perm_auditoria) VALUES ('nutricionista', 1, 0, 0);
INSERT INTO KLS_PERFILES (nombre, perm_alimentos, perm_usuarios, perm_auditoria) VALUES ('editor', 1, 0, 0);
INSERT INTO KLS_PERFILES (nombre, perm_alimentos, perm_usuarios, perm_auditoria) VALUES ('auditor', 0, 0, 1);
INSERT INTO KLS_PERFILES (nombre, perm_alimentos, perm_usuarios, perm_auditoria) VALUES ('usuario', 0, 0, 0);

-- Prevent orphaned roles. If a role is deleted, we can't delete it if it's in use.
-- But the users currently have roles that might not be lowercased, etc.
UPDATE KLS_USUARIOS SET rol = LOWER(rol);
COMMIT;
