/*==============================================================*/
/* DBMS name:      ORACLE Version 11g                           */
/* Created on:     08/11/2026 23:03:05                          */
/*==============================================================*/


alter table AVALIACAO
   drop constraint FK_AVALIACA_REFERENCE_PEDIDO;

alter table BENEFICIA_DE
   drop constraint FK_BENEFICI_REFERENCE_PROMOCAO;

alter table BENEFICIA_DE
   drop constraint FK_BENEFICI_REFERENCE_CLIENTE;

alter table CONTEM
   drop constraint FK_CONTEM_REFERENCE_PEDIDO;

alter table CONTEM
   drop constraint FK_CONTEM_REFERENCE_PRODUTO;

alter table ENCONTRA_SE
   drop constraint FK_ENCONTRA_REFERENCE_PEDIDO;

alter table ENCONTRA_SE
   drop constraint FK_ENCONTRA_REFERENCE_ESTADO;

alter table ENTREGA_ENCOMENDA
   drop constraint FK_ENTREGA__REFERENCE_PEDIDO;

alter table ENTREGA_ENCOMENDA
   drop constraint FK_ENTREGA__REFERENCE_RECEPCAO;

alter table ENTREGA_ENCOMENDA
   drop constraint FK_ENTREGA__REFERENCE_ESTAFETA;

alter table ESTAFETA_DISPONIBILIDADE
   drop constraint FK_ESTAFETA_REFERENCE_ESTAFETA;

alter table ESTAFETA_DISPONIBILIDADE
   drop constraint FK_ESTAFETA_REFERENCE_DISPONIB;

alter table MENSAGEM
   drop constraint FK_MENSAGEM_REFERENCE_PEDIDO;

alter table MORADA_CLIENTE
   drop constraint FK_MORADA_C_REFERENCE_CLIENTE;

alter table PAGAMENTO
   drop constraint FK_PAGAMENT_REFERENCE_PEDIDO;

alter table PAGAMENTO
   drop constraint FK_PAGAMENT_REFERENCE_METODO_P;

alter table PEDIDO
   drop constraint FK_PEDIDO_REFERENCE_CLIENTE;

alter table PEDIDO
   drop constraint FK_PEDIDO_REFERENCE_MORADA_C;

alter table PRODUTO
   drop constraint FK_PRODUTO_REFERENCE_CATEGORI;

alter table TEM
   drop constraint FK_TEM_REFERENCE_PRODUTO;

alter table TEM
   drop constraint FK_TEM_REFERENCE_EMPRESA;

drop table AVALIACAO cascade constraints;

drop table BENEFICIA_DE cascade constraints;

drop table CATEGORIA cascade constraints;

drop table CLIENTE cascade constraints;

drop table CONTEM cascade constraints;

drop table DISPONIBILIDADE cascade constraints;

drop table EMPRESA cascade constraints;

drop table ENCONTRA_SE cascade constraints;

drop table ENTREGA_ENCOMENDA cascade constraints;

drop table ESTADO cascade constraints;

drop table ESTAFETA cascade constraints;

drop table ESTAFETA_DISPONIBILIDADE cascade constraints;

drop table MENSAGEM cascade constraints;

drop table METODO_PAGAMENTO cascade constraints;

drop table MORADA_CLIENTE cascade constraints;

drop table PAGAMENTO cascade constraints;

drop table PEDIDO cascade constraints;

drop table PRODUTO cascade constraints;

drop table PROMOCAO cascade constraints;

drop table RECEPCAO cascade constraints;

drop table TEM cascade constraints;

/*==============================================================*/
/* Table: AVALIACAO                                             */
/*==============================================================*/
create table AVALIACAO 
(
   ID_AVALIACAO         INTEGER              not null,
   ID_PEDIDO            INTEGER              not null,
   NOTA_AVALIACAO       NUMBER,
   COMENTARIO           VARCHAR2(100),
   constraint PK_AVALIACAO primary key (ID_AVALIACAO)
);

