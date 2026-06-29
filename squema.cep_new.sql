--
-- PostgreSQL database dump
--

-- Dumped from database version 9.3.13
-- Dumped by pg_dump version 9.3.16
-- Started on 2019-07-10 10:57:59

SET statement_timeout = 0;
SET lock_timeout = 0;
SET client_encoding = 'LATIN1';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET client_min_messages = warning;

--
-- TOC entry 7 (class 2615 OID 16487)
-- Name: cep; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA cep_new;


SET search_path = cep, pg_catalog;

SET default_with_oids = false;

--
-- TOC entry 173 (class 1259 OID 16547)
-- Name: abreviacao_localidade; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.abreviacao_localidade (
    localidade_id integer NOT NULL,
    nome_abreviado character varying(100) NOT NULL,
    chave_fonetica character varying(100)
);


--
-- TOC entry 174 (class 1259 OID 16550)
-- Name: bairro; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.bairro (
    id integer NOT NULL,
    nome character varying(100),
    localidade_id integer,
    abreviacao character varying(50),
    chave_fonetica character varying(100),
    complemento_nome character varying(100),
    complemento_abreviacao character varying(100),
    latitude numeric(15,10),
    longitude numeric(15,10),
	flag boolean default false
);


--
-- TOC entry 2262 (class 0 OID 0)
-- Dependencies: 174
-- Name: TABLE bairro; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.bairro IS 'Bairros';


--
-- TOC entry 2263 (class 0 OID 0)
-- Dependencies: 174
-- Name: COLUMN bairro.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.bairro.id IS 'Id do bairro';


--
-- TOC entry 2264 (class 0 OID 0)
-- Dependencies: 174
-- Name: COLUMN bairro.nome; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.bairro.nome IS 'Nome do bairro';


--
-- TOC entry 2265 (class 0 OID 0)
-- Dependencies: 174
-- Name: COLUMN bairro.localidade_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.bairro.localidade_id IS 'Localidade a que pertence o bairro';


--
-- TOC entry 2266 (class 0 OID 0)
-- Dependencies: 174
-- Name: COLUMN bairro.abreviacao; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.bairro.abreviacao IS 'abreviacao do bairro, para uso da fonetica';


--
-- TOC entry 2267 (class 0 OID 0)
-- Dependencies: 174
-- Name: COLUMN bairro.latitude; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.bairro.latitude IS 'Latitude do bairro';


--
-- TOC entry 2268 (class 0 OID 0)
-- Dependencies: 174
-- Name: COLUMN bairro.longitude; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.bairro.longitude IS 'Longitude do bairro';


--
-- TOC entry 175 (class 1259 OID 16553)
-- Name: bairro_faixa; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.bairro_faixa (
    bairro_id integer NOT NULL,
    cep_inicial character varying(8) NOT NULL,
    cep_final character varying(8)
);


--
-- TOC entry 2269 (class 0 OID 0)
-- Dependencies: 175
-- Name: TABLE bairro_faixa; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.bairro_faixa IS 'Faixas de Ceps para cada Bairro';


--
-- TOC entry 2270 (class 0 OID 0)
-- Dependencies: 175
-- Name: COLUMN bairro_faixa.cep_inicial; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.bairro_faixa.cep_inicial IS 'cep inicial da faixa';


--
-- TOC entry 2271 (class 0 OID 0)
-- Dependencies: 175
-- Name: COLUMN bairro_faixa.cep_final; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.bairro_faixa.cep_final IS 'cep final da faixa';


--
-- TOC entry 176 (class 1259 OID 16556)
-- Name: bairro_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE cep_new.bairro_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2272 (class 0 OID 0)
-- Dependencies: 176
-- Name: bairro_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE bairro_id_seq OWNED BY bairro.id;


--
-- TOC entry 177 (class 1259 OID 16558)
-- Name: caixa_postal; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.caixa_postal (
    id integer NOT NULL,
    localidade_id integer NOT NULL,
    nome character varying(80),
    endereco character varying(120),
    cep character varying(8),
    sigla_estado character varying(2)
);


--
-- TOC entry 2273 (class 0 OID 0)
-- Dependencies: 177
-- Name: TABLE caixa_postal; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.caixa_postal IS 'caixa postal comunitaria';


--
-- TOC entry 2274 (class 0 OID 0)
-- Dependencies: 177
-- Name: COLUMN caixa_postal.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal.id IS 'Id Caixa Postal';


--
-- TOC entry 2275 (class 0 OID 0)
-- Dependencies: 177
-- Name: COLUMN caixa_postal.localidade_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal.localidade_id IS 'id referente a localidade ';


--
-- TOC entry 2276 (class 0 OID 0)
-- Dependencies: 177
-- Name: COLUMN caixa_postal.nome; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal.nome IS 'nome da caixa postal';


--
-- TOC entry 2277 (class 0 OID 0)
-- Dependencies: 177
-- Name: COLUMN caixa_postal.endereco; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal.endereco IS 'endereco completo da caixa postal';


--
-- TOC entry 2278 (class 0 OID 0)
-- Dependencies: 177
-- Name: COLUMN caixa_postal.cep; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal.cep IS 'cep da caixa postal';


--
-- TOC entry 2279 (class 0 OID 0)
-- Dependencies: 177
-- Name: COLUMN caixa_postal.sigla_estado; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal.sigla_estado IS 'estado da caixa postal';


