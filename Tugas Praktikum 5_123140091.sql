--
-- PostgreSQL database dump
--

\restrict SlgOQbvv3T0jx7Idas8JUQKM5H5II2Z4g4Bx68duuGPSLZ2egRvZZBcfcCtswyc

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-06-11 05:35:28

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 5 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: pg_database_owner
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO pg_database_owner;

--
-- TOC entry 5974 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 226 (class 1259 OID 18627)
-- Name: fasilitas_publik; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fasilitas_publik (
    id integer NOT NULL,
    nama character varying(100) NOT NULL,
    jenis character varying(50) NOT NULL,
    alamat text,
    geom public.geometry(Point,4326)
);


ALTER TABLE public.fasilitas_publik OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 27956)
-- Name: zona_layanan_kesehatan; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.zona_layanan_kesehatan AS
 SELECT 1 AS id,
    'Zona Kesehatan'::character varying AS kategori,
    (public.st_transform(public.st_union(public.st_buffer(public.st_transform(geom, 32748), (500)::double precision)), 4326))::public.geometry(Polygon,4326) AS geom
   FROM public.fasilitas_publik
  WHERE ((jenis)::text = 'Kesehatan'::text);


ALTER VIEW public.zona_layanan_kesehatan OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 27960)
-- Name: zona_layanan_wisata; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.zona_layanan_wisata AS
 SELECT 1 AS id,
    'Zona Wisata'::character varying AS kategori,
    (public.st_transform(public.st_union(public.st_buffer(public.st_transform(geom, 32748), (500)::double precision)), 4326))::public.geometry(Polygon,4326) AS geom
   FROM public.fasilitas_publik
  WHERE ((jenis)::text = 'Wisata'::text);


ALTER VIEW public.zona_layanan_wisata OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 27964)
-- Name: area_tumpang_tindih; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.area_tumpang_tindih AS
 SELECT 1 AS id,
    'Area Tumpang Tindih (Kesehatan & Wisata)'::character varying AS deskripsi,
    (public.st_intersection(k.geom, w.geom))::public.geometry(Polygon,4326) AS geom
   FROM public.zona_layanan_kesehatan k,
    public.zona_layanan_wisata w;


ALTER VIEW public.area_tumpang_tindih OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 27944)
-- Name: wilayah; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wilayah (
    id integer NOT NULL,
    nama_kelurahan character varying(100),
    tipe character varying(50),
    geom public.geometry(Polygon,4326)
);


ALTER TABLE public.wilayah OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 27968)
-- Name: centroid_wilayah; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.centroid_wilayah AS
 SELECT id,
    nama_kelurahan,
    tipe,
    (public.st_centroid(geom))::public.geometry(Point,4326) AS geom
   FROM public.wilayah;


ALTER VIEW public.centroid_wilayah OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 18626)
-- Name: fasilitas_publik_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fasilitas_publik_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fasilitas_publik_id_seq OWNER TO postgres;

--
-- TOC entry 5975 (class 0 OID 0)
-- Dependencies: 225
-- Name: fasilitas_publik_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fasilitas_publik_id_seq OWNED BY public.fasilitas_publik.id;


--
-- TOC entry 228 (class 1259 OID 27934)
-- Name: jalan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jalan (
    id integer NOT NULL,
    nama_jalan character varying(100),
    kategori character varying(50),
    geom public.geometry(LineString,4326)
);


ALTER TABLE public.jalan OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 27933)
-- Name: jalan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jalan_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jalan_id_seq OWNER TO postgres;

--
-- TOC entry 5976 (class 0 OID 0)
-- Dependencies: 227
-- Name: jalan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jalan_id_seq OWNED BY public.jalan.id;


--
-- TOC entry 229 (class 1259 OID 27943)
-- Name: wilayah_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.wilayah_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.wilayah_id_seq OWNER TO postgres;

--
-- TOC entry 5977 (class 0 OID 0)
-- Dependencies: 229
-- Name: wilayah_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.wilayah_id_seq OWNED BY public.wilayah.id;


--
-- TOC entry 5795 (class 2604 OID 18630)
-- Name: fasilitas_publik id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fasilitas_publik ALTER COLUMN id SET DEFAULT nextval('public.fasilitas_publik_id_seq'::regclass);


--
-- TOC entry 5796 (class 2604 OID 27937)
-- Name: jalan id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jalan ALTER COLUMN id SET DEFAULT nextval('public.jalan_id_seq'::regclass);