/*==============================================================*/
/* Table: BENEFICIA_DE                                          */
/*==============================================================*/
create table BENEFICIA_DE 
(
   ID_PROMOCAO          INTEGER              not null,
   ID_CLIENTE           INTEGER              not null,
   constraint PK_BENEFICIA_DE primary key (ID_PROMOCAO, ID_CLIENTE)
);

/*==============================================================*/
/* Table: CATEGORIA                                             */
/*==============================================================*/
create table CATEGORIA 
(
   ID_CATEGORIA         INTEGER              not null,
   DESIGNACAO           VARCHAR2(60),
   constraint PK_CATEGORIA primary key (ID_CATEGORIA)
);

/*==============================================================*/
/* Table: CLIENTE                                               */
/*==============================================================*/
create table CLIENTE 
(
   ID_CLIENTE           INTEGER              not null,
   NOME                 VARCHAR(60),
   NIF                  VARCHAR2(9),
   TELEFONE             VARCHAR2(13)         not null,
   constraint PK_CLIENTE primary key (ID_CLIENTE)
);

/*==============================================================*/
/* Table: CONTEM                                                */
/*==============================================================*/
create table CONTEM 
(
   ID_PEDIDO            INTEGER              not null,
   ID_PRODUTO           INTEGER              not null,
   QUANTIDADE           INTEGER,
   PRECO_VENDIDO        FLOAT,
   constraint PK_CONTEM primary key (ID_PEDIDO, ID_PRODUTO)
);

/*==============================================================*/
/* Table: DISPONIBILIDADE                                       */
/*==============================================================*/
create table DISPONIBILIDADE 
(
   ID_DISPONIBILIDADE   INTEGER              not null,
   DATA                 DATE,
   HORA_INICIO          DATE,
   HORA_FIM             DATE,
   constraint PK_DISPONIBILIDADE primary key (ID_DISPONIBILIDADE)
);

/*==============================================================*/
/* Table: EMPRESA                                               */
/*==============================================================*/
create table EMPRESA 
(
   ID_EMPRESA           INTEGER              not null,
   NOME                 VARCHAR2(60),
   NIF                  VARCHAR2(9),
   MORADA               VARCHAR2(60),
   TELEFONE             VARCHAR2(13),
   constraint PK_EMPRESA primary key (ID_EMPRESA)
);

/*==============================================================*/
/* Table: ENCONTRA_SE                                           */
/*==============================================================*/
create table ENCONTRA_SE 
(
   ID_PEDIDO            INTEGER              not null,
   ID_ESTADO            INTEGER              not null,
   HORA_ALTERACAO       DATE                 not null,
   OBSERVACOES          VARCHAR2(100),
   constraint PK_ENCONTRA_SE primary key (HORA_ALTERACAO, ID_ESTADO, ID_PEDIDO)
);

/*==============================================================*/
/* Table: ENTREGA_ENCOMENDA                                     */
/*==============================================================*/
create table ENTREGA_ENCOMENDA 
(
   ID_ENTREGA           INTEGER              not null,
   ID_ESTAFETA          INTEGER              not null,
   ID_PEDIDO            INTEGER              not null,
   ID_RECEPCAO          INTEGER,
   HORA_ALOCACAO        DATE,
   HORA_PARTIDA         DATE,
   constraint PK_ENTREGA_ENCOMENDA primary key (ID_ENTREGA)
);

/*==============================================================*/
/* Table: ESTADO                                                */
/*==============================================================*/
create table ESTADO 
(
   ID_ESTADO            INTEGER              not null,
   DESIGNACAO           VARCHAR2(60),
   constraint PK_ESTADO primary key (ID_ESTADO)
);

/*==============================================================*/
/* Table: ESTAFETA                                              */
/*==============================================================*/
create table ESTAFETA 
(
   ID_ESTAFETA          INTEGER              not null,
   NOME                 VARCHAR2(60),
   TELEFONE             VARCHAR2(13)         not null,
   NIF                  VARCHAR2(9),
   MORADA               VARCHAR2(60),
   GPS                  VARCHAR2(60),
   constraint PK_ESTAFETA primary key (ID_ESTAFETA)
);