--
-- TOC entry 178 (class 1259 OID 16561)
-- Name: caixa_postal_faixa; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.caixa_postal_faixa (
    caixa_postal_id integer NOT NULL,
    caixa_postal_inicial integer NOT NULL,
    caixa_postal_final integer
);


--
-- TOC entry 2280 (class 0 OID 0)
-- Dependencies: 178
-- Name: TABLE caixa_postal_faixa; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.caixa_postal_faixa IS 'faixa de caixa postal';


--
-- TOC entry 2281 (class 0 OID 0)
-- Dependencies: 178
-- Name: COLUMN caixa_postal_faixa.caixa_postal_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal_faixa.caixa_postal_id IS 'id da caixa postal';


--
-- TOC entry 2282 (class 0 OID 0)
-- Dependencies: 178
-- Name: COLUMN caixa_postal_faixa.caixa_postal_inicial; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal_faixa.caixa_postal_inicial IS 'numero inicial da caixa postal';


--
-- TOC entry 2283 (class 0 OID 0)
-- Dependencies: 178
-- Name: COLUMN caixa_postal_faixa.caixa_postal_final; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal_faixa.caixa_postal_final IS 'numero final da caixa postal';


--
-- TOC entry 179 (class 1259 OID 16564)
-- Name: caixa_postal_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE cep_new.caixa_postal_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2284 (class 0 OID 0)
-- Dependencies: 179
-- Name: caixa_postal_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE caixa_postal_id_seq OWNED BY caixa_postal.id;


--
-- TOC entry 180 (class 1259 OID 16566)
-- Name: caixa_postal_unid_oper; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.caixa_postal_unid_oper (
    unid_oper_id integer NOT NULL,
    caixa_inicial integer NOT NULL,
    caixa_final integer
);


--
-- TOC entry 2285 (class 0 OID 0)
-- Dependencies: 180
-- Name: TABLE caixa_postal_unid_oper; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.caixa_postal_unid_oper IS 'caixa postal pertencente a unidade operacional ';


--
-- TOC entry 2286 (class 0 OID 0)
-- Dependencies: 180
-- Name: COLUMN caixa_postal_unid_oper.unid_oper_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal_unid_oper.unid_oper_id IS 'chave da tabela gde_usu_unid_oper ';


--
-- TOC entry 2287 (class 0 OID 0)
-- Dependencies: 180
-- Name: COLUMN caixa_postal_unid_oper.caixa_inicial; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal_unid_oper.caixa_inicial IS 'numero incial da caixa postal';


--
-- TOC entry 2288 (class 0 OID 0)
-- Dependencies: 180
-- Name: COLUMN caixa_postal_unid_oper.caixa_final; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.caixa_postal_unid_oper.caixa_final IS 'numero final da caixa postal';


--
-- TOC entry 181 (class 1259 OID 16569)
-- Name: cep_alterado; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.cep_alterado (
    id integer NOT NULL,
    cep_antigo character varying(9) NOT NULL,
    cep_novo character varying(9),
    data_atualizacao date DEFAULT now() NOT NULL,
    observacao text
);


--
-- TOC entry 2289 (class 0 OID 0)
-- Dependencies: 181
-- Name: TABLE cep_alterado; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.cep_alterado IS 'todos os cep que foram alterado, armazenando o cep antigo e novo';


--
-- TOC entry 2290 (class 0 OID 0)
-- Dependencies: 181
-- Name: COLUMN cep_alterado.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.cep_alterado.id IS 'id do cep_alterado';


--
-- TOC entry 2291 (class 0 OID 0)
-- Dependencies: 181
-- Name: COLUMN cep_alterado.cep_antigo; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.cep_alterado.cep_antigo IS 'cep antigo';


--
-- TOC entry 2292 (class 0 OID 0)
-- Dependencies: 181
-- Name: COLUMN cep_alterado.cep_novo; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.cep_alterado.cep_novo IS 'cep novo';


--
-- TOC entry 2293 (class 0 OID 0)
-- Dependencies: 181
-- Name: COLUMN cep_alterado.data_atualizacao; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.cep_alterado.data_atualizacao IS 'data de atualização';


--
-- TOC entry 2294 (class 0 OID 0)
-- Dependencies: 181
-- Name: COLUMN cep_alterado.observacao; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.cep_alterado.observacao IS 'observacoes das alteracoes realizadas do cep';


--
-- TOC entry 182 (class 1259 OID 16576)
-- Name: cep_alterado_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE cep_new.cep_alterado_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2295 (class 0 OID 0)
-- Dependencies: 182
-- Name: cep_alterado_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE cep_alterado_id_seq OWNED BY cep_alterado.id;


--
-- TOC entry 183 (class 1259 OID 16578)
-- Name: conf_plugin_407; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.conf_plugin_407 (
    id integer NOT NULL,
    cfg_limit_result integer,
    cfg_porc_similaridade integer,
    cfg_length_logradouro integer
);


--
-- TOC entry 184 (class 1259 OID 16581)
-- Name: conf_plugin_407_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE cep_new.conf_plugin_407_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2296 (class 0 OID 0)
-- Dependencies: 184
-- Name: conf_plugin_407_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE conf_plugin_407_id_seq OWNED BY conf_plugin_407.id;