--
-- TOC entry 5797 (class 2604 OID 27947)
-- Name: wilayah id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wilayah ALTER COLUMN id SET DEFAULT nextval('public.wilayah_id_seq'::regclass);


--
-- TOC entry 5964 (class 0 OID 18627)
-- Dependencies: 226
-- Data for Name: fasilitas_publik; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fasilitas_publik (id, nama, jenis, alamat, geom) FROM stdin;
1	Pecel lele	Restoran	Jl. Pulau Damar Baru	0101000020E61000007F5D7FD97F525A402DCCB5E5ED8015C0
2	Apotek	Kesehatan	Jl. Pulau damar No.14 LK 11 RT 004	0101000020E6100000525C7F6E81525A40292B87B3448115C0
3	Pemancingan	Wisata	Jl. Pulau Buru Gg. Mahoni No.54	0101000020E61000008F67BF5B72525A40B11AC34F2A8215C0
4	Salon	Kecantikan	Jl. Pulau Damar	0101000020E61000007F5EFF6582525A40FDE68882048215C0
5	Servis elektronik	Jasa	Jl. Nusa Indah No.10	0101000020E61000001966FF3378525A4010B1DAB3608115C0
\.


--
-- TOC entry 5966 (class 0 OID 27934)
-- Dependencies: 228
-- Data for Name: jalan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jalan (id, nama_jalan, kategori, geom) FROM stdin;
1	Jl. Pulau Damar	Jalan Utama	0102000020E6100000030000009A99999999515A400AD7A3703D8A15C07D3F355EBA515A400AD7A3703D8A15C052B81E85EB515A407D3F355EBA8915C0
2	Jl. Pulau Buru	Jalan Lokal	0102000020E6100000020000008B6CE7FBA9515A4025068195438B15C004560E2DB2515A40F0A7C64B378915C0
3	Jl. Nusa Indah	Jalan Lokal	0102000020E610000003000000A8C64B3789515A40D578E926318815C01283C0CAA1515A40BA490C022B8715C06F1283C0CA515A4048E17A14AE8715C0
\.


--
-- TOC entry 5794 (class 0 OID 17833)
-- Dependencies: 221
-- Data for Name: spatial_ref_sys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spatial_ref_sys (srid, auth_name, auth_srid, srtext, proj4text) FROM stdin;
\.


--
-- TOC entry 5968 (class 0 OID 27944)
-- Dependencies: 230
-- Data for Name: wilayah; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wilayah (id, nama_kelurahan, tipe, geom) FROM stdin;
1	Way Halim Permai	Kelurahan	0103000020E61000000100000005000000E17A14AE47515A4085EB51B81E8515C052B81E85EB515A4085EB51B81E8515C052B81E85EB515A408FC2F5285C8F15C0E17A14AE47515A408FC2F5285C8F15C0E17A14AE47515A4085EB51B81E8515C0
2	Perumnas Way Halim	Kelurahan	0103000020E6100000010000000500000052B81E85EB515A4085EB51B81E8515C0C3F5285C8F525A4085EB51B81E8515C0C3F5285C8F525A408FC2F5285C8F15C052B81E85EB515A408FC2F5285C8F15C052B81E85EB515A4085EB51B81E8515C0
\.


--
-- TOC entry 5978 (class 0 OID 0)
-- Dependencies: 225
-- Name: fasilitas_publik_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fasilitas_publik_id_seq', 5, true);


--
-- TOC entry 5979 (class 0 OID 0)
-- Dependencies: 227
-- Name: jalan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jalan_id_seq', 3, true);


--
-- TOC entry 5980 (class 0 OID 0)
-- Dependencies: 229
-- Name: wilayah_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wilayah_id_seq', 2, true);


--
-- TOC entry 5802 (class 2606 OID 18637)
-- Name: fasilitas_publik fasilitas_publik_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fasilitas_publik
    ADD CONSTRAINT fasilitas_publik_pkey PRIMARY KEY (id);


--
-- TOC entry 5804 (class 2606 OID 27942)
-- Name: jalan jalan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jalan
    ADD CONSTRAINT jalan_pkey PRIMARY KEY (id);


--
-- TOC entry 5806 (class 2606 OID 27952)
-- Name: wilayah wilayah_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wilayah
    ADD CONSTRAINT wilayah_pkey PRIMARY KEY (id);


-- Completed on 2026-06-11 05:35:29

--
-- PostgreSQL database dump complete
--

\unrestrict SlgOQbvv3T0jx7Idas8JUQKM5H5II2Z4g4Bx68duuGPSLZ2egRvZZBcfcCtswyc