/*==============================================================*/
/* Table: ESTAFETA_DISPONIBILIDADE                              */
/*==============================================================*/
create table ESTAFETA_DISPONIBILIDADE 
(
   ID_ESTAFETA          INTEGER              not null,
   ID_DISPONIBILIDADE   INTEGER              not null,
   constraint PK_ESTAFETA_DISPONIBILIDADE primary key (ID_ESTAFETA, ID_DISPONIBILIDADE)
);

/*==============================================================*/
/* Table: MENSAGEM                                              */
/*==============================================================*/
create table MENSAGEM 
(
   ID_MENSAGEM          INTEGER              not null,
   ID_PEDIDO            INTEGER              not null,
   CONTEUDO             VARCHAR2(100),
   HORA_ENVIO           DATE,
   constraint PK_MENSAGEM primary key (ID_MENSAGEM)
);

/*==============================================================*/
/* Table: METODO_PAGAMENTO                                      */
/*==============================================================*/
create table METODO_PAGAMENTO 
(
   ID_METODO            INTEGER              not null,
   DESIGNACAO           VARCHAR2(60),
   constraint PK_METODO_PAGAMENTO primary key (ID_METODO)
);

/*==============================================================*/
/* Table: MORADA_CLIENTE                                        */
/*==============================================================*/
create table MORADA_CLIENTE 
(
   ID_MORADA            INTEGER              not null,
   ID_CLIENTE           INTEGER              not null,
   COD_POSTAL           VARCHAR2(8)          not null,
   RUA                  VARCHAR2(60)         not null,
   constraint PK_MORADA_CLIENTE primary key (ID_MORADA)
);

/*==============================================================*/
/* Table: PAGAMENTO                                             */
/*==============================================================*/
create table PAGAMENTO 
(
   ID_PAGAMENTO         INTEGER              not null,
   ID_METODO            INTEGER              not null,
   ID_PEDIDO            INTEGER              not null,
   MONTANTE             FLOAT,
   DATA_PAGAMENTO       DATE,
   constraint PK_PAGAMENTO primary key (ID_PAGAMENTO)
);

/*==============================================================*/
/* Table: PEDIDO                                                */
/*==============================================================*/
create table PEDIDO 
(
   ID_PEDIDO            INTEGER              not null,
   ID_MORADA            INTEGER              not null,
   ID_CLIENTE           INTEGER,
   HORA_CRIADO          DATE,
   constraint PK_PEDIDO primary key (ID_PEDIDO)
);

/*==============================================================*/
/* Table: PRODUTO                                               */
/*==============================================================*/
create table PRODUTO 
(
   ID_PRODUTO           INTEGER              not null,
   ID_CATEGORIA         INTEGER              not null,
   NOME                 VARCHAR2(60),
   PRECO_TABELA         FLOAT,
   constraint PK_PRODUTO primary key (ID_PRODUTO)
);

/*==============================================================*/
/* Table: PROMOCAO                                              */
/*==============================================================*/
create table PROMOCAO 
(
   ID_PROMOCAO          INTEGER              not null,
   DESCONTO             NUMBER,
   constraint PK_PROMOCAO primary key (ID_PROMOCAO)
);

/*==============================================================*/
/* Table: RECEPCAO                                              */
/*==============================================================*/
create table RECEPCAO 
(
   ID_RECEPCAO          INTEGER              not null,
   NOME                 VARCHAR2(60),
   MORADA               VARCHAR2(100),
   constraint PK_RECEPCAO primary key (ID_RECEPCAO)
);

/*==============================================================*/
/* Table: TEM                                                   */
/*==============================================================*/
create table TEM 
(
   ID_PRODUTO           INTEGER              not null,
   ID_EMPRESA           INTEGER              not null,
   constraint PK_TEM primary key (ID_PRODUTO, ID_EMPRESA)
);

alter table AVALIACAO
   add constraint FK_AVALIACA_REFERENCE_PEDIDO foreign key (ID_PEDIDO)
      references PEDIDO (ID_PEDIDO);