--
-- TOC entry 185 (class 1259 OID 16583)
-- Name: endereco; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.endereco (
    id integer NOT NULL,
    localidade_id integer NOT NULL,
    cep character varying(8),
    utiliza_tipo character varying(1),
    tipo_logradouro_id integer,
    titulo_logradouro_id integer,
    logradouro character varying(150),
    abreviacao_logradouro character varying(100),
    complemento character varying(100),
    data_insercao date DEFAULT now() NOT NULL,
    data_ultima_atualizacao date DEFAULT now() NOT NULL,
    origem_id integer NOT NULL,
    logradouro_extenso character varying(200),
    chave_fonetica character varying(150),
    latitude numeric(15,10),
    longitude numeric(15,10)
);


--
-- TOC entry 2297 (class 0 OID 0)
-- Dependencies: 185
-- Name: TABLE endereco; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.endereco IS 'Enderecos completos';


--
-- TOC entry 2298 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.id IS 'Id do endereco';


--
-- TOC entry 2299 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.localidade_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.localidade_id IS 'Cidade/Municipio do endereco';


--
-- TOC entry 2300 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.cep; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.cep IS 'Cep do endereco';


--
-- TOC entry 2301 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.utiliza_tipo; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.utiliza_tipo IS 'Indicador de utlizacao do tipo de logradouro (S/N)';


--
-- TOC entry 2302 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.tipo_logradouro_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.tipo_logradouro_id IS 'Codigo do tipo de logradouro do endereco';


--
-- TOC entry 2303 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.titulo_logradouro_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.titulo_logradouro_id IS 'Codigo do titulo de logradouro do endereco';


--
-- TOC entry 2304 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.logradouro; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.logradouro IS 'Nome do logradouro do endereco';


--
-- TOC entry 2305 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.abreviacao_logradouro; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.abreviacao_logradouro IS 'Abreviacao do logradouro ';


--
-- TOC entry 2306 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.complemento; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.complemento IS 'Complemento para logradouro';


--
-- TOC entry 2307 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.data_insercao; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.data_insercao IS 'Data da insercao do endereco';


--
-- TOC entry 2308 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.data_ultima_atualizacao; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.data_ultima_atualizacao IS 'Data da ultima atualizacao do endereco';


--
-- TOC entry 2309 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.origem_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.origem_id IS 'id referente a origem';


--
-- TOC entry 2310 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.logradouro_extenso; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.logradouro_extenso IS 'logradouro extenso';


--
-- TOC entry 2311 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.latitude; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.latitude IS 'Latitude do endereco';


--
-- TOC entry 2312 (class 0 OID 0)
-- Dependencies: 185
-- Name: COLUMN endereco.longitude; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco.longitude IS 'Longitude do endereco';


--
-- TOC entry 186 (class 1259 OID 16588)
-- Name: endereco_bairro; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.endereco_bairro (
    id integer NOT NULL,
    endereco_id integer NOT NULL,
    bairro_id integer NOT NULL,
    bairro_principal boolean DEFAULT false
);


--
-- TOC entry 2313 (class 0 OID 0)
-- Dependencies: 186
-- Name: TABLE endereco_bairro; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.endereco_bairro IS 'Bairros para enderecos';


--
-- TOC entry 2314 (class 0 OID 0)
-- Dependencies: 186
-- Name: COLUMN endereco_bairro.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco_bairro.id IS 'Id da relacao';


--
-- TOC entry 2315 (class 0 OID 0)
-- Dependencies: 186
-- Name: COLUMN endereco_bairro.endereco_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco_bairro.endereco_id IS 'Id do endereco';


--
-- TOC entry 2316 (class 0 OID 0)
-- Dependencies: 186
-- Name: COLUMN endereco_bairro.bairro_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco_bairro.bairro_id IS 'Id do bairro';


--
-- TOC entry 2317 (class 0 OID 0)
-- Dependencies: 186
-- Name: COLUMN endereco_bairro.bairro_principal; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco_bairro.bairro_principal IS 'Flag indicando se o bairro e o principal da localidade';


--
-- TOC entry 187 (class 1259 OID 16592)
-- Name: endereco_bairro_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE cep_new.endereco_bairro_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2318 (class 0 OID 0)
-- Dependencies: 187
-- Name: endereco_bairro_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE endereco_bairro_id_seq OWNED BY endereco_bairro.id;


--
-- TOC entry 188 (class 1259 OID 16594)
-- Name: endereco_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE cep_new.endereco_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2319 (class 0 OID 0)
-- Dependencies: 188
-- Name: endereco_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE endereco_id_seq OWNED BY endereco.id;


--
-- TOC entry 189 (class 1259 OID 16596)
-- Name: endereco_numero; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.endereco_numero (
    endereco_id integer NOT NULL,
    numero_inicial character varying(10) NOT NULL,
    numero_final character varying(10),
    seccao character varying(1) DEFAULT 'A'::character varying NOT NULL
);


--
-- TOC entry 2320 (class 0 OID 0)
-- Dependencies: 189
-- Name: TABLE endereco_numero; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.endereco_numero IS 'numero inicial e final por logradouro e seccao';


--
-- TOC entry 2321 (class 0 OID 0)
-- Dependencies: 189
-- Name: COLUMN endereco_numero.endereco_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco_numero.endereco_id IS 'Id do endereco';


--
-- TOC entry 2322 (class 0 OID 0)
-- Dependencies: 189
-- Name: COLUMN endereco_numero.numero_inicial; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco_numero.numero_inicial IS 'numero incial da faixa por endereco';


