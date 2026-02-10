-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2026-02-09 21:22:37 CLST
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE Boleta 
    ( 
     Num_boleta                NUMBER (15)  NOT NULL , 
     Fecha_boleta              DATE  NOT NULL , 
     Total_venta               NUMBER (7)  NOT NULL , 
     Cliente_Id_cliente        NUMBER (10)  NOT NULL , 
     Sucursal_Sigla_sucursal   VARCHAR2 (10)  NOT NULL , 
     Sucursal_Comuna_Id_comuna NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Boleta 
    ADD CONSTRAINT Boleta_PK PRIMARY KEY ( Num_boleta ) ;

CREATE TABLE Categoria 
    ( 
     Id_categoria  NUMBER (7)  NOT NULL , 
     Nom_categoria VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE Categoria 
    ADD CONSTRAINT Categoria_PK PRIMARY KEY ( Id_categoria ) ;

CREATE TABLE Ciudad 
    ( 
     Id_ciudad        NUMBER (7)  NOT NULL , 
     Nom_ciudad       VARCHAR2 
--  ERROR: VARCHAR2 size not specified 
                     NOT NULL , 
     Region_Id_region NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Ciudad 
    ADD CONSTRAINT Ciudad_PK PRIMARY KEY ( Id_ciudad ) ;

CREATE TABLE Cliente 
    ( 
     Id_cliente       NUMBER (10)  NOT NULL , 
     Fono             NUMBER (9)  NOT NULL , 
     Prim_nombre      VARCHAR2 (20)  NOT NULL , 
     Seg_nombre       VARCHAR2 (20) , 
     Prim_apellido    VARCHAR2 (20)  NOT NULL , 
     Seg_apellido     VARCHAR2 (20) , 
     Comuna_Id_comuna NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Cliente 
    ADD CONSTRAINT Cliente_PK PRIMARY KEY ( Id_cliente ) ;

CREATE TABLE Comuna 
    ( 
     Id_comuna        NUMBER (10)  NOT NULL , 
     Nombre_comuna    VARCHAR2 (30)  NOT NULL , 
     Ciudad_Id_ciudad NUMBER (7)  NOT NULL 
    ) 
;

ALTER TABLE Comuna 
    ADD CONSTRAINT Comuna_PK PRIMARY KEY ( Id_comuna ) ;

CREATE TABLE Detalle_boleta 
    ( 
     Boleta_Num_boleta       NUMBER (15)  NOT NULL , 
     Producto_Id_producto    NUMBER (10)  NOT NULL , 
     Producto_Sigla_sucursal VARCHAR2 (10)  NOT NULL , 
     Producto_Id_comuna      NUMBER (10)  NOT NULL , 
     Cantidad                NUMBER (4) , 
     Precio_venta            NUMBER (10) 
    ) 
;

ALTER TABLE Detalle_boleta 
    ADD CONSTRAINT Detalle_boleta_PK PRIMARY KEY ( Boleta_Num_boleta, Producto_Id_producto, Producto_Sigla_sucursal, Producto_Id_comuna ) ;

CREATE TABLE Email 
    ( 
     Email1                  NVARCHAR2 (20)  NOT NULL , 
     Email2                  NVARCHAR2 (20) , 
     Proveedor_Rut_proveedor NUMBER (9) , 
     Cliente_Id_cliente      NUMBER (10) 
    ) 
;

ALTER TABLE Email 
    ADD CONSTRAINT Email_PK PRIMARY KEY ( Email1 ) ;

ALTER TABLE Email 
    ADD CONSTRAINT Email_Email2_UN UNIQUE ( Email2 ) ;

CREATE TABLE Marca 
    ( 
     Id_marca  NUMBER (7)  NOT NULL , 
     Nom_marca VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE Marca 
    ADD CONSTRAINT Marca_PK PRIMARY KEY ( Id_marca ) ;

CREATE TABLE Modelo 
    ( 
     Id_modelo      NUMBER (7)  NOT NULL , 
     Nom_modelo     UNKNOWN 
--  ERROR: Datatype UNKNOWN is not allowed 
                    , 
     Marca_Id_marca NUMBER (7)  NOT NULL 
    ) 
;

ALTER TABLE Modelo 
    ADD CONSTRAINT Modelo_PK PRIMARY KEY ( Id_modelo, Marca_Id_marca ) ;

CREATE TABLE Pais 
    ( 
     Id_pais  NUMBER (7)  NOT NULL , 
     Nom_pais VARCHAR2 (20)  NOT NULL 
    ) 
;

ALTER TABLE Pais 
    ADD CONSTRAINT Pais_PK PRIMARY KEY ( Id_pais ) ;

CREATE TABLE Producto 
    ( 
     Id_producto               NUMBER (10)  NOT NULL , 
     Nombre_producto           VARCHAR2 (20)  NOT NULL , 
     Descripcion               VARCHAR2 (500) , 
     Fecha_vencimiento         DATE , 
     Precio                    NUMBER (10)  NOT NULL , 
     Stock                     NUMBER (6) , 
     Modelo_Id_modelo          NUMBER (7)  NOT NULL , 
     Modelo_Marca_Id_marca     NUMBER (7)  NOT NULL , 
     Categoria_Id_categoria    NUMBER (7) , 
     Sucursal_Sigla_sucursal   VARCHAR2 (10)  NOT NULL , 
     Sucursal_Comuna_Id_comuna NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Producto 
    ADD CONSTRAINT Producto_PK PRIMARY KEY ( Id_producto, Sucursal_Sigla_sucursal, Sucursal_Comuna_Id_comuna ) ;

CREATE TABLE Prov_empresa 
    ( 
     Rut_proveedor    NUMBER (9)  NOT NULL , 
     Nombre_proveedor VARCHAR2 (20)  NOT NULL , 
     Website          VARCHAR2 (20) 
    ) 
;

ALTER TABLE Prov_empresa 
    ADD CONSTRAINT Prov_empresa_PK PRIMARY KEY ( Rut_proveedor ) ;

ALTER TABLE Prov_empresa 
    ADD CONSTRAINT Prov_empresa_PKv1 UNIQUE ( Nombre_proveedor ) ;

ALTER TABLE Prov_empresa 
    ADD CONSTRAINT Prov_empresa_Website_UN UNIQUE ( Website ) ;

CREATE TABLE Prov_persona_natural 
    ( 
     Rut_proveedor NUMBER (9)  NOT NULL , 
     Prim_nombre   VARCHAR2 (20)  NOT NULL , 
     Seg_nombre    VARCHAR2 (20) , 
     Prim_apellido VARCHAR2 (20)  NOT NULL , 
     Seg_apellido  VARCHAR2 (20) 
    ) 
;

ALTER TABLE Prov_persona_natural 
    ADD CONSTRAINT Prov_persona_natural_PK PRIMARY KEY ( Rut_proveedor ) ;

ALTER TABLE Prov_persona_natural 
    ADD CONSTRAINT Prov_persona_natural_PKv1 UNIQUE ( Prim_nombre ) ;

CREATE TABLE Proveedor 
    ( 
     Rut_proveedor    NUMBER (9)  NOT NULL , 
     Tipo_Proveedor   CHAR (1)  NOT NULL , 
     Fono             NUMBER (9) , 
     Comuna_Id_comuna NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Proveedor 
    ADD CONSTRAINT Proveedor_PK PRIMARY KEY ( Rut_proveedor ) ;

CREATE TABLE Region 
    ( 
     Id_region     NUMBER (10)  NOT NULL , 
     Nombre_region VARCHAR2 (30)  NOT NULL , 
     Pais_Id_pais  NUMBER (7)  NOT NULL 
    ) 
;

ALTER TABLE Region 
    ADD CONSTRAINT Region_PK PRIMARY KEY ( Id_region ) ;

CREATE TABLE Sucursal 
    ( 
     Sigla_sucursal   VARCHAR2 (10)  NOT NULL , 
     Nombre_sucursal  VARCHAR2 (30)  NOT NULL , 
     Comuna_Id_comuna NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Sucursal 
    ADD CONSTRAINT Sucursal_PK PRIMARY KEY ( Sigla_sucursal, Comuna_Id_comuna ) ;

ALTER TABLE Boleta 
    ADD CONSTRAINT Boleta_Cliente_FK FOREIGN KEY 
    ( 
     Cliente_Id_cliente
    ) 
    REFERENCES Cliente 
    ( 
     Id_cliente
    ) 
;

ALTER TABLE Boleta 
    ADD CONSTRAINT Boleta_Sucursal_FK FOREIGN KEY 
    ( 
     Sucursal_Sigla_sucursal,
     Sucursal_Comuna_Id_comuna
    ) 
    REFERENCES Sucursal 
    ( 
     Sigla_sucursal,
     Comuna_Id_comuna
    ) 
;

ALTER TABLE Ciudad 
    ADD CONSTRAINT Ciudad_Region_FK FOREIGN KEY 
    ( 
     Region_Id_region
    ) 
    REFERENCES Region 
    ( 
     Id_region
    ) 
;

ALTER TABLE Cliente 
    ADD CONSTRAINT Cliente_Comuna_FK FOREIGN KEY 
    ( 
     Comuna_Id_comuna
    ) 
    REFERENCES Comuna 
    ( 
     Id_comuna
    ) 
;

ALTER TABLE Comuna 
    ADD CONSTRAINT Comuna_Ciudad_FK FOREIGN KEY 
    ( 
     Ciudad_Id_ciudad
    ) 
    REFERENCES Ciudad 
    ( 
     Id_ciudad
    ) 
;

ALTER TABLE Detalle_boleta 
    ADD CONSTRAINT Detalle_boleta_Boleta_FK FOREIGN KEY 
    ( 
     Boleta_Num_boleta
    ) 
    REFERENCES Boleta 
    ( 
     Num_boleta
    ) 
;

ALTER TABLE Detalle_boleta 
    ADD CONSTRAINT Detalle_boleta_Producto_FK FOREIGN KEY 
    ( 
     Producto_Id_producto,
     Producto_Sigla_sucursal,
     Producto_Id_comuna
    ) 
    REFERENCES Producto 
    ( 
     Id_producto,
     Sucursal_Sigla_sucursal,
     Sucursal_Comuna_Id_comuna
    ) 
;

ALTER TABLE Email 
    ADD CONSTRAINT Email_Cliente_FK FOREIGN KEY 
    ( 
     Cliente_Id_cliente
    ) 
    REFERENCES Cliente 
    ( 
     Id_cliente
    ) 
;

ALTER TABLE Email 
    ADD CONSTRAINT Email_Proveedor_FK FOREIGN KEY 
    ( 
     Proveedor_Rut_proveedor
    ) 
    REFERENCES Proveedor 
    ( 
     Rut_proveedor
    ) 
;

ALTER TABLE Modelo 
    ADD CONSTRAINT Modelo_Marca_FK FOREIGN KEY 
    ( 
     Marca_Id_marca
    ) 
    REFERENCES Marca 
    ( 
     Id_marca
    ) 
;

ALTER TABLE Producto 
    ADD CONSTRAINT Producto_Categoria_FK FOREIGN KEY 
    ( 
     Categoria_Id_categoria
    ) 
    REFERENCES Categoria 
    ( 
     Id_categoria
    ) 
;

ALTER TABLE Producto 
    ADD CONSTRAINT Producto_Modelo_FK FOREIGN KEY 
    ( 
     Modelo_Id_modelo,
     Modelo_Marca_Id_marca
    ) 
    REFERENCES Modelo 
    ( 
     Id_modelo,
     Marca_Id_marca
    ) 
;

ALTER TABLE Producto 
    ADD CONSTRAINT Producto_Sucursal_FK FOREIGN KEY 
    ( 
     Sucursal_Sigla_sucursal,
     Sucursal_Comuna_Id_comuna
    ) 
    REFERENCES Sucursal 
    ( 
     Sigla_sucursal,
     Comuna_Id_comuna
    ) 
;

ALTER TABLE Prov_empresa 
    ADD CONSTRAINT Prov_empresa_Proveedor_FK FOREIGN KEY 
    ( 
     Rut_proveedor
    ) 
    REFERENCES Proveedor 
    ( 
     Rut_proveedor
    ) 
;

--  ERROR: FK name length exceeds maximum allowed length(30) 
ALTER TABLE Prov_persona_natural 
    ADD CONSTRAINT Prov_persona_natural_Proveedor_FK FOREIGN KEY 
    ( 
     Rut_proveedor
    ) 
    REFERENCES Proveedor 
    ( 
     Rut_proveedor
    ) 
;

ALTER TABLE Proveedor 
    ADD CONSTRAINT Proveedor_Comuna_FK FOREIGN KEY 
    ( 
     Comuna_Id_comuna
    ) 
    REFERENCES Comuna 
    ( 
     Id_comuna
    ) 
;

ALTER TABLE Region 
    ADD CONSTRAINT Region_Pais_FK FOREIGN KEY 
    ( 
     Pais_Id_pais
    ) 
    REFERENCES Pais 
    ( 
     Id_pais
    ) 
;

ALTER TABLE Sucursal 
    ADD CONSTRAINT Sucursal_Comuna_FK FOREIGN KEY 
    ( 
     Comuna_Id_comuna
    ) 
    REFERENCES Comuna 
    ( 
     Id_comuna
    ) 
;

--  ERROR: No Discriminator Column found in Arc FKArc_1 - constraint trigger for Arc cannot be generated 

--  ERROR: No Discriminator Column found in Arc FKArc_1 - constraint trigger for Arc cannot be generated

--  ERROR: No Discriminator Column found in Arc Arc_1 - constraint trigger for Arc cannot be generated 

--  ERROR: No Discriminator Column found in Arc Arc_1 - constraint trigger for Arc cannot be generated



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            16
-- CREATE INDEX                             0
-- ALTER TABLE                             38
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   7
-- WARNINGS                                 0