alter table BENEFICIA_DE
   add constraint FK_BENEFICI_REFERENCE_PROMOCAO foreign key (ID_PROMOCAO)
      references PROMOCAO (ID_PROMOCAO);

alter table BENEFICIA_DE
   add constraint FK_BENEFICI_REFERENCE_CLIENTE foreign key (ID_CLIENTE)
      references CLIENTE (ID_CLIENTE);

alter table CONTEM
   add constraint FK_CONTEM_REFERENCE_PEDIDO foreign key (ID_PEDIDO)
      references PEDIDO (ID_PEDIDO);

alter table CONTEM
   add constraint FK_CONTEM_REFERENCE_PRODUTO foreign key (ID_PRODUTO)
      references PRODUTO (ID_PRODUTO);

alter table ENCONTRA_SE
   add constraint FK_ENCONTRA_REFERENCE_PEDIDO foreign key (ID_PEDIDO)
      references PEDIDO (ID_PEDIDO);

alter table ENCONTRA_SE
   add constraint FK_ENCONTRA_REFERENCE_ESTADO foreign key (ID_ESTADO)
      references ESTADO (ID_ESTADO);

alter table ENTREGA_ENCOMENDA
   add constraint FK_ENTREGA__REFERENCE_PEDIDO foreign key (ID_PEDIDO)
      references PEDIDO (ID_PEDIDO);

alter table ENTREGA_ENCOMENDA
   add constraint FK_ENTREGA__REFERENCE_RECEPCAO foreign key (ID_RECEPCAO)
      references RECEPCAO (ID_RECEPCAO);

alter table ENTREGA_ENCOMENDA
   add constraint FK_ENTREGA__REFERENCE_ESTAFETA foreign key (ID_ESTAFETA)
      references ESTAFETA (ID_ESTAFETA);

alter table ESTAFETA_DISPONIBILIDADE
   add constraint FK_ESTAFETA_REFERENCE_ESTAFETA foreign key (ID_ESTAFETA)
      references ESTAFETA (ID_ESTAFETA);

alter table ESTAFETA_DISPONIBILIDADE
   add constraint FK_ESTAFETA_REFERENCE_DISPONIB foreign key (ID_DISPONIBILIDADE)
      references DISPONIBILIDADE (ID_DISPONIBILIDADE);

alter table MENSAGEM
   add constraint FK_MENSAGEM_REFERENCE_PEDIDO foreign key (ID_PEDIDO)
      references PEDIDO (ID_PEDIDO);

alter table MORADA_CLIENTE
   add constraint FK_MORADA_C_REFERENCE_CLIENTE foreign key (ID_CLIENTE)
      references CLIENTE (ID_CLIENTE);

alter table PAGAMENTO
   add constraint FK_PAGAMENT_REFERENCE_PEDIDO foreign key (ID_PEDIDO)
      references PEDIDO (ID_PEDIDO);

alter table PAGAMENTO
   add constraint FK_PAGAMENT_REFERENCE_METODO_P foreign key (ID_METODO)
      references METODO_PAGAMENTO (ID_METODO);

alter table PEDIDO
   add constraint FK_PEDIDO_REFERENCE_CLIENTE foreign key (ID_CLIENTE)
      references CLIENTE (ID_CLIENTE);

alter table PEDIDO
   add constraint FK_PEDIDO_REFERENCE_MORADA_C foreign key (ID_MORADA)
      references MORADA_CLIENTE (ID_MORADA);

alter table PRODUTO
   add constraint FK_PRODUTO_REFERENCE_CATEGORI foreign key (ID_CATEGORIA)
      references CATEGORIA (ID_CATEGORIA);

alter table TEM
   add constraint FK_TEM_REFERENCE_PRODUTO foreign key (ID_PRODUTO)
      references PRODUTO (ID_PRODUTO);

alter table TEM
   add constraint FK_TEM_REFERENCE_EMPRESA foreign key (ID_EMPRESA)
      references EMPRESA (ID_EMPRESA);