--
-- TOC entry 2323 (class 0 OID 0)
-- Dependencies: 189
-- Name: COLUMN endereco_numero.numero_final; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco_numero.numero_final IS 'numero final da faixa por endereco';


--
-- TOC entry 2324 (class 0 OID 0)
-- Dependencies: 189
-- Name: COLUMN endereco_numero.seccao; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.endereco_numero.seccao IS 'Lado ou paridade da seccao (AMBOS,PAR,IMPAR,DIREITA,ESQUERDA)';


--
-- TOC entry 190 (class 1259 OID 16600)
-- Name: estado; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.estado (
    id integer NOT NULL,
    sigla_estado character varying(2) NOT NULL,
    nome_estado character varying(30),
    cep_inicial_faixa character varying(8) NOT NULL,
    cep_final_faixa character varying(8) NOT NULL
);


--
-- TOC entry 2325 (class 0 OID 0)
-- Dependencies: 190
-- Name: TABLE estado; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.estado IS 'Estados';


--
-- TOC entry 2326 (class 0 OID 0)
-- Dependencies: 190
-- Name: COLUMN estado.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.estado.id IS 'id do estado';


--
-- TOC entry 2327 (class 0 OID 0)
-- Dependencies: 190
-- Name: COLUMN estado.sigla_estado; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.estado.sigla_estado IS 'Sigla do estado';


--
-- TOC entry 2328 (class 0 OID 0)
-- Dependencies: 190
-- Name: COLUMN estado.nome_estado; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.estado.nome_estado IS 'nome do Estado';


--
-- TOC entry 2329 (class 0 OID 0)
-- Dependencies: 190
-- Name: COLUMN estado.cep_inicial_faixa; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.estado.cep_inicial_faixa IS 'cep inicial da faixa para o estado';


--
-- TOC entry 2330 (class 0 OID 0)
-- Dependencies: 190
-- Name: COLUMN estado.cep_final_faixa; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.estado.cep_final_faixa IS 'cep final da faixa para o estado';


--
-- TOC entry 191 (class 1259 OID 16603)
-- Name: estado_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE estado_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2331 (class 0 OID 0)
-- Dependencies: 191
-- Name: estado_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE estado_id_seq OWNED BY estado.id;


--
-- TOC entry 192 (class 1259 OID 16605)
-- Name: gde_usu_unid_oper; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.gde_usu_unid_oper (
    id integer NOT NULL,
    endereco_id integer,
    bairro_id integer,
    numero character varying(50),
    cep character varying(8),
    nome character varying(100),
    caixa_postal character varying(1) DEFAULT 'N'::character varying NOT NULL,
    data_cadastro date DEFAULT now() NOT NULL,
    tipo character(1)
);


--
-- TOC entry 2332 (class 0 OID 0)
-- Dependencies: 192
-- Name: TABLE gde_usu_unid_oper; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.gde_usu_unid_oper IS 'Grandes Usuarios ou Unidades Operacionais';


--
-- TOC entry 2333 (class 0 OID 0)
-- Dependencies: 192
-- Name: COLUMN gde_usu_unid_oper.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.gde_usu_unid_oper.id IS 'id do gde_usu_unid_oper';


--
-- TOC entry 2334 (class 0 OID 0)
-- Dependencies: 192
-- Name: COLUMN gde_usu_unid_oper.endereco_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.gde_usu_unid_oper.endereco_id IS 'Id do endereco pertencente ao gde_usu ou unid_oper';


--
-- TOC entry 2335 (class 0 OID 0)
-- Dependencies: 192
-- Name: COLUMN gde_usu_unid_oper.bairro_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.gde_usu_unid_oper.bairro_id IS 'Id do bairro  pertencente ao gde_usu ou unid_oper';


--
-- TOC entry 2336 (class 0 OID 0)
-- Dependencies: 192
-- Name: COLUMN gde_usu_unid_oper.numero; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.gde_usu_unid_oper.numero IS 'numero (unico) do endereco pertencente ao gde_usu ou unid_oper';


--
-- TOC entry 2337 (class 0 OID 0)
-- Dependencies: 192
-- Name: COLUMN gde_usu_unid_oper.cep; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.gde_usu_unid_oper.cep IS 'cep pertencente a gde_usu ou unid_oper';


--
-- TOC entry 2338 (class 0 OID 0)
-- Dependencies: 192
-- Name: COLUMN gde_usu_unid_oper.nome; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.gde_usu_unid_oper.nome IS 'nome pertencente a gde_usu ou unid_oper';


--
-- TOC entry 2339 (class 0 OID 0)
-- Dependencies: 192
-- Name: COLUMN gde_usu_unid_oper.caixa_postal; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.gde_usu_unid_oper.caixa_postal IS 'Tem caixa-postal  (S (sim), N (nao)';


--
-- TOC entry 2340 (class 0 OID 0)
-- Dependencies: 192
-- Name: COLUMN gde_usu_unid_oper.data_cadastro; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.gde_usu_unid_oper.data_cadastro IS 'data de cadastro';


--
-- TOC entry 2341 (class 0 OID 0)
-- Dependencies: 192
-- Name: COLUMN gde_usu_unid_oper.tipo; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.gde_usu_unid_oper.tipo IS 'tipo se grande usuarios (G) ou unidades operacionais (U)';


--
-- TOC entry 193 (class 1259 OID 16610)
-- Name: gde_usu_unid_oper_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE cep_new.gde_usu_unid_oper_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2342 (class 0 OID 0)
-- Dependencies: 193
-- Name: gde_usu_unid_oper_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE gde_usu_unid_oper_id_seq OWNED BY gde_usu_unid_oper.id;


--
-- TOC entry 194 (class 1259 OID 16612)
-- Name: localidade; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.localidade (
    id integer NOT NULL,
    nome character varying(100),
    sigla_estado character varying(2),
    tipo_cep character varying(1) DEFAULT 'I'::character varying NOT NULL,
    cep character varying(8),
    tipo_localidade character varying(1) DEFAULT 'I'::character varying NOT NULL,
    cidade_subordinada integer,
    abreviacao_localidade character varying(80),
    ibge integer,
    latitude numeric(15,10),
    longitude numeric(15,10)
);


--
-- TOC entry 2343 (class 0 OID 0)
-- Dependencies: 194
-- Name: TABLE localidade; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.localidade IS 'Cidades';


--
-- TOC entry 2344 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.id IS 'Id da localidade';


--
-- TOC entry 2345 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.nome; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.nome IS 'Nome da localidade';


--
-- TOC entry 2346 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.sigla_estado; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.sigla_estado IS 'sigla estado da localidade';


--
-- TOC entry 2347 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.tipo_cep; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.tipo_cep IS 'Tipo de localidade (M (Municipio) L (Logradouro) D (Distrito) I (Indefinido))';


--
-- TOC entry 2348 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.cep; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.cep IS 'cep po municipio';


--
-- TOC entry 2349 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.tipo_localidade; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.tipo_localidade IS 'tipo de localidade (M (municipio), D (Distrito), P (Povoado), R (Regiao Adm), I (Indefinido))';


--
-- TOC entry 2350 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.cidade_subordinada; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.cidade_subordinada IS 'cidade subordinada';


--
-- TOC entry 2351 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.abreviacao_localidade; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.abreviacao_localidade IS 'abreviação padrão da localidade';


--
-- TOC entry 2352 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.ibge; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.ibge IS 'codigo do municipio do IBGE';


--
-- TOC entry 2353 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.latitude; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.latitude IS 'Latitude da localidade';


--
-- TOC entry 2354 (class 0 OID 0)
-- Dependencies: 194
-- Name: COLUMN localidade.longitude; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade.longitude IS 'Longitude da localidade';


--
-- TOC entry 195 (class 1259 OID 16617)
-- Name: localidade_faixa; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.localidade_faixa (
    localidade_id integer NOT NULL,
    cep_inical character varying(8) NOT NULL,
    cep_final character varying(8)
);


--
-- TOC entry 2355 (class 0 OID 0)
-- Dependencies: 195
-- Name: TABLE localidade_faixa; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.localidade_faixa IS 'faixa de ceps por localidade';


--
-- TOC entry 2356 (class 0 OID 0)
-- Dependencies: 195
-- Name: COLUMN localidade_faixa.localidade_id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade_faixa.localidade_id IS 'Id da localidade';


--
-- TOC entry 2357 (class 0 OID 0)
-- Dependencies: 195
-- Name: COLUMN localidade_faixa.cep_inical; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade_faixa.cep_inical IS 'cep inical da faixa por municipio';


--
-- TOC entry 2358 (class 0 OID 0)
-- Dependencies: 195
-- Name: COLUMN localidade_faixa.cep_final; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.localidade_faixa.cep_final IS 'cep final da faixa por municipio';


--
-- TOC entry 196 (class 1259 OID 16620)
-- Name: localidade_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE cep_new.localidade_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2359 (class 0 OID 0)
-- Dependencies: 196
-- Name: localidade_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE localidade_id_seq OWNED BY localidade.id;


--
-- TOC entry 197 (class 1259 OID 16622)
-- Name: origem; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.origem (
    id integer NOT NULL,
    nome character varying(60) NOT NULL
);


--
-- TOC entry 2360 (class 0 OID 0)
-- Dependencies: 197
-- Name: TABLE origem; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.origem IS 'origem do registro';


--
-- TOC entry 2361 (class 0 OID 0)
-- Dependencies: 197
-- Name: COLUMN origem.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.origem.id IS 'id da origem';


--
-- TOC entry 2362 (class 0 OID 0)
-- Dependencies: 197
-- Name: COLUMN origem.nome; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.origem.nome IS 'nome da origem como por exemplo correios';


--
-- TOC entry 198 (class 1259 OID 16625)
-- Name: tipo_logradouro; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.tipo_logradouro (
    id integer NOT NULL,
    tipo_logradouro character varying(60) NOT NULL,
    abreviacao_padrao character varying(60)
);


--
-- TOC entry 2363 (class 0 OID 0)
-- Dependencies: 198
-- Name: TABLE tipo_logradouro; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.tipo_logradouro IS 'Tipos de logradouro';


--
-- TOC entry 2364 (class 0 OID 0)
-- Dependencies: 198
-- Name: COLUMN tipo_logradouro.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.tipo_logradouro.id IS 'Id do tipo de logradouro';


--
-- TOC entry 2365 (class 0 OID 0)
-- Dependencies: 198
-- Name: COLUMN tipo_logradouro.abreviacao_padrao; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.tipo_logradouro.abreviacao_padrao IS 'Abreviacao Padrao para o tipo de logradouro';


--
-- TOC entry 199 (class 1259 OID 16628)
-- Name: tipo_logradouro_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE cep_new.tipo_logradouro_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2366 (class 0 OID 0)
-- Dependencies: 199
-- Name: tipo_logradouro_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE tipo_logradouro_id_seq OWNED BY tipo_logradouro.id;


--
-- TOC entry 200 (class 1259 OID 16630)
-- Name: titulo_logradouro; Type: TABLE; Schema: cep; Owner: -
--

CREATE TABLE cep_new.titulo_logradouro (
    id integer NOT NULL,
    titulo_logradouro character varying(60) NOT NULL,
    abreviacao_padrao character varying(60)
);


--
-- TOC entry 2367 (class 0 OID 0)
-- Dependencies: 200
-- Name: TABLE titulo_logradouro; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON TABLE cep_new.titulo_logradouro IS 'Titulos de logradouro';


--
-- TOC entry 2368 (class 0 OID 0)
-- Dependencies: 200
-- Name: COLUMN titulo_logradouro.id; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.titulo_logradouro.id IS 'Id do titulo de logradouro';


--
-- TOC entry 2369 (class 0 OID 0)
-- Dependencies: 200
-- Name: COLUMN titulo_logradouro.abreviacao_padrao; Type: COMMENT; Schema: cep; Owner: -
--

COMMENT ON COLUMN cep_new.titulo_logradouro.abreviacao_padrao IS 'Abreviacao do titulo de logradouro';


--
-- TOC entry 201 (class 1259 OID 16633)
-- Name: titulo_logradouro_id_seq; Type: SEQUENCE; Schema: cep; Owner: -
--

CREATE SEQUENCE cep_new.titulo_logradouro_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 2370 (class 0 OID 0)
-- Dependencies: 201
-- Name: titulo_logradouro_id_seq; Type: SEQUENCE OWNED BY; Schema: cep; Owner: -
--

ALTER SEQUENCE titulo_logradouro_id_seq OWNED BY titulo_logradouro.id;


--
-- TOC entry 2064 (class 2604 OID 16730)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY bairro ALTER COLUMN id SET DEFAULT nextval('bairro_id_seq'::regclass);


--
-- TOC entry 2065 (class 2604 OID 16731)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY caixa_postal ALTER COLUMN id SET DEFAULT nextval('caixa_postal_id_seq'::regclass);


--
-- TOC entry 2067 (class 2604 OID 16732)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_alterado ALTER COLUMN id SET DEFAULT nextval('cep_alterado_id_seq'::regclass);


--
-- TOC entry 2068 (class 2604 OID 16733)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.conf_plugin_407 ALTER COLUMN id SET DEFAULT nextval('conf_plugin_407_id_seq'::regclass);


--
-- TOC entry 2071 (class 2604 OID 16734)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco ALTER COLUMN id SET DEFAULT nextval('endereco_id_seq'::regclass);


--
-- TOC entry 2073 (class 2604 OID 16735)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco_bairro ALTER COLUMN id SET DEFAULT nextval('endereco_bairro_id_seq'::regclass);


--
-- TOC entry 2075 (class 2604 OID 16736)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.estado ALTER COLUMN id SET DEFAULT nextval('estado_id_seq'::regclass);


--
-- TOC entry 2078 (class 2604 OID 16737)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.gde_usu_unid_oper ALTER COLUMN id SET DEFAULT nextval('gde_usu_unid_oper_id_seq'::regclass);


--
-- TOC entry 2081 (class 2604 OID 16738)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.localidade ALTER COLUMN id SET DEFAULT nextval('localidade_id_seq'::regclass);


--
-- TOC entry 2082 (class 2604 OID 16739)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.tipo_logradouro ALTER COLUMN id SET DEFAULT nextval('tipo_logradouro_id_seq'::regclass);


--
-- TOC entry 2083 (class 2604 OID 16740)
-- Name: id; Type: DEFAULT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.titulo_logradouro ALTER COLUMN id SET DEFAULT nextval('titulo_logradouro_id_seq'::regclass);


--
-- TOC entry 2086 (class 2606 OID 16757)
-- Name: pk_abreviacao_localidade; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.abreviacao_localidade
    ADD CONSTRAINT pk_abreviacao_localidade PRIMARY KEY (localidade_id, nome_abreviado);


--
-- TOC entry 2104 (class 2606 OID 16759)
-- Name: pk_conf_plugin_407; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.conf_plugin_407
    ADD CONSTRAINT pk_conf_plugin_407 PRIMARY KEY (id);


--
-- TOC entry 2115 (class 2606 OID 16761)
-- Name: pk_estado; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.estado
    ADD CONSTRAINT pk_estado PRIMARY KEY (id);


--
-- TOC entry 2090 (class 2606 OID 16763)
-- Name: pkbairro; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.bairro
    ADD CONSTRAINT pkbairro PRIMARY KEY (id);


--
-- TOC entry 2092 (class 2606 OID 16765)
-- Name: pkbairro_faixa; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.bairro_faixa
    ADD CONSTRAINT pkbairro_faixa PRIMARY KEY (bairro_id, cep_inicial);


--
-- TOC entry 2095 (class 2606 OID 16767)
-- Name: pkcaixa_postal; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.caixa_postal
    ADD CONSTRAINT pkcaixa_postal PRIMARY KEY (id);


--
-- TOC entry 2097 (class 2606 OID 16769)
-- Name: pkcaixa_postal_faixa; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.caixa_postal_faixa
    ADD CONSTRAINT pkcaixa_postal_faixa PRIMARY KEY (caixa_postal_id, caixa_postal_inicial);


--
-- TOC entry 2099 (class 2606 OID 16771)
-- Name: pkcaixa_postal_unid_oper; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.caixa_postal_unid_oper
    ADD CONSTRAINT pkcaixa_postal_unid_oper PRIMARY KEY (unid_oper_id, caixa_inicial);


--
-- TOC entry 2102 (class 2606 OID 16773)
-- Name: pkcep_alterado; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.cep_alterado
    ADD CONSTRAINT pkcep_alterado PRIMARY KEY (id);


--
-- TOC entry 2109 (class 2606 OID 16775)
-- Name: pkendereco; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco
    ADD CONSTRAINT pkendereco PRIMARY KEY (id);


--
-- TOC entry 2111 (class 2606 OID 16777)
-- Name: pkendereco_bairro; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco_bairro
    ADD CONSTRAINT pkendereco_bairro PRIMARY KEY (endereco_id, bairro_id);


--
-- TOC entry 2113 (class 2606 OID 16784)
-- Name: pkendereco_numero; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco_numero
    ADD CONSTRAINT pkendereco_numero PRIMARY KEY (endereco_id, numero_inicial);


--
-- TOC entry 2118 (class 2606 OID 16786)
-- Name: pkgde_usu_unid_oper; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.gde_usu_unid_oper
    ADD CONSTRAINT pkgde_usu_unid_oper PRIMARY KEY (id);


--
-- TOC entry 2123 (class 2606 OID 16788)
-- Name: pklocalidade; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.localidade
    ADD CONSTRAINT pklocalidade PRIMARY KEY (id);


--
-- TOC entry 2125 (class 2606 OID 16790)
-- Name: pklocalidade_faixa; Type: CONSTRAINT; Schema: cep; Owner: -
--

--ALTER TABLE ONLY cep_new.localidade_faixa
--    ADD CONSTRAINT pklocalidade_faixa PRIMARY KEY (localidade_id, cep_inical);


--
-- TOC entry 2127 (class 2606 OID 16792)
-- Name: pkorigem; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.origem
    ADD CONSTRAINT pkorigem PRIMARY KEY (id);


--
-- TOC entry 2130 (class 2606 OID 16794)
-- Name: pktipo_logradouro; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.tipo_logradouro
    ADD CONSTRAINT pktipo_logradouro PRIMARY KEY (id);


--
-- TOC entry 2134 (class 2606 OID 16796)
-- Name: pktitulo_logradouro; Type: CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.titulo_logradouro
    ADD CONSTRAINT pktitulo_logradouro PRIMARY KEY (id);


--
-- TOC entry 2087 (class 1259 OID 16857)
-- Name: idx_bairro_nome; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_bairro_nome ON cep_new.bairro USING btree (complemento_nome);


--
-- TOC entry 2093 (class 1259 OID 16858)
-- Name: idx_caixa_postal_cep; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_caixa_postal_cep ON cep_new.caixa_postal USING btree (cep);


--
-- TOC entry 2100 (class 1259 OID 16859)
-- Name: idx_cep_alterado_cep; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_cep_alterado_cep ON cep_new.cep_alterado USING btree (cep_antigo);


--
-- TOC entry 2088 (class 1259 OID 16860)
-- Name: idx_cep_bairro_id; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_cep_bairro_id ON cep_new.bairro USING btree (id, localidade_id);


--
-- TOC entry 2105 (class 1259 OID 16861)
-- Name: idx_cep_endereco_cep; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_cep_endereco_cep ON cep_new.endereco USING btree (cep);


--
-- TOC entry 2106 (class 1259 OID 16862)
-- Name: idx_cep_endereco_localidade_id; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_cep_endereco_localidade_id ON cep_new.endereco USING btree (localidade_id);


--
-- TOC entry 2119 (class 1259 OID 16863)
-- Name: idx_cep_localidade_cep; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_cep_localidade_cep ON cep_new.localidade USING btree (cep);


--
-- TOC entry 2107 (class 1259 OID 16864)
-- Name: idx_endereco_logradouro; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_endereco_logradouro ON cep_new.endereco USING btree (tipo_logradouro_id, chave_fonetica);


--
-- TOC entry 2116 (class 1259 OID 16866)
-- Name: idx_gde_usu_unid_oper; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_gde_usu_unid_oper ON cep_new.gde_usu_unid_oper USING btree (tipo, cep);


--
-- TOC entry 2084 (class 1259 OID 16867)
-- Name: idx_id_abrevaicao_nom; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_id_abrevaicao_nom ON cep_new.abreviacao_localidade USING btree (nome_abreviado);


--
-- TOC entry 2120 (class 1259 OID 16868)
-- Name: idx_id_localidade; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_id_localidade ON cep_new.localidade USING btree (id, sigla_estado);


--
-- TOC entry 2121 (class 1259 OID 16869)
-- Name: idx_localidade_nom_uf; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_localidade_nom_uf ON cep_new.localidade USING btree (nome, sigla_estado);


--
-- TOC entry 2128 (class 1259 OID 16870)
-- Name: idx_tipo_logradouro; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_tipo_logradouro ON cep_new.tipo_logradouro USING btree (tipo_logradouro);


--
-- TOC entry 2131 (class 1259 OID 16871)
-- Name: idx_titulo_logradouro; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_titulo_logradouro ON cep_new.titulo_logradouro USING btree (titulo_logradouro);


--
-- TOC entry 2132 (class 1259 OID 16872)
-- Name: idx_titulo_logradouro_id; Type: INDEX; Schema: cep; Owner: -
--

CREATE INDEX idx_titulo_logradouro_id ON cep_new.titulo_logradouro USING btree (id);


--
-- TOC entry 2135 (class 2606 OID 16873)
-- Name: fk_bairro_localidade; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.bairro
    ADD CONSTRAINT fk_bairro_localidade FOREIGN KEY (localidade_id) REFERENCES cep_new.localidade(id);


--
-- TOC entry 2138 (class 2606 OID 16878)
-- Name: fk_caixa_postal_faixa_caixa_postal; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.caixa_postal_faixa
    ADD CONSTRAINT fk_caixa_postal_faixa_caixa_postal FOREIGN KEY (caixa_postal_id) REFERENCES cep_new.caixa_postal(id) ON DELETE CASCADE;


--
-- TOC entry 2137 (class 2606 OID 16883)
-- Name: fk_caixa_postal_localidade; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.caixa_postal
    ADD CONSTRAINT fk_caixa_postal_localidade FOREIGN KEY (localidade_id) REFERENCES cep_new.localidade(id);


--
-- TOC entry 2139 (class 2606 OID 16888)
-- Name: fk_caixa_postal_unid_oper_gde_usu_unid_oper; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.caixa_postal_unid_oper
    ADD CONSTRAINT fk_caixa_postal_unid_oper_gde_usu_unid_oper FOREIGN KEY (unid_oper_id) REFERENCES cep_new.gde_usu_unid_oper(id) ON DELETE CASCADE;


--
-- TOC entry 2144 (class 2606 OID 16893)
-- Name: fk_endereco_bairro_bairro; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco_bairro
    ADD CONSTRAINT fk_endereco_bairro_bairro FOREIGN KEY (bairro_id) REFERENCES cep_new.bairro(id);


--
-- TOC entry 2145 (class 2606 OID 16903)
-- Name: fk_endereco_bairro_endereco; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco_bairro
    ADD CONSTRAINT fk_endereco_bairro_endereco FOREIGN KEY (endereco_id) REFERENCES cep_new.endereco(id);


--
-- TOC entry 2140 (class 2606 OID 16908)
-- Name: fk_endereco_localidade; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco
    ADD CONSTRAINT fk_endereco_localidade FOREIGN KEY (localidade_id) REFERENCES cep_new.localidade(id);


--
-- TOC entry 2146 (class 2606 OID 16913)
-- Name: fk_endereco_numero_endereco; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco_numero
    ADD CONSTRAINT fk_endereco_numero_endereco FOREIGN KEY (endereco_id) REFERENCES cep_new.endereco(id);


--
-- TOC entry 2141 (class 2606 OID 16918)
-- Name: fk_endereco_origem; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco
    ADD CONSTRAINT fk_endereco_origem FOREIGN KEY (origem_id) REFERENCES cep_new.origem(id);


--
-- TOC entry 2142 (class 2606 OID 16923)
-- Name: fk_endereco_tipo_logradouro; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco
    ADD CONSTRAINT fk_endereco_tipo_logradouro FOREIGN KEY (tipo_logradouro_id) REFERENCES cep_new.tipo_logradouro(id);


--
-- TOC entry 2143 (class 2606 OID 16928)
-- Name: fk_endereco_titulo_logradouro; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.endereco
    ADD CONSTRAINT fk_endereco_titulo_logradouro FOREIGN KEY (titulo_logradouro_id) REFERENCES cep_new.titulo_logradouro(id);


--
-- TOC entry 2136 (class 2606 OID 16933)
-- Name: fk_faixa_bairro_bairro; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.bairro_faixa
    ADD CONSTRAINT fk_faixa_bairro_bairro FOREIGN KEY (bairro_id) REFERENCES cep_new.bairro(id);


--
-- TOC entry 2150 (class 2606 OID 16938)
-- Name: fk_faixa_localidade_localidade; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.localidade_faixa
    ADD CONSTRAINT fk_faixa_localidade_localidade FOREIGN KEY (localidade_id) REFERENCES cep_new.localidade(id);


--
-- TOC entry 2147 (class 2606 OID 16943)
-- Name: fk_gde_usu_unid_oper_bairro; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.gde_usu_unid_oper
    ADD CONSTRAINT fk_gde_usu_unid_oper_bairro FOREIGN KEY (bairro_id) REFERENCES cep_new.bairro(id);


--
-- TOC entry 2148 (class 2606 OID 16948)
-- Name: fk_gde_usu_unid_oper_endereco; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.gde_usu_unid_oper
    ADD CONSTRAINT fk_gde_usu_unid_oper_endereco FOREIGN KEY (endereco_id) REFERENCES cep_new.endereco(id);


--
-- TOC entry 2149 (class 2606 OID 16953)
-- Name: fk_localidade_localidade; Type: FK CONSTRAINT; Schema: cep; Owner: -
--

ALTER TABLE ONLY cep_new.localidade
    ADD CONSTRAINT fk_localidade_localidade FOREIGN KEY (cidade_subordinada) REFERENCES cep_new.localidade(id);


-- Completed on 2019-07-10 10:58:01

--
-- PostgreSQL database dump complete
--

