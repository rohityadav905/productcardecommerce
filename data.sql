--
-- PostgreSQL database dump
--

-- Dumped from database version 9.6.24
-- Dumped by pg_dump version 9.6.24

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: plpgsql; Type: EXTENSION; Schema: -; Owner: 
--

CREATE EXTENSION IF NOT EXISTS plpgsql WITH SCHEMA pg_catalog;


--
-- Name: EXTENSION plpgsql; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION plpgsql IS 'PL/pgSQL procedural language';


SET default_tablespace = '';

SET default_with_oids = false;

--
-- Name: action_mailbox_inbound_emails; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.action_mailbox_inbound_emails (
    id bigint NOT NULL,
    status integer DEFAULT 0 NOT NULL,
    message_id character varying NOT NULL,
    message_checksum character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.action_mailbox_inbound_emails OWNER TO postgres;

--
-- Name: action_mailbox_inbound_emails_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.action_mailbox_inbound_emails_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.action_mailbox_inbound_emails_id_seq OWNER TO postgres;

--
-- Name: action_mailbox_inbound_emails_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.action_mailbox_inbound_emails_id_seq OWNED BY public.action_mailbox_inbound_emails.id;


--
-- Name: action_text_rich_texts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.action_text_rich_texts (
    id bigint NOT NULL,
    name character varying NOT NULL,
    body text,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.action_text_rich_texts OWNER TO postgres;

--
-- Name: action_text_rich_texts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.action_text_rich_texts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.action_text_rich_texts_id_seq OWNER TO postgres;

--
-- Name: action_text_rich_texts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.action_text_rich_texts_id_seq OWNED BY public.action_text_rich_texts.id;


--
-- Name: active_storage_attachments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.active_storage_attachments (
    id bigint NOT NULL,
    name character varying NOT NULL,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    blob_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.active_storage_attachments OWNER TO postgres;

--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.active_storage_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.active_storage_attachments_id_seq OWNER TO postgres;

--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.active_storage_attachments_id_seq OWNED BY public.active_storage_attachments.id;


--
-- Name: active_storage_blobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.active_storage_blobs (
    id bigint NOT NULL,
    key character varying NOT NULL,
    filename character varying NOT NULL,
    content_type character varying,
    metadata text,
    service_name character varying NOT NULL,
    byte_size bigint NOT NULL,
    checksum character varying,
    created_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.active_storage_blobs OWNER TO postgres;

--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.active_storage_blobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.active_storage_blobs_id_seq OWNER TO postgres;

--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.active_storage_blobs_id_seq OWNED BY public.active_storage_blobs.id;


--
-- Name: active_storage_variant_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.active_storage_variant_records (
    id bigint NOT NULL,
    blob_id bigint NOT NULL,
    variation_digest character varying NOT NULL
);


ALTER TABLE public.active_storage_variant_records OWNER TO postgres;

--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.active_storage_variant_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.active_storage_variant_records_id_seq OWNER TO postgres;

--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.active_storage_variant_records_id_seq OWNED BY public.active_storage_variant_records.id;


--
-- Name: ar_internal_metadata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.ar_internal_metadata OWNER TO postgres;

--
-- Name: friendly_id_slugs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.friendly_id_slugs (
    id bigint NOT NULL,
    slug character varying NOT NULL,
    sluggable_id bigint NOT NULL,
    sluggable_type character varying(50),
    scope character varying,
    created_at timestamp without time zone,
    deleted_at timestamp without time zone,
    locale character varying
);


ALTER TABLE public.friendly_id_slugs OWNER TO postgres;

--
-- Name: friendly_id_slugs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.friendly_id_slugs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.friendly_id_slugs_id_seq OWNER TO postgres;

--
-- Name: friendly_id_slugs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.friendly_id_slugs_id_seq OWNED BY public.friendly_id_slugs.id;


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


ALTER TABLE public.schema_migrations OWNER TO postgres;

--
-- Name: spree_addresses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_addresses (
    id bigint NOT NULL,
    firstname character varying,
    lastname character varying,
    address1 character varying,
    address2 character varying,
    city character varying,
    zipcode character varying,
    phone character varying,
    state_name character varying,
    alternative_phone character varying,
    company character varying,
    state_id bigint,
    country_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    user_id bigint,
    deleted_at timestamp without time zone,
    label character varying,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_addresses OWNER TO postgres;

--
-- Name: spree_addresses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_addresses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_addresses_id_seq OWNER TO postgres;

--
-- Name: spree_addresses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_addresses_id_seq OWNED BY public.spree_addresses.id;


--
-- Name: spree_adjustments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_adjustments (
    id bigint NOT NULL,
    source_type character varying,
    source_id bigint,
    adjustable_type character varying,
    adjustable_id bigint,
    amount numeric(10,2),
    label character varying,
    mandatory boolean,
    eligible boolean DEFAULT true,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    state character varying,
    order_id bigint NOT NULL,
    included boolean DEFAULT false
);


ALTER TABLE public.spree_adjustments OWNER TO postgres;

--
-- Name: spree_adjustments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_adjustments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_adjustments_id_seq OWNER TO postgres;

--
-- Name: spree_adjustments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_adjustments_id_seq OWNED BY public.spree_adjustments.id;


--
-- Name: spree_assets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_assets (
    id bigint NOT NULL,
    viewable_type character varying,
    viewable_id bigint,
    attachment_width integer,
    attachment_height integer,
    attachment_file_size integer,
    "position" integer,
    attachment_content_type character varying,
    attachment_file_name character varying,
    type character varying(75),
    attachment_updated_at timestamp without time zone,
    alt text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_assets OWNER TO postgres;

--
-- Name: spree_assets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_assets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_assets_id_seq OWNER TO postgres;

--
-- Name: spree_assets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_assets_id_seq OWNED BY public.spree_assets.id;


--
-- Name: spree_calculators; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_calculators (
    id bigint NOT NULL,
    type character varying,
    calculable_type character varying,
    calculable_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    preferences text,
    deleted_at timestamp without time zone
);


ALTER TABLE public.spree_calculators OWNER TO postgres;

--
-- Name: spree_calculators_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_calculators_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_calculators_id_seq OWNER TO postgres;

--
-- Name: spree_calculators_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_calculators_id_seq OWNED BY public.spree_calculators.id;


--
-- Name: spree_checks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_checks (
    id bigint NOT NULL,
    payment_method_id bigint,
    user_id bigint,
    account_holder_name character varying,
    account_holder_type character varying,
    routing_number character varying,
    account_number character varying,
    account_type character varying DEFAULT 'checking'::character varying,
    status character varying,
    last_digits character varying,
    gateway_customer_profile_id character varying,
    gateway_payment_profile_id character varying,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    deleted_at timestamp without time zone
);


ALTER TABLE public.spree_checks OWNER TO postgres;

--
-- Name: spree_checks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_checks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_checks_id_seq OWNER TO postgres;

--
-- Name: spree_checks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_checks_id_seq OWNED BY public.spree_checks.id;


--
-- Name: spree_cms_pages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_cms_pages (
    id bigint NOT NULL,
    title character varying NOT NULL,
    meta_title character varying,
    content text,
    meta_description text,
    visible boolean DEFAULT true,
    slug character varying,
    type character varying,
    locale character varying,
    deleted_at timestamp without time zone,
    store_id bigint,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_cms_pages OWNER TO postgres;

--
-- Name: spree_cms_pages_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_cms_pages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_cms_pages_id_seq OWNER TO postgres;

--
-- Name: spree_cms_pages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_cms_pages_id_seq OWNED BY public.spree_cms_pages.id;


--
-- Name: spree_cms_sections; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_cms_sections (
    id bigint NOT NULL,
    name character varying NOT NULL,
    content text,
    settings text,
    fit character varying,
    destination character varying,
    type character varying,
    "position" integer,
    linked_resource_type character varying,
    linked_resource_id bigint,
    cms_page_id bigint,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_cms_sections OWNER TO postgres;

--
-- Name: spree_cms_sections_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_cms_sections_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_cms_sections_id_seq OWNER TO postgres;

--
-- Name: spree_cms_sections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_cms_sections_id_seq OWNED BY public.spree_cms_sections.id;


--
-- Name: spree_countries; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_countries (
    id bigint NOT NULL,
    iso_name character varying,
    iso character varying NOT NULL,
    iso3 character varying NOT NULL,
    name character varying,
    numcode integer,
    states_required boolean DEFAULT false,
    updated_at timestamp without time zone,
    zipcode_required boolean DEFAULT true,
    created_at timestamp without time zone
);


ALTER TABLE public.spree_countries OWNER TO postgres;

--
-- Name: spree_countries_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_countries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_countries_id_seq OWNER TO postgres;

--
-- Name: spree_countries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_countries_id_seq OWNED BY public.spree_countries.id;


--
-- Name: spree_credit_cards; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_credit_cards (
    id bigint NOT NULL,
    month character varying,
    year character varying,
    cc_type character varying,
    last_digits character varying,
    address_id bigint,
    gateway_customer_profile_id character varying,
    gateway_payment_profile_id character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    name character varying,
    user_id bigint,
    payment_method_id bigint,
    "default" boolean DEFAULT false NOT NULL,
    deleted_at timestamp without time zone,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_credit_cards OWNER TO postgres;

--
-- Name: spree_credit_cards_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_credit_cards_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_credit_cards_id_seq OWNER TO postgres;

--
-- Name: spree_credit_cards_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_credit_cards_id_seq OWNED BY public.spree_credit_cards.id;


--
-- Name: spree_customer_returns; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_customer_returns (
    id bigint NOT NULL,
    number character varying,
    stock_location_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    store_id bigint,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_customer_returns OWNER TO postgres;

--
-- Name: spree_customer_returns_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_customer_returns_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_customer_returns_id_seq OWNER TO postgres;

--
-- Name: spree_customer_returns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_customer_returns_id_seq OWNED BY public.spree_customer_returns.id;


--
-- Name: spree_data_feeds; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_data_feeds (
    id bigint NOT NULL,
    store_id bigint,
    name character varying,
    type character varying,
    slug character varying,
    active boolean DEFAULT true,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_data_feeds OWNER TO postgres;

--
-- Name: spree_data_feeds_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_data_feeds_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_data_feeds_id_seq OWNER TO postgres;

--
-- Name: spree_data_feeds_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_data_feeds_id_seq OWNED BY public.spree_data_feeds.id;


--
-- Name: spree_digital_links; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_digital_links (
    id bigint NOT NULL,
    digital_id bigint,
    line_item_id bigint,
    token character varying,
    access_counter integer,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_digital_links OWNER TO postgres;

--
-- Name: spree_digital_links_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_digital_links_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_digital_links_id_seq OWNER TO postgres;

--
-- Name: spree_digital_links_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_digital_links_id_seq OWNED BY public.spree_digital_links.id;


--
-- Name: spree_digitals; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_digitals (
    id bigint NOT NULL,
    variant_id bigint,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_digitals OWNER TO postgres;

--
-- Name: spree_digitals_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_digitals_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_digitals_id_seq OWNER TO postgres;

--
-- Name: spree_digitals_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_digitals_id_seq OWNED BY public.spree_digitals.id;


--
-- Name: spree_gateways; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_gateways (
    id bigint NOT NULL,
    type character varying,
    name character varying,
    description text,
    active boolean DEFAULT true,
    environment character varying DEFAULT 'development'::character varying,
    server character varying DEFAULT 'test'::character varying,
    test_mode boolean DEFAULT true,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    preferences text
);


ALTER TABLE public.spree_gateways OWNER TO postgres;

--
-- Name: spree_gateways_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_gateways_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_gateways_id_seq OWNER TO postgres;

--
-- Name: spree_gateways_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_gateways_id_seq OWNED BY public.spree_gateways.id;


--
-- Name: spree_inventory_units; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_inventory_units (
    id bigint NOT NULL,
    state character varying,
    variant_id bigint,
    order_id bigint,
    shipment_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    pending boolean DEFAULT true,
    line_item_id bigint,
    quantity integer DEFAULT 1,
    original_return_item_id bigint
);


ALTER TABLE public.spree_inventory_units OWNER TO postgres;

--
-- Name: spree_inventory_units_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_inventory_units_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_inventory_units_id_seq OWNER TO postgres;

--
-- Name: spree_inventory_units_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_inventory_units_id_seq OWNED BY public.spree_inventory_units.id;


--
-- Name: spree_line_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_line_items (
    id bigint NOT NULL,
    variant_id bigint,
    order_id bigint,
    quantity integer NOT NULL,
    price numeric(10,2) NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    currency character varying,
    cost_price numeric(10,2),
    tax_category_id bigint,
    adjustment_total numeric(10,2) DEFAULT 0.0,
    additional_tax_total numeric(10,2) DEFAULT 0.0,
    promo_total numeric(10,2) DEFAULT 0.0,
    included_tax_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    pre_tax_amount numeric(12,4) DEFAULT 0.0 NOT NULL,
    taxable_adjustment_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    non_taxable_adjustment_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_line_items OWNER TO postgres;

--
-- Name: spree_line_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_line_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_line_items_id_seq OWNER TO postgres;

--
-- Name: spree_line_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_line_items_id_seq OWNED BY public.spree_line_items.id;


--
-- Name: spree_log_entries; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_log_entries (
    id bigint NOT NULL,
    source_type character varying,
    source_id bigint,
    details text,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_log_entries OWNER TO postgres;

--
-- Name: spree_log_entries_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_log_entries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_log_entries_id_seq OWNER TO postgres;

--
-- Name: spree_log_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_log_entries_id_seq OWNED BY public.spree_log_entries.id;


--
-- Name: spree_menu_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_menu_items (
    id bigint NOT NULL,
    name character varying NOT NULL,
    subtitle character varying,
    destination character varying,
    new_window boolean DEFAULT false,
    item_type character varying,
    linked_resource_type character varying DEFAULT 'Spree::Linkable::Uri'::character varying,
    linked_resource_id bigint,
    code character varying,
    parent_id bigint,
    lft bigint NOT NULL,
    rgt bigint NOT NULL,
    depth integer DEFAULT 0 NOT NULL,
    menu_id bigint,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_menu_items OWNER TO postgres;

--
-- Name: spree_menu_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_menu_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_menu_items_id_seq OWNER TO postgres;

--
-- Name: spree_menu_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_menu_items_id_seq OWNED BY public.spree_menu_items.id;


--
-- Name: spree_menus; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_menus (
    id bigint NOT NULL,
    name character varying,
    location character varying,
    locale character varying,
    store_id bigint,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_menus OWNER TO postgres;

--
-- Name: spree_menus_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_menus_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_menus_id_seq OWNER TO postgres;

--
-- Name: spree_menus_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_menus_id_seq OWNED BY public.spree_menus.id;


--
-- Name: spree_oauth_access_grants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_oauth_access_grants (
    id bigint NOT NULL,
    resource_owner_id bigint NOT NULL,
    application_id bigint NOT NULL,
    token character varying NOT NULL,
    expires_in integer NOT NULL,
    redirect_uri text NOT NULL,
    created_at timestamp without time zone NOT NULL,
    revoked_at timestamp without time zone,
    scopes character varying,
    resource_owner_type character varying NOT NULL
);


ALTER TABLE public.spree_oauth_access_grants OWNER TO postgres;

--
-- Name: spree_oauth_access_grants_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_oauth_access_grants_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_oauth_access_grants_id_seq OWNER TO postgres;

--
-- Name: spree_oauth_access_grants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_oauth_access_grants_id_seq OWNED BY public.spree_oauth_access_grants.id;


--
-- Name: spree_oauth_access_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_oauth_access_tokens (
    id bigint NOT NULL,
    resource_owner_id bigint,
    application_id bigint,
    token character varying NOT NULL,
    refresh_token character varying,
    expires_in integer,
    revoked_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL,
    scopes character varying,
    previous_refresh_token character varying DEFAULT ''::character varying NOT NULL,
    resource_owner_type character varying
);


ALTER TABLE public.spree_oauth_access_tokens OWNER TO postgres;

--
-- Name: spree_oauth_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_oauth_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_oauth_access_tokens_id_seq OWNER TO postgres;

--
-- Name: spree_oauth_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_oauth_access_tokens_id_seq OWNED BY public.spree_oauth_access_tokens.id;


--
-- Name: spree_oauth_applications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_oauth_applications (
    id bigint NOT NULL,
    name character varying NOT NULL,
    uid character varying NOT NULL,
    secret character varying NOT NULL,
    redirect_uri text NOT NULL,
    scopes character varying DEFAULT ''::character varying NOT NULL,
    confidential boolean DEFAULT true NOT NULL,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_oauth_applications OWNER TO postgres;

--
-- Name: spree_oauth_applications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_oauth_applications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_oauth_applications_id_seq OWNER TO postgres;

--
-- Name: spree_oauth_applications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_oauth_applications_id_seq OWNED BY public.spree_oauth_applications.id;


--
-- Name: spree_option_type_prototypes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_option_type_prototypes (
    id bigint NOT NULL,
    prototype_id bigint,
    option_type_id bigint,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_option_type_prototypes OWNER TO postgres;

--
-- Name: spree_option_type_prototypes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_option_type_prototypes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_option_type_prototypes_id_seq OWNER TO postgres;

--
-- Name: spree_option_type_prototypes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_option_type_prototypes_id_seq OWNED BY public.spree_option_type_prototypes.id;


--
-- Name: spree_option_type_translations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_option_type_translations (
    id bigint NOT NULL,
    name character varying,
    presentation character varying,
    locale character varying NOT NULL,
    spree_option_type_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_option_type_translations OWNER TO postgres;

--
-- Name: spree_option_type_translations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_option_type_translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_option_type_translations_id_seq OWNER TO postgres;

--
-- Name: spree_option_type_translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_option_type_translations_id_seq OWNED BY public.spree_option_type_translations.id;


--
-- Name: spree_option_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_option_types (
    id bigint NOT NULL,
    name character varying(100),
    presentation character varying(100),
    "position" integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    filterable boolean DEFAULT true NOT NULL,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_option_types OWNER TO postgres;

--
-- Name: spree_option_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_option_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_option_types_id_seq OWNER TO postgres;

--
-- Name: spree_option_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_option_types_id_seq OWNED BY public.spree_option_types.id;


--
-- Name: spree_option_value_translations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_option_value_translations (
    id bigint NOT NULL,
    name character varying,
    presentation character varying,
    locale character varying NOT NULL,
    spree_option_value_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_option_value_translations OWNER TO postgres;

--
-- Name: spree_option_value_translations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_option_value_translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_option_value_translations_id_seq OWNER TO postgres;

--
-- Name: spree_option_value_translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_option_value_translations_id_seq OWNED BY public.spree_option_value_translations.id;


--
-- Name: spree_option_value_variants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_option_value_variants (
    id bigint NOT NULL,
    variant_id bigint,
    option_value_id bigint,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_option_value_variants OWNER TO postgres;

--
-- Name: spree_option_value_variants_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_option_value_variants_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_option_value_variants_id_seq OWNER TO postgres;

--
-- Name: spree_option_value_variants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_option_value_variants_id_seq OWNED BY public.spree_option_value_variants.id;


--
-- Name: spree_option_values; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_option_values (
    id bigint NOT NULL,
    "position" integer,
    name character varying,
    presentation character varying,
    option_type_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_option_values OWNER TO postgres;

--
-- Name: spree_option_values_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_option_values_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_option_values_id_seq OWNER TO postgres;

--
-- Name: spree_option_values_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_option_values_id_seq OWNED BY public.spree_option_values.id;


--
-- Name: spree_order_promotions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_order_promotions (
    id bigint NOT NULL,
    order_id bigint,
    promotion_id bigint,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_order_promotions OWNER TO postgres;

--
-- Name: spree_order_promotions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_order_promotions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_order_promotions_id_seq OWNER TO postgres;

--
-- Name: spree_order_promotions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_order_promotions_id_seq OWNED BY public.spree_order_promotions.id;


--
-- Name: spree_orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_orders (
    id bigint NOT NULL,
    number character varying(32),
    item_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    total numeric(10,2) DEFAULT 0.0 NOT NULL,
    state character varying,
    adjustment_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    user_id bigint,
    completed_at timestamp without time zone,
    bill_address_id bigint,
    ship_address_id bigint,
    payment_total numeric(10,2) DEFAULT 0.0,
    shipment_state character varying,
    payment_state character varying,
    email character varying,
    special_instructions text,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    currency character varying,
    last_ip_address character varying,
    created_by_id bigint,
    shipment_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    additional_tax_total numeric(10,2) DEFAULT 0.0,
    promo_total numeric(10,2) DEFAULT 0.0,
    channel character varying DEFAULT 'spree'::character varying,
    included_tax_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    item_count integer DEFAULT 0,
    approver_id bigint,
    approved_at timestamp without time zone,
    confirmation_delivered boolean DEFAULT false,
    considered_risky boolean DEFAULT false,
    token character varying,
    canceled_at timestamp without time zone,
    canceler_id bigint,
    store_id bigint,
    state_lock_version integer DEFAULT 0 NOT NULL,
    taxable_adjustment_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    non_taxable_adjustment_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    store_owner_notification_delivered boolean,
    public_metadata jsonb,
    private_metadata jsonb,
    internal_note text
);


ALTER TABLE public.spree_orders OWNER TO postgres;

--
-- Name: spree_orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_orders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_orders_id_seq OWNER TO postgres;

--
-- Name: spree_orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_orders_id_seq OWNED BY public.spree_orders.id;


--
-- Name: spree_payment_capture_events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_payment_capture_events (
    id bigint NOT NULL,
    amount numeric(10,2) DEFAULT 0.0,
    payment_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_payment_capture_events OWNER TO postgres;

--
-- Name: spree_payment_capture_events_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_payment_capture_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_payment_capture_events_id_seq OWNER TO postgres;

--
-- Name: spree_payment_capture_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_payment_capture_events_id_seq OWNED BY public.spree_payment_capture_events.id;


--
-- Name: spree_payment_methods; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_payment_methods (
    id bigint NOT NULL,
    type character varying,
    name character varying,
    description text,
    active boolean DEFAULT true,
    deleted_at timestamp without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    display_on character varying DEFAULT 'both'::character varying,
    auto_capture boolean,
    preferences text,
    "position" integer DEFAULT 0,
    public_metadata jsonb,
    private_metadata jsonb,
    settings jsonb
);


ALTER TABLE public.spree_payment_methods OWNER TO postgres;

--
-- Name: spree_payment_methods_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_payment_methods_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_payment_methods_id_seq OWNER TO postgres;

--
-- Name: spree_payment_methods_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_payment_methods_id_seq OWNED BY public.spree_payment_methods.id;


--
-- Name: spree_payment_methods_stores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_payment_methods_stores (
    payment_method_id bigint,
    store_id bigint
);


ALTER TABLE public.spree_payment_methods_stores OWNER TO postgres;

--
-- Name: spree_payment_sources; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_payment_sources (
    id bigint NOT NULL,
    gateway_payment_profile_id character varying,
    type character varying,
    payment_method_id bigint,
    user_id bigint,
    public_metadata jsonb,
    private_metadata jsonb,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_payment_sources OWNER TO postgres;

--
-- Name: spree_payment_sources_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_payment_sources_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_payment_sources_id_seq OWNER TO postgres;

--
-- Name: spree_payment_sources_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_payment_sources_id_seq OWNED BY public.spree_payment_sources.id;


--
-- Name: spree_payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_payments (
    id bigint NOT NULL,
    amount numeric(10,2) DEFAULT 0.0 NOT NULL,
    order_id bigint,
    source_type character varying,
    source_id bigint,
    payment_method_id bigint,
    state character varying,
    response_code character varying,
    avs_response character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    number character varying,
    cvv_response_code character varying,
    cvv_response_message character varying,
    public_metadata jsonb,
    private_metadata jsonb,
    intent_client_key character varying
);


ALTER TABLE public.spree_payments OWNER TO postgres;

--
-- Name: spree_payments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_payments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_payments_id_seq OWNER TO postgres;

--
-- Name: spree_payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_payments_id_seq OWNED BY public.spree_payments.id;


--
-- Name: spree_preferences; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_preferences (
    id bigint NOT NULL,
    value text,
    key character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_preferences OWNER TO postgres;

--
-- Name: spree_preferences_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_preferences_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_preferences_id_seq OWNER TO postgres;

--
-- Name: spree_preferences_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_preferences_id_seq OWNED BY public.spree_preferences.id;


--
-- Name: spree_prices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_prices (
    id bigint NOT NULL,
    variant_id bigint NOT NULL,
    amount numeric(10,2),
    currency character varying,
    deleted_at timestamp without time zone,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    compare_at_amount numeric(10,2)
);


ALTER TABLE public.spree_prices OWNER TO postgres;

--
-- Name: spree_prices_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_prices_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_prices_id_seq OWNER TO postgres;

--
-- Name: spree_prices_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_prices_id_seq OWNED BY public.spree_prices.id;


--
-- Name: spree_product_option_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_product_option_types (
    id bigint NOT NULL,
    "position" integer,
    product_id bigint,
    option_type_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_product_option_types OWNER TO postgres;

--
-- Name: spree_product_option_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_product_option_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_product_option_types_id_seq OWNER TO postgres;

--
-- Name: spree_product_option_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_product_option_types_id_seq OWNED BY public.spree_product_option_types.id;


--
-- Name: spree_product_promotion_rules; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_product_promotion_rules (
    id bigint NOT NULL,
    product_id bigint,
    promotion_rule_id bigint,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_product_promotion_rules OWNER TO postgres;

--
-- Name: spree_product_promotion_rules_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_product_promotion_rules_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_product_promotion_rules_id_seq OWNER TO postgres;

--
-- Name: spree_product_promotion_rules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_product_promotion_rules_id_seq OWNED BY public.spree_product_promotion_rules.id;


--
-- Name: spree_product_properties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_product_properties (
    id bigint NOT NULL,
    value character varying,
    product_id bigint,
    property_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    "position" integer DEFAULT 0,
    show_property boolean DEFAULT true,
    filter_param character varying
);


ALTER TABLE public.spree_product_properties OWNER TO postgres;

--
-- Name: spree_product_properties_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_product_properties_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_product_properties_id_seq OWNER TO postgres;

--
-- Name: spree_product_properties_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_product_properties_id_seq OWNED BY public.spree_product_properties.id;


--
-- Name: spree_product_property_translations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_product_property_translations (
    id bigint NOT NULL,
    value character varying,
    filter_param character varying,
    locale character varying NOT NULL,
    spree_product_property_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_product_property_translations OWNER TO postgres;

--
-- Name: spree_product_property_translations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_product_property_translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_product_property_translations_id_seq OWNER TO postgres;

--
-- Name: spree_product_property_translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_product_property_translations_id_seq OWNED BY public.spree_product_property_translations.id;


--
-- Name: spree_product_translations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_product_translations (
    id bigint NOT NULL,
    name character varying,
    description text,
    locale character varying NOT NULL,
    spree_product_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    meta_description text,
    meta_keywords character varying,
    meta_title character varying,
    slug character varying,
    deleted_at timestamp without time zone
);


ALTER TABLE public.spree_product_translations OWNER TO postgres;

--
-- Name: spree_product_translations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_product_translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_product_translations_id_seq OWNER TO postgres;

--
-- Name: spree_product_translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_product_translations_id_seq OWNED BY public.spree_product_translations.id;


--
-- Name: spree_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_products (
    id bigint NOT NULL,
    name character varying DEFAULT ''::character varying,
    description text,
    available_on timestamp without time zone,
    deleted_at timestamp without time zone,
    slug character varying,
    meta_description text,
    meta_keywords character varying,
    tax_category_id bigint,
    shipping_category_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    promotionable boolean DEFAULT true,
    meta_title character varying,
    discontinue_on timestamp without time zone,
    public_metadata jsonb,
    private_metadata jsonb,
    status character varying DEFAULT 'draft'::character varying NOT NULL,
    make_active_at timestamp without time zone
);


ALTER TABLE public.spree_products OWNER TO postgres;

--
-- Name: spree_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_products_id_seq OWNER TO postgres;

--
-- Name: spree_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_products_id_seq OWNED BY public.spree_products.id;


--
-- Name: spree_products_stores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_products_stores (
    id bigint NOT NULL,
    product_id bigint,
    store_id bigint,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_products_stores OWNER TO postgres;

--
-- Name: spree_products_stores_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_products_stores_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_products_stores_id_seq OWNER TO postgres;

--
-- Name: spree_products_stores_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_products_stores_id_seq OWNED BY public.spree_products_stores.id;


--
-- Name: spree_products_taxons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_products_taxons (
    id bigint NOT NULL,
    product_id bigint,
    taxon_id bigint,
    "position" integer,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_products_taxons OWNER TO postgres;

--
-- Name: spree_products_taxons_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_products_taxons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_products_taxons_id_seq OWNER TO postgres;

--
-- Name: spree_products_taxons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_products_taxons_id_seq OWNED BY public.spree_products_taxons.id;


--
-- Name: spree_promotion_action_line_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_promotion_action_line_items (
    id bigint NOT NULL,
    promotion_action_id bigint,
    variant_id bigint,
    quantity integer DEFAULT 1,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_promotion_action_line_items OWNER TO postgres;

--
-- Name: spree_promotion_action_line_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_promotion_action_line_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_promotion_action_line_items_id_seq OWNER TO postgres;

--
-- Name: spree_promotion_action_line_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_promotion_action_line_items_id_seq OWNED BY public.spree_promotion_action_line_items.id;


--
-- Name: spree_promotion_actions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_promotion_actions (
    id bigint NOT NULL,
    promotion_id bigint,
    "position" integer,
    type character varying,
    deleted_at timestamp without time zone,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_promotion_actions OWNER TO postgres;

--
-- Name: spree_promotion_actions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_promotion_actions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_promotion_actions_id_seq OWNER TO postgres;

--
-- Name: spree_promotion_actions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_promotion_actions_id_seq OWNED BY public.spree_promotion_actions.id;


--
-- Name: spree_promotion_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_promotion_categories (
    id bigint NOT NULL,
    name character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    code character varying
);


ALTER TABLE public.spree_promotion_categories OWNER TO postgres;

--
-- Name: spree_promotion_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_promotion_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_promotion_categories_id_seq OWNER TO postgres;

--
-- Name: spree_promotion_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_promotion_categories_id_seq OWNED BY public.spree_promotion_categories.id;


--
-- Name: spree_promotion_rule_taxons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_promotion_rule_taxons (
    id bigint NOT NULL,
    taxon_id bigint,
    promotion_rule_id bigint,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_promotion_rule_taxons OWNER TO postgres;

--
-- Name: spree_promotion_rule_taxons_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_promotion_rule_taxons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_promotion_rule_taxons_id_seq OWNER TO postgres;

--
-- Name: spree_promotion_rule_taxons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_promotion_rule_taxons_id_seq OWNED BY public.spree_promotion_rule_taxons.id;


--
-- Name: spree_promotion_rule_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_promotion_rule_users (
    id bigint NOT NULL,
    user_id bigint,
    promotion_rule_id bigint,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_promotion_rule_users OWNER TO postgres;

--
-- Name: spree_promotion_rule_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_promotion_rule_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_promotion_rule_users_id_seq OWNER TO postgres;

--
-- Name: spree_promotion_rule_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_promotion_rule_users_id_seq OWNED BY public.spree_promotion_rule_users.id;


--
-- Name: spree_promotion_rules; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_promotion_rules (
    id bigint NOT NULL,
    promotion_id bigint,
    user_id bigint,
    product_group_id bigint,
    type character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    code character varying,
    preferences text
);


ALTER TABLE public.spree_promotion_rules OWNER TO postgres;

--
-- Name: spree_promotion_rules_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_promotion_rules_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_promotion_rules_id_seq OWNER TO postgres;

--
-- Name: spree_promotion_rules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_promotion_rules_id_seq OWNED BY public.spree_promotion_rules.id;


--
-- Name: spree_promotions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_promotions (
    id bigint NOT NULL,
    description character varying,
    expires_at timestamp without time zone,
    starts_at timestamp without time zone,
    name character varying,
    type character varying,
    usage_limit integer,
    match_policy character varying DEFAULT 'all'::character varying,
    code character varying,
    advertise boolean DEFAULT false,
    path character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    promotion_category_id bigint,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_promotions OWNER TO postgres;

--
-- Name: spree_promotions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_promotions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_promotions_id_seq OWNER TO postgres;

--
-- Name: spree_promotions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_promotions_id_seq OWNED BY public.spree_promotions.id;


--
-- Name: spree_promotions_stores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_promotions_stores (
    id bigint NOT NULL,
    promotion_id bigint,
    store_id bigint,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_promotions_stores OWNER TO postgres;

--
-- Name: spree_promotions_stores_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_promotions_stores_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_promotions_stores_id_seq OWNER TO postgres;

--
-- Name: spree_promotions_stores_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_promotions_stores_id_seq OWNED BY public.spree_promotions_stores.id;


--
-- Name: spree_properties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_properties (
    id bigint NOT NULL,
    name character varying,
    presentation character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    filterable boolean DEFAULT false NOT NULL,
    filter_param character varying,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_properties OWNER TO postgres;

--
-- Name: spree_properties_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_properties_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_properties_id_seq OWNER TO postgres;

--
-- Name: spree_properties_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_properties_id_seq OWNED BY public.spree_properties.id;


--
-- Name: spree_property_prototypes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_property_prototypes (
    id bigint NOT NULL,
    prototype_id bigint,
    property_id bigint,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_property_prototypes OWNER TO postgres;

--
-- Name: spree_property_prototypes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_property_prototypes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_property_prototypes_id_seq OWNER TO postgres;

--
-- Name: spree_property_prototypes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_property_prototypes_id_seq OWNED BY public.spree_property_prototypes.id;


--
-- Name: spree_property_translations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_property_translations (
    id bigint NOT NULL,
    name character varying,
    presentation character varying,
    filter_param character varying,
    locale character varying NOT NULL,
    spree_property_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_property_translations OWNER TO postgres;

--
-- Name: spree_property_translations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_property_translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_property_translations_id_seq OWNER TO postgres;

--
-- Name: spree_property_translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_property_translations_id_seq OWNED BY public.spree_property_translations.id;


--
-- Name: spree_prototype_taxons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_prototype_taxons (
    id bigint NOT NULL,
    taxon_id bigint,
    prototype_id bigint,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_prototype_taxons OWNER TO postgres;

--
-- Name: spree_prototype_taxons_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_prototype_taxons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_prototype_taxons_id_seq OWNER TO postgres;

--
-- Name: spree_prototype_taxons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_prototype_taxons_id_seq OWNED BY public.spree_prototype_taxons.id;


--
-- Name: spree_prototypes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_prototypes (
    id bigint NOT NULL,
    name character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_prototypes OWNER TO postgres;

--
-- Name: spree_prototypes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_prototypes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_prototypes_id_seq OWNER TO postgres;

--
-- Name: spree_prototypes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_prototypes_id_seq OWNED BY public.spree_prototypes.id;


--
-- Name: spree_refund_reasons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_refund_reasons (
    id bigint NOT NULL,
    name character varying,
    active boolean DEFAULT true,
    mutable boolean DEFAULT true,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_refund_reasons OWNER TO postgres;

--
-- Name: spree_refund_reasons_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_refund_reasons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_refund_reasons_id_seq OWNER TO postgres;

--
-- Name: spree_refund_reasons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_refund_reasons_id_seq OWNED BY public.spree_refund_reasons.id;


--
-- Name: spree_refunds; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_refunds (
    id bigint NOT NULL,
    payment_id bigint,
    amount numeric(10,2) DEFAULT 0.0 NOT NULL,
    transaction_id character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    refund_reason_id bigint,
    reimbursement_id bigint,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_refunds OWNER TO postgres;

--
-- Name: spree_refunds_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_refunds_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_refunds_id_seq OWNER TO postgres;

--
-- Name: spree_refunds_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_refunds_id_seq OWNED BY public.spree_refunds.id;


--
-- Name: spree_reimbursement_credits; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_reimbursement_credits (
    id bigint NOT NULL,
    amount numeric(10,2) DEFAULT 0.0 NOT NULL,
    reimbursement_id bigint,
    creditable_id bigint,
    creditable_type character varying,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_reimbursement_credits OWNER TO postgres;

--
-- Name: spree_reimbursement_credits_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_reimbursement_credits_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_reimbursement_credits_id_seq OWNER TO postgres;

--
-- Name: spree_reimbursement_credits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_reimbursement_credits_id_seq OWNED BY public.spree_reimbursement_credits.id;


--
-- Name: spree_reimbursement_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_reimbursement_types (
    id bigint NOT NULL,
    name character varying,
    active boolean DEFAULT true,
    mutable boolean DEFAULT true,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    type character varying
);


ALTER TABLE public.spree_reimbursement_types OWNER TO postgres;

--
-- Name: spree_reimbursement_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_reimbursement_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_reimbursement_types_id_seq OWNER TO postgres;

--
-- Name: spree_reimbursement_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_reimbursement_types_id_seq OWNED BY public.spree_reimbursement_types.id;


--
-- Name: spree_reimbursements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_reimbursements (
    id bigint NOT NULL,
    number character varying,
    reimbursement_status character varying,
    customer_return_id bigint,
    order_id bigint,
    total numeric(10,2),
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_reimbursements OWNER TO postgres;

--
-- Name: spree_reimbursements_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_reimbursements_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_reimbursements_id_seq OWNER TO postgres;

--
-- Name: spree_reimbursements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_reimbursements_id_seq OWNED BY public.spree_reimbursements.id;


--
-- Name: spree_return_authorization_reasons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_return_authorization_reasons (
    id bigint NOT NULL,
    name character varying,
    active boolean DEFAULT true,
    mutable boolean DEFAULT true,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_return_authorization_reasons OWNER TO postgres;

--
-- Name: spree_return_authorization_reasons_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_return_authorization_reasons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_return_authorization_reasons_id_seq OWNER TO postgres;

--
-- Name: spree_return_authorization_reasons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_return_authorization_reasons_id_seq OWNED BY public.spree_return_authorization_reasons.id;


--
-- Name: spree_return_authorizations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_return_authorizations (
    id bigint NOT NULL,
    number character varying,
    state character varying,
    order_id bigint,
    memo text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    stock_location_id bigint,
    return_authorization_reason_id bigint
);


ALTER TABLE public.spree_return_authorizations OWNER TO postgres;

--
-- Name: spree_return_authorizations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_return_authorizations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_return_authorizations_id_seq OWNER TO postgres;

--
-- Name: spree_return_authorizations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_return_authorizations_id_seq OWNED BY public.spree_return_authorizations.id;


--
-- Name: spree_return_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_return_items (
    id bigint NOT NULL,
    return_authorization_id bigint,
    inventory_unit_id bigint,
    exchange_variant_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    pre_tax_amount numeric(12,4) DEFAULT 0.0 NOT NULL,
    included_tax_total numeric(12,4) DEFAULT 0.0 NOT NULL,
    additional_tax_total numeric(12,4) DEFAULT 0.0 NOT NULL,
    reception_status character varying,
    acceptance_status character varying,
    customer_return_id bigint,
    reimbursement_id bigint,
    acceptance_status_errors text,
    preferred_reimbursement_type_id bigint,
    override_reimbursement_type_id bigint,
    resellable boolean DEFAULT true NOT NULL
);


ALTER TABLE public.spree_return_items OWNER TO postgres;

--
-- Name: spree_return_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_return_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_return_items_id_seq OWNER TO postgres;

--
-- Name: spree_return_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_return_items_id_seq OWNED BY public.spree_return_items.id;


--
-- Name: spree_role_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_role_users (
    id bigint NOT NULL,
    role_id bigint,
    user_id bigint,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_role_users OWNER TO postgres;

--
-- Name: spree_role_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_role_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_role_users_id_seq OWNER TO postgres;

--
-- Name: spree_role_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_role_users_id_seq OWNED BY public.spree_role_users.id;


--
-- Name: spree_roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_roles (
    id bigint NOT NULL,
    name character varying,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_roles OWNER TO postgres;

--
-- Name: spree_roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_roles_id_seq OWNER TO postgres;

--
-- Name: spree_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_roles_id_seq OWNED BY public.spree_roles.id;


--
-- Name: spree_shipments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_shipments (
    id bigint NOT NULL,
    tracking character varying,
    number character varying,
    cost numeric(10,2) DEFAULT 0.0,
    shipped_at timestamp without time zone,
    order_id bigint,
    address_id bigint,
    state character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    stock_location_id bigint,
    adjustment_total numeric(10,2) DEFAULT 0.0,
    additional_tax_total numeric(10,2) DEFAULT 0.0,
    promo_total numeric(10,2) DEFAULT 0.0,
    included_tax_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    pre_tax_amount numeric(12,4) DEFAULT 0.0 NOT NULL,
    taxable_adjustment_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    non_taxable_adjustment_total numeric(10,2) DEFAULT 0.0 NOT NULL,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_shipments OWNER TO postgres;

--
-- Name: spree_shipments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_shipments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_shipments_id_seq OWNER TO postgres;

--
-- Name: spree_shipments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_shipments_id_seq OWNED BY public.spree_shipments.id;


--
-- Name: spree_shipping_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_shipping_categories (
    id bigint NOT NULL,
    name character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_shipping_categories OWNER TO postgres;

--
-- Name: spree_shipping_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_shipping_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_shipping_categories_id_seq OWNER TO postgres;

--
-- Name: spree_shipping_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_shipping_categories_id_seq OWNED BY public.spree_shipping_categories.id;


--
-- Name: spree_shipping_method_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_shipping_method_categories (
    id bigint NOT NULL,
    shipping_method_id bigint NOT NULL,
    shipping_category_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_shipping_method_categories OWNER TO postgres;

--
-- Name: spree_shipping_method_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_shipping_method_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_shipping_method_categories_id_seq OWNER TO postgres;

--
-- Name: spree_shipping_method_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_shipping_method_categories_id_seq OWNED BY public.spree_shipping_method_categories.id;


--
-- Name: spree_shipping_method_zones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_shipping_method_zones (
    id bigint NOT NULL,
    shipping_method_id bigint,
    zone_id bigint,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.spree_shipping_method_zones OWNER TO postgres;

--
-- Name: spree_shipping_method_zones_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_shipping_method_zones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_shipping_method_zones_id_seq OWNER TO postgres;

--
-- Name: spree_shipping_method_zones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_shipping_method_zones_id_seq OWNED BY public.spree_shipping_method_zones.id;


--
-- Name: spree_shipping_methods; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_shipping_methods (
    id bigint NOT NULL,
    name character varying,
    display_on character varying,
    deleted_at timestamp without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    tracking_url character varying,
    admin_name character varying,
    tax_category_id bigint,
    code character varying,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_shipping_methods OWNER TO postgres;

--
-- Name: spree_shipping_methods_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_shipping_methods_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_shipping_methods_id_seq OWNER TO postgres;

--
-- Name: spree_shipping_methods_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_shipping_methods_id_seq OWNED BY public.spree_shipping_methods.id;


--
-- Name: spree_shipping_rates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_shipping_rates (
    id bigint NOT NULL,
    shipment_id bigint,
    shipping_method_id bigint,
    selected boolean DEFAULT false,
    cost numeric(8,2) DEFAULT 0.0,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    tax_rate_id bigint
);


ALTER TABLE public.spree_shipping_rates OWNER TO postgres;

--
-- Name: spree_shipping_rates_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_shipping_rates_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_shipping_rates_id_seq OWNER TO postgres;

--
-- Name: spree_shipping_rates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_shipping_rates_id_seq OWNED BY public.spree_shipping_rates.id;


--
-- Name: spree_state_changes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_state_changes (
    id bigint NOT NULL,
    name character varying,
    previous_state character varying,
    stateful_id bigint,
    user_id bigint,
    stateful_type character varying,
    next_state character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_state_changes OWNER TO postgres;

--
-- Name: spree_state_changes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_state_changes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_state_changes_id_seq OWNER TO postgres;

--
-- Name: spree_state_changes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_state_changes_id_seq OWNED BY public.spree_state_changes.id;


--
-- Name: spree_states; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_states (
    id bigint NOT NULL,
    name character varying,
    abbr character varying,
    country_id bigint,
    updated_at timestamp without time zone,
    created_at timestamp without time zone
);


ALTER TABLE public.spree_states OWNER TO postgres;

--
-- Name: spree_states_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_states_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_states_id_seq OWNER TO postgres;

--
-- Name: spree_states_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_states_id_seq OWNED BY public.spree_states.id;


--
-- Name: spree_stock_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_stock_items (
    id bigint NOT NULL,
    stock_location_id bigint,
    variant_id bigint,
    count_on_hand integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    backorderable boolean DEFAULT false,
    deleted_at timestamp without time zone,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_stock_items OWNER TO postgres;

--
-- Name: spree_stock_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_stock_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_stock_items_id_seq OWNER TO postgres;

--
-- Name: spree_stock_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_stock_items_id_seq OWNED BY public.spree_stock_items.id;


--
-- Name: spree_stock_locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_stock_locations (
    id bigint NOT NULL,
    name character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    "default" boolean DEFAULT false NOT NULL,
    address1 character varying,
    address2 character varying,
    city character varying,
    state_id bigint,
    state_name character varying,
    country_id bigint,
    zipcode character varying,
    phone character varying,
    active boolean DEFAULT true,
    backorderable_default boolean DEFAULT false,
    propagate_all_variants boolean DEFAULT false,
    admin_name character varying
);


ALTER TABLE public.spree_stock_locations OWNER TO postgres;

--
-- Name: spree_stock_locations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_stock_locations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_stock_locations_id_seq OWNER TO postgres;

--
-- Name: spree_stock_locations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_stock_locations_id_seq OWNED BY public.spree_stock_locations.id;


--
-- Name: spree_stock_movements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_stock_movements (
    id bigint NOT NULL,
    stock_item_id bigint,
    quantity integer DEFAULT 0,
    action character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    originator_type character varying,
    originator_id bigint
);


ALTER TABLE public.spree_stock_movements OWNER TO postgres;

--
-- Name: spree_stock_movements_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_stock_movements_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_stock_movements_id_seq OWNER TO postgres;

--
-- Name: spree_stock_movements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_stock_movements_id_seq OWNED BY public.spree_stock_movements.id;


--
-- Name: spree_stock_transfers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_stock_transfers (
    id bigint NOT NULL,
    type character varying,
    reference character varying,
    source_location_id bigint,
    destination_location_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    number character varying,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_stock_transfers OWNER TO postgres;

--
-- Name: spree_stock_transfers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_stock_transfers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_stock_transfers_id_seq OWNER TO postgres;

--
-- Name: spree_stock_transfers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_stock_transfers_id_seq OWNED BY public.spree_stock_transfers.id;


--
-- Name: spree_store_credit_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_store_credit_categories (
    id bigint NOT NULL,
    name character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_store_credit_categories OWNER TO postgres;

--
-- Name: spree_store_credit_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_store_credit_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_store_credit_categories_id_seq OWNER TO postgres;

--
-- Name: spree_store_credit_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_store_credit_categories_id_seq OWNED BY public.spree_store_credit_categories.id;


--
-- Name: spree_store_credit_events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_store_credit_events (
    id bigint NOT NULL,
    store_credit_id bigint NOT NULL,
    action character varying NOT NULL,
    amount numeric(8,2),
    authorization_code character varying NOT NULL,
    user_total_amount numeric(8,2) DEFAULT 0.0 NOT NULL,
    originator_id bigint,
    originator_type character varying,
    deleted_at timestamp without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_store_credit_events OWNER TO postgres;

--
-- Name: spree_store_credit_events_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_store_credit_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_store_credit_events_id_seq OWNER TO postgres;

--
-- Name: spree_store_credit_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_store_credit_events_id_seq OWNED BY public.spree_store_credit_events.id;


--
-- Name: spree_store_credit_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_store_credit_types (
    id bigint NOT NULL,
    name character varying,
    priority integer,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_store_credit_types OWNER TO postgres;

--
-- Name: spree_store_credit_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_store_credit_types_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_store_credit_types_id_seq OWNER TO postgres;

--
-- Name: spree_store_credit_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_store_credit_types_id_seq OWNED BY public.spree_store_credit_types.id;


--
-- Name: spree_store_credits; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_store_credits (
    id bigint NOT NULL,
    user_id bigint,
    category_id bigint,
    created_by_id bigint,
    amount numeric(8,2) DEFAULT 0.0 NOT NULL,
    amount_used numeric(8,2) DEFAULT 0.0 NOT NULL,
    memo text,
    deleted_at timestamp without time zone,
    currency character varying,
    amount_authorized numeric(8,2) DEFAULT 0.0 NOT NULL,
    originator_id bigint,
    originator_type character varying,
    type_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    store_id bigint,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_store_credits OWNER TO postgres;

--
-- Name: spree_store_credits_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_store_credits_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_store_credits_id_seq OWNER TO postgres;

--
-- Name: spree_store_credits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_store_credits_id_seq OWNED BY public.spree_store_credits.id;


--
-- Name: spree_store_translations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_store_translations (
    id bigint NOT NULL,
    name character varying,
    meta_description text,
    meta_keywords text,
    seo_title character varying,
    facebook character varying,
    twitter character varying,
    instagram character varying,
    customer_support_email character varying,
    description text,
    address text,
    contact_phone character varying,
    new_order_notifications_email character varying,
    locale character varying NOT NULL,
    spree_store_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    deleted_at timestamp without time zone
);


ALTER TABLE public.spree_store_translations OWNER TO postgres;

--
-- Name: spree_store_translations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_store_translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_store_translations_id_seq OWNER TO postgres;

--
-- Name: spree_store_translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_store_translations_id_seq OWNED BY public.spree_store_translations.id;


--
-- Name: spree_stores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_stores (
    id bigint NOT NULL,
    name character varying,
    url character varying,
    meta_description text,
    meta_keywords text,
    seo_title character varying,
    mail_from_address character varying,
    default_currency character varying,
    code character varying,
    "default" boolean DEFAULT false NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    supported_currencies character varying,
    facebook character varying,
    twitter character varying,
    instagram character varying,
    default_locale character varying,
    customer_support_email character varying,
    default_country_id bigint,
    description text,
    address text,
    contact_phone character varying,
    new_order_notifications_email character varying,
    checkout_zone_id bigint,
    seo_robots character varying,
    supported_locales character varying,
    deleted_at timestamp without time zone,
    settings jsonb
);


ALTER TABLE public.spree_stores OWNER TO postgres;

--
-- Name: spree_stores_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_stores_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_stores_id_seq OWNER TO postgres;

--
-- Name: spree_stores_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_stores_id_seq OWNED BY public.spree_stores.id;


--
-- Name: spree_tax_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_tax_categories (
    id bigint NOT NULL,
    name character varying,
    description character varying,
    is_default boolean DEFAULT false,
    deleted_at timestamp without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    tax_code character varying
);


ALTER TABLE public.spree_tax_categories OWNER TO postgres;

--
-- Name: spree_tax_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_tax_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_tax_categories_id_seq OWNER TO postgres;

--
-- Name: spree_tax_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_tax_categories_id_seq OWNED BY public.spree_tax_categories.id;


--
-- Name: spree_tax_rates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_tax_rates (
    id bigint NOT NULL,
    amount numeric(8,5),
    zone_id bigint,
    tax_category_id bigint,
    included_in_price boolean DEFAULT false,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    name character varying,
    show_rate_in_label boolean DEFAULT true,
    deleted_at timestamp without time zone,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_tax_rates OWNER TO postgres;

--
-- Name: spree_tax_rates_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_tax_rates_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_tax_rates_id_seq OWNER TO postgres;

--
-- Name: spree_tax_rates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_tax_rates_id_seq OWNED BY public.spree_tax_rates.id;


--
-- Name: spree_taxon_translations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_taxon_translations (
    id bigint NOT NULL,
    name character varying,
    description text,
    locale character varying NOT NULL,
    spree_taxon_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    meta_title character varying,
    meta_description character varying,
    meta_keywords character varying,
    permalink character varying
);


ALTER TABLE public.spree_taxon_translations OWNER TO postgres;

--
-- Name: spree_taxon_translations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_taxon_translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_taxon_translations_id_seq OWNER TO postgres;

--
-- Name: spree_taxon_translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_taxon_translations_id_seq OWNED BY public.spree_taxon_translations.id;


--
-- Name: spree_taxonomies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_taxonomies (
    id bigint NOT NULL,
    name character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    "position" integer DEFAULT 0,
    store_id bigint,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_taxonomies OWNER TO postgres;

--
-- Name: spree_taxonomies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_taxonomies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_taxonomies_id_seq OWNER TO postgres;

--
-- Name: spree_taxonomies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_taxonomies_id_seq OWNED BY public.spree_taxonomies.id;


--
-- Name: spree_taxonomy_translations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_taxonomy_translations (
    id bigint NOT NULL,
    name character varying,
    locale character varying NOT NULL,
    spree_taxonomy_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_taxonomy_translations OWNER TO postgres;

--
-- Name: spree_taxonomy_translations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_taxonomy_translations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_taxonomy_translations_id_seq OWNER TO postgres;

--
-- Name: spree_taxonomy_translations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_taxonomy_translations_id_seq OWNED BY public.spree_taxonomy_translations.id;


--
-- Name: spree_taxons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_taxons (
    id bigint NOT NULL,
    parent_id bigint,
    "position" integer DEFAULT 0,
    name character varying,
    permalink character varying,
    taxonomy_id bigint,
    lft bigint,
    rgt bigint,
    description text,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    meta_title character varying,
    meta_description character varying,
    meta_keywords character varying,
    depth integer,
    hide_from_nav boolean DEFAULT false,
    public_metadata jsonb,
    private_metadata jsonb
);


ALTER TABLE public.spree_taxons OWNER TO postgres;

--
-- Name: spree_taxons_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_taxons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_taxons_id_seq OWNER TO postgres;

--
-- Name: spree_taxons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_taxons_id_seq OWNED BY public.spree_taxons.id;


--
-- Name: spree_trackers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_trackers (
    id bigint NOT NULL,
    analytics_id character varying,
    active boolean DEFAULT true,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    engine integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.spree_trackers OWNER TO postgres;

--
-- Name: spree_trackers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_trackers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_trackers_id_seq OWNER TO postgres;

--
-- Name: spree_trackers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_trackers_id_seq OWNED BY public.spree_trackers.id;


--
-- Name: spree_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_users (
    id bigint NOT NULL,
    encrypted_password character varying(128),
    password_salt character varying(128),
    email character varying,
    remember_token character varying,
    persistence_token character varying,
    reset_password_token character varying,
    perishable_token character varying,
    sign_in_count integer DEFAULT 0 NOT NULL,
    failed_attempts integer DEFAULT 0 NOT NULL,
    last_request_at timestamp without time zone,
    current_sign_in_at timestamp without time zone,
    last_sign_in_at timestamp without time zone,
    current_sign_in_ip character varying,
    last_sign_in_ip character varying,
    login character varying,
    ship_address_id bigint,
    bill_address_id bigint,
    authentication_token character varying,
    unlock_token character varying,
    locked_at timestamp without time zone,
    reset_password_sent_at timestamp without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    public_metadata jsonb,
    private_metadata jsonb,
    first_name character varying,
    last_name character varying,
    selected_locale character varying,
    spree_api_key character varying(48),
    remember_created_at timestamp without time zone,
    deleted_at timestamp without time zone,
    confirmation_token character varying,
    confirmed_at timestamp without time zone,
    confirmation_sent_at timestamp without time zone
);


ALTER TABLE public.spree_users OWNER TO postgres;

--
-- Name: spree_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_users_id_seq OWNER TO postgres;

--
-- Name: spree_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_users_id_seq OWNED BY public.spree_users.id;


--
-- Name: spree_variants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_variants (
    id bigint NOT NULL,
    sku character varying DEFAULT ''::character varying NOT NULL,
    weight numeric(8,2) DEFAULT 0.0,
    height numeric(8,2),
    width numeric(8,2),
    depth numeric(8,2),
    deleted_at timestamp without time zone,
    is_master boolean DEFAULT false,
    product_id bigint,
    cost_price numeric(10,2),
    "position" integer,
    cost_currency character varying,
    track_inventory boolean DEFAULT true,
    tax_category_id bigint,
    updated_at timestamp without time zone NOT NULL,
    discontinue_on timestamp without time zone,
    created_at timestamp without time zone NOT NULL,
    public_metadata jsonb,
    private_metadata jsonb,
    barcode character varying
);


ALTER TABLE public.spree_variants OWNER TO postgres;

--
-- Name: spree_variants_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_variants_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_variants_id_seq OWNER TO postgres;

--
-- Name: spree_variants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_variants_id_seq OWNED BY public.spree_variants.id;


--
-- Name: spree_webhooks_events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_webhooks_events (
    id bigint NOT NULL,
    execution_time integer,
    name character varying NOT NULL,
    request_errors character varying,
    response_code character varying,
    subscriber_id bigint NOT NULL,
    success boolean,
    url character varying NOT NULL,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_webhooks_events OWNER TO postgres;

--
-- Name: spree_webhooks_events_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_webhooks_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_webhooks_events_id_seq OWNER TO postgres;

--
-- Name: spree_webhooks_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_webhooks_events_id_seq OWNED BY public.spree_webhooks_events.id;


--
-- Name: spree_webhooks_subscribers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_webhooks_subscribers (
    id bigint NOT NULL,
    url character varying NOT NULL,
    active boolean DEFAULT false,
    subscriptions jsonb,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL,
    secret_key character varying NOT NULL
);


ALTER TABLE public.spree_webhooks_subscribers OWNER TO postgres;

--
-- Name: spree_webhooks_subscribers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_webhooks_subscribers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_webhooks_subscribers_id_seq OWNER TO postgres;

--
-- Name: spree_webhooks_subscribers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_webhooks_subscribers_id_seq OWNED BY public.spree_webhooks_subscribers.id;


--
-- Name: spree_wished_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_wished_items (
    id bigint NOT NULL,
    variant_id bigint,
    wishlist_id bigint,
    quantity integer DEFAULT 1 NOT NULL,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_wished_items OWNER TO postgres;

--
-- Name: spree_wished_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_wished_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_wished_items_id_seq OWNER TO postgres;

--
-- Name: spree_wished_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_wished_items_id_seq OWNED BY public.spree_wished_items.id;


--
-- Name: spree_wishlists; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_wishlists (
    id bigint NOT NULL,
    user_id bigint,
    store_id bigint,
    name character varying,
    token character varying NOT NULL,
    is_private boolean DEFAULT true NOT NULL,
    is_default boolean DEFAULT false NOT NULL,
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);


ALTER TABLE public.spree_wishlists OWNER TO postgres;

--
-- Name: spree_wishlists_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_wishlists_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_wishlists_id_seq OWNER TO postgres;

--
-- Name: spree_wishlists_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_wishlists_id_seq OWNED BY public.spree_wishlists.id;


--
-- Name: spree_zone_members; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_zone_members (
    id bigint NOT NULL,
    zoneable_type character varying,
    zoneable_id bigint,
    zone_id bigint,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.spree_zone_members OWNER TO postgres;

--
-- Name: spree_zone_members_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_zone_members_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_zone_members_id_seq OWNER TO postgres;

--
-- Name: spree_zone_members_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_zone_members_id_seq OWNED BY public.spree_zone_members.id;


--
-- Name: spree_zones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.spree_zones (
    id bigint NOT NULL,
    name character varying,
    description character varying,
    default_tax boolean DEFAULT false,
    zone_members_count integer DEFAULT 0,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    kind character varying DEFAULT 'state'::character varying
);


ALTER TABLE public.spree_zones OWNER TO postgres;

--
-- Name: spree_zones_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.spree_zones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spree_zones_id_seq OWNER TO postgres;

--
-- Name: spree_zones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.spree_zones_id_seq OWNED BY public.spree_zones.id;


--
-- Name: action_mailbox_inbound_emails id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.action_mailbox_inbound_emails ALTER COLUMN id SET DEFAULT nextval('public.action_mailbox_inbound_emails_id_seq'::regclass);


--
-- Name: action_text_rich_texts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.action_text_rich_texts ALTER COLUMN id SET DEFAULT nextval('public.action_text_rich_texts_id_seq'::regclass);


--
-- Name: active_storage_attachments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN id SET DEFAULT nextval('public.active_storage_attachments_id_seq'::regclass);


--
-- Name: active_storage_blobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN id SET DEFAULT nextval('public.active_storage_blobs_id_seq'::regclass);


--
-- Name: active_storage_variant_records id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN id SET DEFAULT nextval('public.active_storage_variant_records_id_seq'::regclass);


--
-- Name: friendly_id_slugs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.friendly_id_slugs ALTER COLUMN id SET DEFAULT nextval('public.friendly_id_slugs_id_seq'::regclass);


--
-- Name: spree_addresses id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_addresses ALTER COLUMN id SET DEFAULT nextval('public.spree_addresses_id_seq'::regclass);


--
-- Name: spree_adjustments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_adjustments ALTER COLUMN id SET DEFAULT nextval('public.spree_adjustments_id_seq'::regclass);


--
-- Name: spree_assets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_assets ALTER COLUMN id SET DEFAULT nextval('public.spree_assets_id_seq'::regclass);


--
-- Name: spree_calculators id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_calculators ALTER COLUMN id SET DEFAULT nextval('public.spree_calculators_id_seq'::regclass);


--
-- Name: spree_checks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_checks ALTER COLUMN id SET DEFAULT nextval('public.spree_checks_id_seq'::regclass);


--
-- Name: spree_cms_pages id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_cms_pages ALTER COLUMN id SET DEFAULT nextval('public.spree_cms_pages_id_seq'::regclass);


--
-- Name: spree_cms_sections id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_cms_sections ALTER COLUMN id SET DEFAULT nextval('public.spree_cms_sections_id_seq'::regclass);


--
-- Name: spree_countries id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_countries ALTER COLUMN id SET DEFAULT nextval('public.spree_countries_id_seq'::regclass);


--
-- Name: spree_credit_cards id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_credit_cards ALTER COLUMN id SET DEFAULT nextval('public.spree_credit_cards_id_seq'::regclass);


--
-- Name: spree_customer_returns id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_customer_returns ALTER COLUMN id SET DEFAULT nextval('public.spree_customer_returns_id_seq'::regclass);


--
-- Name: spree_data_feeds id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_data_feeds ALTER COLUMN id SET DEFAULT nextval('public.spree_data_feeds_id_seq'::regclass);


--
-- Name: spree_digital_links id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_digital_links ALTER COLUMN id SET DEFAULT nextval('public.spree_digital_links_id_seq'::regclass);


--
-- Name: spree_digitals id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_digitals ALTER COLUMN id SET DEFAULT nextval('public.spree_digitals_id_seq'::regclass);


--
-- Name: spree_gateways id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_gateways ALTER COLUMN id SET DEFAULT nextval('public.spree_gateways_id_seq'::regclass);


--
-- Name: spree_inventory_units id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_inventory_units ALTER COLUMN id SET DEFAULT nextval('public.spree_inventory_units_id_seq'::regclass);


--
-- Name: spree_line_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_line_items ALTER COLUMN id SET DEFAULT nextval('public.spree_line_items_id_seq'::regclass);


--
-- Name: spree_log_entries id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_log_entries ALTER COLUMN id SET DEFAULT nextval('public.spree_log_entries_id_seq'::regclass);


--
-- Name: spree_menu_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_menu_items ALTER COLUMN id SET DEFAULT nextval('public.spree_menu_items_id_seq'::regclass);


--
-- Name: spree_menus id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_menus ALTER COLUMN id SET DEFAULT nextval('public.spree_menus_id_seq'::regclass);


--
-- Name: spree_oauth_access_grants id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_oauth_access_grants ALTER COLUMN id SET DEFAULT nextval('public.spree_oauth_access_grants_id_seq'::regclass);


--
-- Name: spree_oauth_access_tokens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_oauth_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.spree_oauth_access_tokens_id_seq'::regclass);


--
-- Name: spree_oauth_applications id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_oauth_applications ALTER COLUMN id SET DEFAULT nextval('public.spree_oauth_applications_id_seq'::regclass);


--
-- Name: spree_option_type_prototypes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_type_prototypes ALTER COLUMN id SET DEFAULT nextval('public.spree_option_type_prototypes_id_seq'::regclass);


--
-- Name: spree_option_type_translations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_type_translations ALTER COLUMN id SET DEFAULT nextval('public.spree_option_type_translations_id_seq'::regclass);


--
-- Name: spree_option_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_types ALTER COLUMN id SET DEFAULT nextval('public.spree_option_types_id_seq'::regclass);


--
-- Name: spree_option_value_translations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_value_translations ALTER COLUMN id SET DEFAULT nextval('public.spree_option_value_translations_id_seq'::regclass);


--
-- Name: spree_option_value_variants id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_value_variants ALTER COLUMN id SET DEFAULT nextval('public.spree_option_value_variants_id_seq'::regclass);


--
-- Name: spree_option_values id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_values ALTER COLUMN id SET DEFAULT nextval('public.spree_option_values_id_seq'::regclass);


--
-- Name: spree_order_promotions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_order_promotions ALTER COLUMN id SET DEFAULT nextval('public.spree_order_promotions_id_seq'::regclass);


--
-- Name: spree_orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_orders ALTER COLUMN id SET DEFAULT nextval('public.spree_orders_id_seq'::regclass);


--
-- Name: spree_payment_capture_events id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_payment_capture_events ALTER COLUMN id SET DEFAULT nextval('public.spree_payment_capture_events_id_seq'::regclass);


--
-- Name: spree_payment_methods id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_payment_methods ALTER COLUMN id SET DEFAULT nextval('public.spree_payment_methods_id_seq'::regclass);


--
-- Name: spree_payment_sources id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_payment_sources ALTER COLUMN id SET DEFAULT nextval('public.spree_payment_sources_id_seq'::regclass);


--
-- Name: spree_payments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_payments ALTER COLUMN id SET DEFAULT nextval('public.spree_payments_id_seq'::regclass);


--
-- Name: spree_preferences id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_preferences ALTER COLUMN id SET DEFAULT nextval('public.spree_preferences_id_seq'::regclass);


--
-- Name: spree_prices id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_prices ALTER COLUMN id SET DEFAULT nextval('public.spree_prices_id_seq'::regclass);


--
-- Name: spree_product_option_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_option_types ALTER COLUMN id SET DEFAULT nextval('public.spree_product_option_types_id_seq'::regclass);


--
-- Name: spree_product_promotion_rules id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_promotion_rules ALTER COLUMN id SET DEFAULT nextval('public.spree_product_promotion_rules_id_seq'::regclass);


--
-- Name: spree_product_properties id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_properties ALTER COLUMN id SET DEFAULT nextval('public.spree_product_properties_id_seq'::regclass);


--
-- Name: spree_product_property_translations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_property_translations ALTER COLUMN id SET DEFAULT nextval('public.spree_product_property_translations_id_seq'::regclass);


--
-- Name: spree_product_translations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_translations ALTER COLUMN id SET DEFAULT nextval('public.spree_product_translations_id_seq'::regclass);


--
-- Name: spree_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_products ALTER COLUMN id SET DEFAULT nextval('public.spree_products_id_seq'::regclass);


--
-- Name: spree_products_stores id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_products_stores ALTER COLUMN id SET DEFAULT nextval('public.spree_products_stores_id_seq'::regclass);


--
-- Name: spree_products_taxons id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_products_taxons ALTER COLUMN id SET DEFAULT nextval('public.spree_products_taxons_id_seq'::regclass);


--
-- Name: spree_promotion_action_line_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_action_line_items ALTER COLUMN id SET DEFAULT nextval('public.spree_promotion_action_line_items_id_seq'::regclass);


--
-- Name: spree_promotion_actions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_actions ALTER COLUMN id SET DEFAULT nextval('public.spree_promotion_actions_id_seq'::regclass);


--
-- Name: spree_promotion_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_categories ALTER COLUMN id SET DEFAULT nextval('public.spree_promotion_categories_id_seq'::regclass);


--
-- Name: spree_promotion_rule_taxons id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_rule_taxons ALTER COLUMN id SET DEFAULT nextval('public.spree_promotion_rule_taxons_id_seq'::regclass);


--
-- Name: spree_promotion_rule_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_rule_users ALTER COLUMN id SET DEFAULT nextval('public.spree_promotion_rule_users_id_seq'::regclass);


--
-- Name: spree_promotion_rules id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_rules ALTER COLUMN id SET DEFAULT nextval('public.spree_promotion_rules_id_seq'::regclass);


--
-- Name: spree_promotions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotions ALTER COLUMN id SET DEFAULT nextval('public.spree_promotions_id_seq'::regclass);


--
-- Name: spree_promotions_stores id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotions_stores ALTER COLUMN id SET DEFAULT nextval('public.spree_promotions_stores_id_seq'::regclass);


--
-- Name: spree_properties id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_properties ALTER COLUMN id SET DEFAULT nextval('public.spree_properties_id_seq'::regclass);


--
-- Name: spree_property_prototypes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_property_prototypes ALTER COLUMN id SET DEFAULT nextval('public.spree_property_prototypes_id_seq'::regclass);


--
-- Name: spree_property_translations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_property_translations ALTER COLUMN id SET DEFAULT nextval('public.spree_property_translations_id_seq'::regclass);


--
-- Name: spree_prototype_taxons id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_prototype_taxons ALTER COLUMN id SET DEFAULT nextval('public.spree_prototype_taxons_id_seq'::regclass);


--
-- Name: spree_prototypes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_prototypes ALTER COLUMN id SET DEFAULT nextval('public.spree_prototypes_id_seq'::regclass);


--
-- Name: spree_refund_reasons id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_refund_reasons ALTER COLUMN id SET DEFAULT nextval('public.spree_refund_reasons_id_seq'::regclass);


--
-- Name: spree_refunds id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_refunds ALTER COLUMN id SET DEFAULT nextval('public.spree_refunds_id_seq'::regclass);


--
-- Name: spree_reimbursement_credits id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_reimbursement_credits ALTER COLUMN id SET DEFAULT nextval('public.spree_reimbursement_credits_id_seq'::regclass);


--
-- Name: spree_reimbursement_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_reimbursement_types ALTER COLUMN id SET DEFAULT nextval('public.spree_reimbursement_types_id_seq'::regclass);


--
-- Name: spree_reimbursements id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_reimbursements ALTER COLUMN id SET DEFAULT nextval('public.spree_reimbursements_id_seq'::regclass);


--
-- Name: spree_return_authorization_reasons id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_return_authorization_reasons ALTER COLUMN id SET DEFAULT nextval('public.spree_return_authorization_reasons_id_seq'::regclass);


--
-- Name: spree_return_authorizations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_return_authorizations ALTER COLUMN id SET DEFAULT nextval('public.spree_return_authorizations_id_seq'::regclass);


--
-- Name: spree_return_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_return_items ALTER COLUMN id SET DEFAULT nextval('public.spree_return_items_id_seq'::regclass);


--
-- Name: spree_role_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_role_users ALTER COLUMN id SET DEFAULT nextval('public.spree_role_users_id_seq'::regclass);


--
-- Name: spree_roles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_roles ALTER COLUMN id SET DEFAULT nextval('public.spree_roles_id_seq'::regclass);


--
-- Name: spree_shipments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipments ALTER COLUMN id SET DEFAULT nextval('public.spree_shipments_id_seq'::regclass);


--
-- Name: spree_shipping_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipping_categories ALTER COLUMN id SET DEFAULT nextval('public.spree_shipping_categories_id_seq'::regclass);


--
-- Name: spree_shipping_method_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipping_method_categories ALTER COLUMN id SET DEFAULT nextval('public.spree_shipping_method_categories_id_seq'::regclass);


--
-- Name: spree_shipping_method_zones id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipping_method_zones ALTER COLUMN id SET DEFAULT nextval('public.spree_shipping_method_zones_id_seq'::regclass);


--
-- Name: spree_shipping_methods id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipping_methods ALTER COLUMN id SET DEFAULT nextval('public.spree_shipping_methods_id_seq'::regclass);


--
-- Name: spree_shipping_rates id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipping_rates ALTER COLUMN id SET DEFAULT nextval('public.spree_shipping_rates_id_seq'::regclass);


--
-- Name: spree_state_changes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_state_changes ALTER COLUMN id SET DEFAULT nextval('public.spree_state_changes_id_seq'::regclass);


--
-- Name: spree_states id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_states ALTER COLUMN id SET DEFAULT nextval('public.spree_states_id_seq'::regclass);


--
-- Name: spree_stock_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_stock_items ALTER COLUMN id SET DEFAULT nextval('public.spree_stock_items_id_seq'::regclass);


--
-- Name: spree_stock_locations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_stock_locations ALTER COLUMN id SET DEFAULT nextval('public.spree_stock_locations_id_seq'::regclass);


--
-- Name: spree_stock_movements id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_stock_movements ALTER COLUMN id SET DEFAULT nextval('public.spree_stock_movements_id_seq'::regclass);


--
-- Name: spree_stock_transfers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_stock_transfers ALTER COLUMN id SET DEFAULT nextval('public.spree_stock_transfers_id_seq'::regclass);


--
-- Name: spree_store_credit_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_credit_categories ALTER COLUMN id SET DEFAULT nextval('public.spree_store_credit_categories_id_seq'::regclass);


--
-- Name: spree_store_credit_events id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_credit_events ALTER COLUMN id SET DEFAULT nextval('public.spree_store_credit_events_id_seq'::regclass);


--
-- Name: spree_store_credit_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_credit_types ALTER COLUMN id SET DEFAULT nextval('public.spree_store_credit_types_id_seq'::regclass);


--
-- Name: spree_store_credits id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_credits ALTER COLUMN id SET DEFAULT nextval('public.spree_store_credits_id_seq'::regclass);


--
-- Name: spree_store_translations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_translations ALTER COLUMN id SET DEFAULT nextval('public.spree_store_translations_id_seq'::regclass);


--
-- Name: spree_stores id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_stores ALTER COLUMN id SET DEFAULT nextval('public.spree_stores_id_seq'::regclass);


--
-- Name: spree_tax_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_tax_categories ALTER COLUMN id SET DEFAULT nextval('public.spree_tax_categories_id_seq'::regclass);


--
-- Name: spree_tax_rates id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_tax_rates ALTER COLUMN id SET DEFAULT nextval('public.spree_tax_rates_id_seq'::regclass);


--
-- Name: spree_taxon_translations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_taxon_translations ALTER COLUMN id SET DEFAULT nextval('public.spree_taxon_translations_id_seq'::regclass);


--
-- Name: spree_taxonomies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_taxonomies ALTER COLUMN id SET DEFAULT nextval('public.spree_taxonomies_id_seq'::regclass);


--
-- Name: spree_taxonomy_translations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_taxonomy_translations ALTER COLUMN id SET DEFAULT nextval('public.spree_taxonomy_translations_id_seq'::regclass);


--
-- Name: spree_taxons id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_taxons ALTER COLUMN id SET DEFAULT nextval('public.spree_taxons_id_seq'::regclass);


--
-- Name: spree_trackers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_trackers ALTER COLUMN id SET DEFAULT nextval('public.spree_trackers_id_seq'::regclass);


--
-- Name: spree_users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_users ALTER COLUMN id SET DEFAULT nextval('public.spree_users_id_seq'::regclass);


--
-- Name: spree_variants id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_variants ALTER COLUMN id SET DEFAULT nextval('public.spree_variants_id_seq'::regclass);


--
-- Name: spree_webhooks_events id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_webhooks_events ALTER COLUMN id SET DEFAULT nextval('public.spree_webhooks_events_id_seq'::regclass);


--
-- Name: spree_webhooks_subscribers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_webhooks_subscribers ALTER COLUMN id SET DEFAULT nextval('public.spree_webhooks_subscribers_id_seq'::regclass);


--
-- Name: spree_wished_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_wished_items ALTER COLUMN id SET DEFAULT nextval('public.spree_wished_items_id_seq'::regclass);


--
-- Name: spree_wishlists id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_wishlists ALTER COLUMN id SET DEFAULT nextval('public.spree_wishlists_id_seq'::regclass);


--
-- Name: spree_zone_members id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_zone_members ALTER COLUMN id SET DEFAULT nextval('public.spree_zone_members_id_seq'::regclass);


--
-- Name: spree_zones id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_zones ALTER COLUMN id SET DEFAULT nextval('public.spree_zones_id_seq'::regclass);


--
-- Data for Name: action_mailbox_inbound_emails; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.action_mailbox_inbound_emails (id, status, message_id, message_checksum, created_at, updated_at) FROM stdin;
\.


--
-- Name: action_mailbox_inbound_emails_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.action_mailbox_inbound_emails_id_seq', 1, false);


--
-- Data for Name: action_text_rich_texts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.action_text_rich_texts (id, name, body, record_type, record_id, created_at, updated_at) FROM stdin;
\.


--
-- Name: action_text_rich_texts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.action_text_rich_texts_id_seq', 1, false);


--
-- Data for Name: active_storage_attachments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.active_storage_attachments (id, name, record_type, record_id, blob_id, created_at) FROM stdin;
\.


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.active_storage_attachments_id_seq', 1, false);


--
-- Data for Name: active_storage_blobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.active_storage_blobs (id, key, filename, content_type, metadata, service_name, byte_size, checksum, created_at) FROM stdin;
\.


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.active_storage_blobs_id_seq', 1, false);


--
-- Data for Name: active_storage_variant_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.active_storage_variant_records (id, blob_id, variation_digest) FROM stdin;
\.


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.active_storage_variant_records_id_seq', 1, false);


--
-- Data for Name: ar_internal_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ar_internal_metadata (key, value, created_at, updated_at) FROM stdin;
environment	development	2023-09-22 18:09:20.062108	2023-09-22 18:09:20.062108
\.


--
-- Data for Name: friendly_id_slugs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.friendly_id_slugs (id, slug, sluggable_id, sluggable_type, scope, created_at, deleted_at, locale) FROM stdin;
1	categories	1	Spree::Taxon	\N	2023-09-22 18:17:13.92739	\N	en
2	categories/men	2	Spree::Taxon	\N	2023-09-22 18:17:14.967632	\N	en
3	categories/women	3	Spree::Taxon	\N	2023-09-22 18:17:15.120058	\N	en
4	categories/sportswear	4	Spree::Taxon	\N	2023-09-22 18:17:15.364672	\N	en
5	categories/men/shirts	5	Spree::Taxon	\N	2023-09-22 18:17:15.493827	\N	en
6	categories/men/t-shirts	6	Spree::Taxon	\N	2023-09-22 18:17:15.549311	\N	en
7	categories/men/sweaters	7	Spree::Taxon	\N	2023-09-22 18:17:15.616757	\N	en
8	categories/men/jackets-and-coats	8	Spree::Taxon	\N	2023-09-22 18:17:15.684485	\N	en
9	categories/women/skirts	9	Spree::Taxon	\N	2023-09-22 18:17:15.746582	\N	en
10	categories/women/dresses	10	Spree::Taxon	\N	2023-09-22 18:17:15.812352	\N	en
11	categories/women/shirts-and-blouses	11	Spree::Taxon	\N	2023-09-22 18:17:15.871467	\N	en
12	categories/women/sweaters	12	Spree::Taxon	\N	2023-09-22 18:17:15.936171	\N	en
13	categories/women/tops-and-t-shirts	13	Spree::Taxon	\N	2023-09-22 18:17:15.999537	\N	en
14	categories/women/jackets-and-coats	14	Spree::Taxon	\N	2023-09-22 18:17:16.06436	\N	en
15	categories/sportswear/tops	15	Spree::Taxon	\N	2023-09-22 18:17:16.128829	\N	en
16	categories/sportswear/sweatshirts	16	Spree::Taxon	\N	2023-09-22 18:17:16.194356	\N	en
17	categories/sportswear/pants	17	Spree::Taxon	\N	2023-09-22 18:17:16.253499	\N	en
18	categories/new	18	Spree::Taxon	\N	2023-09-22 18:17:16.307928	\N	en
19	categories/bestsellers	19	Spree::Taxon	\N	2023-09-22 18:17:16.364359	\N	en
20	categories/trending	20	Spree::Taxon	\N	2023-09-22 18:17:16.422368	\N	en
21	categories/streetstyle	21	Spree::Taxon	\N	2023-09-22 18:17:16.484978	\N	en
22	categories/summer-sale	22	Spree::Taxon	\N	2023-09-22 18:17:16.543671	\N	en
23	categories/new-collection	23	Spree::Taxon	\N	2023-09-22 18:17:16.604203	\N	en
24	categories/new-collection/summer-2023	24	Spree::Taxon	\N	2023-09-22 18:17:16.666858	\N	en
25	categories/special-offers	25	Spree::Taxon	\N	2023-09-22 18:17:16.72556	\N	en
26	categories/special-offers/30-percent-off	26	Spree::Taxon	\N	2023-09-22 18:17:16.782293	\N	en
27	denim-shirt	1	Spree::Product	\N	2023-09-22 18:17:17.047537	\N	en
28	checked-shirt	2	Spree::Product	\N	2023-09-22 18:17:17.226773	\N	en
29	covered-placket-shirt	3	Spree::Product	\N	2023-09-22 18:17:17.406802	\N	en
30	slim-fit-shirt	4	Spree::Product	\N	2023-09-22 18:17:17.584583	\N	en
31	short-sleeve-shirt	5	Spree::Product	\N	2023-09-22 18:17:17.759403	\N	en
32	printed-short-sleeve-shirt	6	Spree::Product	\N	2023-09-22 18:17:18.010231	\N	en
33	regular-shirt	7	Spree::Product	\N	2023-09-22 18:17:18.190894	\N	en
34	checked-slim-fit-shirt	8	Spree::Product	\N	2023-09-22 18:17:18.37036	\N	en
35	dotted-shirt	9	Spree::Product	\N	2023-09-22 18:17:18.548834	\N	en
36	linen-shirt	10	Spree::Product	\N	2023-09-22 18:17:18.720559	\N	en
37	regular-shirt-with-rolled-up-sleeves	11	Spree::Product	\N	2023-09-22 18:17:18.895645	\N	en
38	polo-t-shirt	12	Spree::Product	\N	2023-09-22 18:17:19.07061	\N	en
39	long-sleeve-t-shirt	13	Spree::Product	\N	2023-09-22 18:17:19.239711	\N	en
40	3-4-sleeve-t-shirt	14	Spree::Product	\N	2023-09-22 18:17:19.412463	\N	en
41	t-shirt-with-holes	15	Spree::Product	\N	2023-09-22 18:17:19.580652	\N	en
42	raw-edge-t-shirt	16	Spree::Product	\N	2023-09-22 18:17:19.826156	\N	en
43	v-neck-t-shirt	17	Spree::Product	\N	2023-09-22 18:17:20.00563	\N	en
44	tank-top	18	Spree::Product	\N	2023-09-22 18:17:20.180684	\N	en
45	basic-t-shirt	19	Spree::Product	\N	2023-09-22 18:17:20.350828	\N	en
46	high-neck-sweater	20	Spree::Product	\N	2023-09-22 18:17:20.530633	\N	en
47	stripped-jumper	21	Spree::Product	\N	2023-09-22 18:17:20.707085	\N	en
48	long-sleeve-jumper-with-pocket	22	Spree::Product	\N	2023-09-22 18:17:20.87849	\N	en
49	jumper	23	Spree::Product	\N	2023-09-22 18:17:21.053966	\N	en
50	long-sleeve-sweatshirt	24	Spree::Product	\N	2023-09-22 18:17:21.234437	\N	en
51	hoodie	25	Spree::Product	\N	2023-09-22 18:17:21.406438	\N	en
52	zipped-high-neck-sweater	26	Spree::Product	\N	2023-09-22 18:17:21.661516	\N	en
53	long-sleeve-jumper	27	Spree::Product	\N	2023-09-22 18:17:21.844359	\N	en
54	suede-biker-jacket	28	Spree::Product	\N	2023-09-22 18:17:22.026629	\N	en
55	hooded-jacket	29	Spree::Product	\N	2023-09-22 18:17:22.206836	\N	en
56	anorak-with-hood	30	Spree::Product	\N	2023-09-22 18:17:22.38035	\N	en
57	denim-jacket	31	Spree::Product	\N	2023-09-22 18:17:22.554989	\N	en
58	wool-blend-short-coat	32	Spree::Product	\N	2023-09-22 18:17:22.731551	\N	en
59	down-jacket-with-hood	33	Spree::Product	\N	2023-09-22 18:17:22.907081	\N	en
60	wool-blend-coat	34	Spree::Product	\N	2023-09-22 18:17:23.081031	\N	en
61	jacket-with-liner	35	Spree::Product	\N	2023-09-22 18:17:23.25711	\N	en
62	flared-midi-skirt	36	Spree::Product	\N	2023-09-22 18:17:23.521561	\N	en
63	midi-skirt-with-bottoms	37	Spree::Product	\N	2023-09-22 18:17:23.700554	\N	en
64	fitted-skirt	38	Spree::Product	\N	2023-09-22 18:17:23.884455	\N	en
65	a-line-suede-skirt	39	Spree::Product	\N	2023-09-22 18:17:24.066566	\N	en
66	leather-skirt-with-lacing	40	Spree::Product	\N	2023-09-22 18:17:24.251238	\N	en
67	flared-skirt	41	Spree::Product	\N	2023-09-22 18:17:24.432745	\N	en
68	skater-skirt	42	Spree::Product	\N	2023-09-22 18:17:24.611107	\N	en
69	skater-short-skirt	43	Spree::Product	\N	2023-09-22 18:17:24.792156	\N	en
70	floral-flared-skirt	44	Spree::Product	\N	2023-09-22 18:17:24.971117	\N	en
71	pleated-skirt-2	45	Spree::Product	\N	2023-09-22 18:17:25.148309	\N	en
72	floral-wrap-dress	46	Spree::Product	\N	2023-09-22 18:17:25.409124	\N	en
73	v-neck-floral-maxi-dress	47	Spree::Product	\N	2023-09-22 18:17:25.588833	\N	en
74	flared-dress	48	Spree::Product	\N	2023-09-22 18:17:25.77102	\N	en
75	elegant-flared-dress	49	Spree::Product	\N	2023-09-22 18:17:25.955553	\N	en
76	long-sleeve-knitted-dress	50	Spree::Product	\N	2023-09-22 18:17:26.139137	\N	en
77	striped-shirt-dress	51	Spree::Product	\N	2023-09-22 18:17:26.314122	\N	en
78	printed-dress	52	Spree::Product	\N	2023-09-22 18:17:26.518538	\N	en
79	printed-slit-sleeves-dress	53	Spree::Product	\N	2023-09-22 18:17:26.696132	\N	en
80	dress-with-belt	54	Spree::Product	\N	2023-09-22 18:17:26.872162	\N	en
81	v-neck-floral-dress	55	Spree::Product	\N	2023-09-22 18:17:27.048399	\N	en
82	flounced-dress	56	Spree::Product	\N	2023-09-22 18:17:27.300813	\N	en
83	slit-maxi-dress	57	Spree::Product	\N	2023-09-22 18:17:27.483745	\N	en
84	semi-sheer-shirt-with-floral-cuffs	58	Spree::Product	\N	2023-09-22 18:17:27.660314	\N	en
85	striped-shirt	59	Spree::Product	\N	2023-09-22 18:17:27.826942	\N	en
86	v-neck-wide-shirt	60	Spree::Product	\N	2023-09-22 18:17:28.002165	\N	en
87	printed-wrapped-blouse	61	Spree::Product	\N	2023-09-22 18:17:28.179483	\N	en
88	pleated-sleeve-v-neck-shirt	62	Spree::Product	\N	2023-09-22 18:17:28.350379	\N	en
89	cotton-shirt	63	Spree::Product	\N	2023-09-22 18:17:28.527156	\N	en
90	blouse-with-wide-flounced-sleeve	64	Spree::Product	\N	2023-09-22 18:17:28.705915	\N	en
91	elegant-blouse-with-chocker	65	Spree::Product	\N	2023-09-22 18:17:28.868103	\N	en
92	floral-shirt	66	Spree::Product	\N	2023-09-22 18:17:29.121852	\N	en
93	semi-sheer-shirt-with-pockets	67	Spree::Product	\N	2023-09-22 18:17:29.298585	\N	en
94	v-neck-shirt	68	Spree::Product	\N	2023-09-22 18:17:29.472205	\N	en
95	printed-shirt	69	Spree::Product	\N	2023-09-22 18:17:29.643004	\N	en
96	asymmetric-sweater-with-wide-sleeves	70	Spree::Product	\N	2023-09-22 18:17:29.815885	\N	en
97	oversized-knitted-sweater	71	Spree::Product	\N	2023-09-22 18:17:29.9911	\N	en
98	oversized-sweatshirt	72	Spree::Product	\N	2023-09-22 18:17:30.161887	\N	en
99	knitted-high-neck-sweater	73	Spree::Product	\N	2023-09-22 18:17:30.336331	\N	en
100	knitted-v-neck-sweater	74	Spree::Product	\N	2023-09-22 18:17:30.511464	\N	en
101	cropped-fitted-sweater	75	Spree::Product	\N	2023-09-22 18:17:30.692919	\N	en
102	crop-top-with-tie	76	Spree::Product	\N	2023-09-22 18:17:30.937677	\N	en
103	printed-t-shirt	77	Spree::Product	\N	2023-09-22 18:17:31.112651	\N	en
104	scrappy-top	78	Spree::Product	\N	2023-09-22 18:17:31.285644	\N	en
105	pleated-sleeve-t-shirt	79	Spree::Product	\N	2023-09-22 18:17:31.457924	\N	en
106	scrappy-crop-top-with-tie	80	Spree::Product	\N	2023-09-22 18:17:31.63224	\N	en
107	crop-top	81	Spree::Product	\N	2023-09-22 18:17:31.81002	\N	en
108	loose-t-shirt-with-pocket-imitation	82	Spree::Product	\N	2023-09-22 18:17:31.984987	\N	en
109	sleeveless-loose-top	83	Spree::Product	\N	2023-09-22 18:17:32.158997	\N	en
110	basic-loose-t-shirt	84	Spree::Product	\N	2023-09-22 18:17:32.334602	\N	en
111	coat-with-pockets	85	Spree::Product	\N	2023-09-22 18:17:32.513197	\N	en
112	long-wool-blend-coat-with-belt	86	Spree::Product	\N	2023-09-22 18:17:32.765279	\N	en
113	asymmetric-coat	87	Spree::Product	\N	2023-09-22 18:17:32.936287	\N	en
114	long-coat-with-belt	88	Spree::Product	\N	2023-09-22 18:17:33.112622	\N	en
115	down-jacket	89	Spree::Product	\N	2023-09-22 18:17:33.285851	\N	en
116	zipped-jacket	90	Spree::Product	\N	2023-09-22 18:17:33.458501	\N	en
117	loose-fitted-jacket	91	Spree::Product	\N	2023-09-22 18:17:33.623487	\N	en
118	double-breasted-jacket	92	Spree::Product	\N	2023-09-22 18:17:33.795332	\N	en
119	leather-biker-jacket	93	Spree::Product	\N	2023-09-22 18:17:33.966982	\N	en
120	wool-blend-coat-with-belt	94	Spree::Product	\N	2023-09-22 18:17:34.140872	\N	en
121	denim-hooded-jacket	95	Spree::Product	\N	2023-09-22 18:17:34.316367	\N	en
122	bomber-jacket	96	Spree::Product	\N	2023-09-22 18:17:34.573623	\N	en
123	sports-bra-low-support	97	Spree::Product	\N	2023-09-22 18:17:34.750419	\N	en
124	long-sleeves-yoga-crop-top	98	Spree::Product	\N	2023-09-22 18:17:34.929302	\N	en
125	oversize-t-shirt-wrapped-on-back	99	Spree::Product	\N	2023-09-22 18:17:35.109825	\N	en
126	long-sleeves-crop-top	100	Spree::Product	\N	2023-09-22 18:17:35.289226	\N	en
127	laced-crop-top	101	Spree::Product	\N	2023-09-22 18:17:35.467141	\N	en
128	sports-bra-medium-support	102	Spree::Product	\N	2023-09-22 18:17:35.641073	\N	en
129	sports-bra	103	Spree::Product	\N	2023-09-22 18:17:35.820205	\N	en
130	sport-cropp-top	104	Spree::Product	\N	2023-09-22 18:17:36.000246	\N	en
131	running-sweatshirt	105	Spree::Product	\N	2023-09-22 18:17:36.17843	\N	en
132	lightweight-running-jacket	106	Spree::Product	\N	2023-09-22 18:17:36.437075	\N	en
133	oversize-sweatshirt	107	Spree::Product	\N	2023-09-22 18:17:36.615929	\N	en
134	sport-windproof-jacket	108	Spree::Product	\N	2023-09-22 18:17:36.794182	\N	en
135	sport-waistcoat	109	Spree::Product	\N	2023-09-22 18:17:36.972051	\N	en
136	shined-pants	110	Spree::Product	\N	2023-09-22 18:17:37.144602	\N	en
137	short-pants	111	Spree::Product	\N	2023-09-22 18:17:37.320828	\N	en
138	printed-pants-with-holes	112	Spree::Product	\N	2023-09-22 18:17:37.498666	\N	en
139	pants	113	Spree::Product	\N	2023-09-22 18:17:37.670529	\N	en
140	printed-pants	114	Spree::Product	\N	2023-09-22 18:17:37.842181	\N	en
141	high-waist-pants-with-pockets	115	Spree::Product	\N	2023-09-22 18:17:38.015274	\N	en
142	high-waist-pants	116	Spree::Product	\N	2023-09-22 18:17:38.271887	\N	en
\.


--
-- Name: friendly_id_slugs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.friendly_id_slugs_id_seq', 142, true);


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.schema_migrations (version) FROM stdin;
20230922180912
20230922180913
20230922180914
20230922180915
20230922180916
20230922180917
20230922180918
20230922180919
20230922180920
20230922180921
20230922180922
20230922180923
20230922180924
20230922180925
20230922180926
20230922180927
20230922180928
20230922180929
20230922180930
20230922180931
20230922180932
20230922180933
20230922180934
20230922180935
20230922180936
20230922180937
20230922180938
20230922180939
20230922180940
20230922180941
20230922180942
20230922180943
20230922180944
20230922180945
20230922180946
20230922180947
20230922180948
20230922180949
20230922180950
20230922180951
20230922180952
20230922180953
20230922180954
20230922180955
20230922180956
20230922180957
20230922180958
20230922180959
20230922180960
20230922180961
20230922180962
20230922180963
20230922180964
20230922180965
20230922180966
20230922180967
20230922180968
20230922180969
20230922180970
20230922180971
20230922180972
20230922180973
20230922180974
20230922180975
20230922180976
20230922180977
20230922180978
20230922180979
20230922180980
20230922180981
20230922180982
20230922180983
20230922180984
20230922180985
20230922180986
20230922180987
20230922180988
20230922180989
20230922180990
20230922180991
20230922180992
20230922180993
20230922180994
20230922180995
20230922180996
20230922180997
20230922180998
20230922180999
20230922181000
20230922181001
20230922181002
\.


--
-- Data for Name: spree_addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_addresses (id, firstname, lastname, address1, address2, city, zipcode, phone, state_name, alternative_phone, company, state_id, country_id, created_at, updated_at, user_id, deleted_at, label, public_metadata, private_metadata) FROM stdin;
1	Cordie	O'Connell	038 Dustin Terrace	Apt. 377	Kuhicmouth	16804	510.712.3564 x802	\N	\N	\N	516	224	2023-09-22 18:17:12.163288	2023-09-22 18:17:12.163288	\N	\N	\N	\N	\N
2	Patsy	Rolfson	783 Carissa Mountains	Suite 979	Hermannmouth	16804	1-999-461-8999 x821	\N	\N	\N	516	224	2023-09-22 18:17:12.174616	2023-09-22 18:17:12.174616	\N	\N	\N	\N	\N
\.


--
-- Name: spree_addresses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_addresses_id_seq', 2, true);


--
-- Data for Name: spree_adjustments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_adjustments (id, source_type, source_id, adjustable_type, adjustable_id, amount, label, mandatory, eligible, created_at, updated_at, state, order_id, included) FROM stdin;
1	Spree::TaxRate	1	Spree::Order	1	5.30	Tax	t	t	2023-09-22 18:18:28.768774	2023-09-22 18:18:28.894081	open	1	f
2	Spree::TaxRate	1	Spree::Order	2	5.30	Tax	t	t	2023-09-22 18:18:28.818034	2023-09-22 18:18:28.982882	open	2	f
\.


--
-- Name: spree_adjustments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_adjustments_id_seq', 2, true);


--
-- Data for Name: spree_assets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_assets (id, viewable_type, viewable_id, attachment_width, attachment_height, attachment_file_size, "position", attachment_content_type, attachment_file_name, type, attachment_updated_at, alt, created_at, updated_at, public_metadata, private_metadata) FROM stdin;
\.


--
-- Name: spree_assets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_assets_id_seq', 1, false);


--
-- Data for Name: spree_calculators; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_calculators (id, type, calculable_type, calculable_id, created_at, updated_at, preferences, deleted_at) FROM stdin;
1	Spree::Calculator::Shipping::FlatRate	Spree::ShippingMethod	1	2023-09-22 18:17:13.38652	2023-09-22 18:17:13.533961	---\n:amount: 5\n:currency: USD\n	\N
4	Spree::Calculator::Shipping::FlatRate	Spree::ShippingMethod	4	2023-09-22 18:17:13.489297	2023-09-22 18:17:13.548431	---\n:amount: 5\n:currency: USD\n	\N
3	Spree::Calculator::Shipping::FlatRate	Spree::ShippingMethod	3	2023-09-22 18:17:13.469728	2023-09-22 18:17:13.561644	---\n:amount: 15\n:currency: USD\n	\N
2	Spree::Calculator::Shipping::FlatRate	Spree::ShippingMethod	2	2023-09-22 18:17:13.448614	2023-09-22 18:17:13.573884	---\n:amount: 10\n:currency: USD\n	\N
5	Spree::Calculator::Shipping::FlatRate	Spree::ShippingMethod	5	2023-09-22 18:17:13.509961	2023-09-22 18:17:13.586265	---\n:amount: 8\n:currency: EUR\n	\N
6	Spree::Calculator::DefaultTax	Spree::TaxRate	1	2023-09-22 18:17:13.634043	2023-09-22 18:17:13.640941	\N	\N
\.


--
-- Name: spree_calculators_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_calculators_id_seq', 6, true);


--
-- Data for Name: spree_checks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_checks (id, payment_method_id, user_id, account_holder_name, account_holder_type, routing_number, account_number, account_type, status, last_digits, gateway_customer_profile_id, gateway_payment_profile_id, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Name: spree_checks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_checks_id_seq', 1, false);


--
-- Data for Name: spree_cms_pages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_cms_pages (id, title, meta_title, content, meta_description, visible, slug, type, locale, deleted_at, store_id, created_at, updated_at) FROM stdin;
1	About Us	\N	Deleniti quos voluptas natus illo repellat veniam. Architecto dolor nisi error quis. Nemo accusamus deserunt nulla ipsam hic maxime. Ducimus odio unde tenetur architecto id. Dignissimos aperiam labore ab optio unde voluptates numquam. Earum provident vitae tempore delectus vel illo non dolores. Expedita esse quasi tenetur officia voluptate ipsa. Velit commodi ratione vitae adipisci nulla mollitia expedita nam. Dicta atque voluptatem cum dolor molestias earum vero consequuntur. Voluptatibus rem molestias est saepe error quas dignissimos.	\N	t	about-us	Spree::Cms::Pages::StandardPage	en	\N	1	2023-09-22 18:18:29.477702	2023-09-22 18:18:29.477702
2	Privacy Policy	\N	Vitae provident accusamus reprehenderit error dicta cupiditate. Eos provident harum cupiditate sint labore culpa quod in. Necessitatibus magni tenetur ipsa facere beatae consequatur quia. Quaerat aspernatur provident cumque asperiores. Cumque enim excepturi illum eligendi. Incidunt optio perferendis numquam beatae. Eum labore eos dignissimos perferendis tenetur iure cumque. Vitae unde eaque rerum assumenda voluptatum. Fugiat similique voluptates minus eaque ipsam nemo sunt. Porro praesentium velit repellendus nisi tempora quae repudiandae eveniet.	\N	t	privacy-policy	Spree::Cms::Pages::StandardPage	en	\N	1	2023-09-22 18:18:29.490034	2023-09-22 18:18:29.490034
3	Shipping Policy	\N	Necessitatibus dicta harum nostrum odit fuga quisquam laboriosam. Ducimus dignissimos ratione accusamus adipisci. Tempora saepe aut error occaecati. Libero accusamus quo debitis distinctio. Temporibus quibusdam suscipit nulla maiores nam tenetur quidem. Quae rem pariatur neque qui odio quos maxime. Libero officiis reiciendis facere tempore. Iusto voluptates corporis recusandae voluptate culpa.	\N	t	shipping-policy	Spree::Cms::Pages::StandardPage	en	\N	1	2023-09-22 18:18:29.501938	2023-09-22 18:18:29.501938
4	Returns Policy	\N	Impedit architecto excepturi natus voluptatum quaerat eaque sed ducimus. Alias repudiandae saepe iste assumenda. Rerum eos ratione quo voluptatibus repellendus optio. Recusandae voluptates minus vitae provident cumque ipsum unde. Mollitia dolorem quod facilis aliquid explicabo maxime. Possimus odio laboriosam illum natus architecto. Eaque fugit rem molestiae sequi officiis provident tempora. Recusandae laboriosam laborum aut nostrum distinctio. Pariatur ut odio vero et.	\N	t	returns-policy	Spree::Cms::Pages::StandardPage	en	\N	1	2023-09-22 18:18:29.513359	2023-09-22 18:18:29.513359
5	À propos de nous	\N	Cupiditate vitae in cumque atque. Ipsa voluptas veniam reiciendis officia deleniti dolorum excepturi fugit. Iste consectetur totam autem natus architecto sapiente quisquam. Facilis iste quaerat quasi culpa minima quis. Architecto unde cum atque enim totam laborum iusto dolorum. Aliquid vitae corporis minus error eos quia quo. Provident minima earum laboriosam repudiandae. Earum corporis nulla neque perspiciatis. Maxime sit architecto rerum quae aut voluptate cumque modi. Aperiam amet sunt repellendus omnis corporis soluta nostrum placeat.	\N	t	a-propos-de-nous	Spree::Cms::Pages::StandardPage	fr	\N	1	2023-09-22 18:18:29.525433	2023-09-22 18:18:29.525433
6	Politique de confidentialité	\N	Repudiandae hic provident voluptates fugiat fuga. Facere eius nostrum praesentium quasi aliquid occaecati quibusdam. Omnis quas tempore doloremque facilis corrupti. Officiis aliquid eveniet in quae consequuntur eaque beatae suscipit. Libero adipisci molestias vel consequatur at est impedit. Doloremque ipsa rerum quos impedit quae recusandae exercitationem unde. At culpa modi vitae reiciendis itaque praesentium similique voluptatibus. Molestiae eum voluptatem voluptates eos nihil facilis. Asperiores quae dicta modi aliquid.	\N	t	politique-de-confidentialite	Spree::Cms::Pages::StandardPage	fr	\N	1	2023-09-22 18:18:29.536062	2023-09-22 18:18:29.536062
7	Politique d'expédition	\N	Recusandae veniam magnam placeat mollitia fugit. At veritatis aperiam aliquam dolores quod hic. Cupiditate neque dolore possimus quo. Illo optio consectetur quod itaque soluta. Suscipit voluptate id unde quaerat veniam odit mollitia quo. Perspiciatis sapiente exercitationem soluta doloribus. Facere aliquam amet labore beatae necessitatibus. Hic rerum exercitationem vitae saepe maxime.	\N	t	politique-dexpedition	Spree::Cms::Pages::StandardPage	fr	\N	1	2023-09-22 18:18:29.54677	2023-09-22 18:18:29.54677
8	Politique de retour	\N	Saepe itaque laborum consequatur consectetur officiis. Ut voluptatem tempora molestiae necessitatibus rem aut. Laudantium eum exercitationem autem fuga tempora quae. Sequi libero quidem doloremque modi perferendis culpa. Non porro explicabo neque assumenda odit. Rem ducimus labore ipsa placeat consequuntur. Odit sunt consequuntur cupiditate voluptatibus sequi blanditiis assumenda incidunt. Velit commodi hic pariatur aliquid nobis suscipit.	\N	t	politique-de-retour	Spree::Cms::Pages::StandardPage	fr	\N	1	2023-09-22 18:18:29.557558	2023-09-22 18:18:29.557558
9	Über uns	\N	Consectetur excepturi nam distinctio ipsum voluptate. Sit fugiat harum vitae illo et magni aliquam. Voluptatum exercitationem minima veritatis dolorem aspernatur mollitia praesentium sint. Debitis neque facilis veritatis error porro. Consequatur tempore dolorum expedita earum harum amet enim distinctio. Totam vero veritatis natus accusantium. Excepturi eligendi corrupti voluptas doloribus. Minima totam excepturi labore quam culpa.	\N	t	uber-uns	Spree::Cms::Pages::StandardPage	de	\N	2	2023-09-22 18:18:29.568486	2023-09-22 18:18:29.568486
10	Datenschutz-Bestimmungen	\N	Eaque aut incidunt magni non provident quibusdam alias. Repudiandae cupiditate enim numquam animi occaecati maxime minus sapiente. Eligendi exercitationem corporis quasi nobis tempora hic neque. Numquam aut fugiat hic asperiores eveniet. Error consectetur vero tenetur modi dicta amet labore. Ipsa alias natus temporibus vel vero. Aperiam autem iusto harum eligendi sint odit. Rem amet ipsam facere voluptate sed et odit dicta. Voluptate ex deleniti placeat voluptas esse architecto beatae.	\N	t	datenschutz-bestimmungen	Spree::Cms::Pages::StandardPage	de	\N	2	2023-09-22 18:18:29.578794	2023-09-22 18:18:29.578794
11	Versandbedingungen	\N	Aperiam ipsum velit nesciunt asperiores. Error id odit aliquam repudiandae odio exercitationem assumenda cupiditate. Debitis voluptatem vel dolor ratione nihil officia cum quia. Sed consequatur sunt corrupti nobis vitae possimus molestiae veniam. Modi aut ut officia nulla. Sint optio amet eligendi asperiores sed nesciunt a nisi. Laudantium explicabo unde perspiciatis soluta. Omnis laudantium quos totam odit vitae iure ut atque. Quis repellat natus praesentium facilis eaque.	\N	t	versandbedingungen	Spree::Cms::Pages::StandardPage	de	\N	2	2023-09-22 18:18:29.589283	2023-09-22 18:18:29.589283
12	Rückgaberecht	\N	Magni dolorum fugit maiores culpa. Consequuntur numquam nulla magni dolorum excepturi suscipit laudantium quae. Nobis voluptatibus quasi eum consequuntur officiis ea. Tempora voluptas enim ullam laborum mollitia amet non. Asperiores occaecati tenetur repellat inventore. Quibusdam commodi delectus error quasi repudiandae. Ipsum aliquid iusto quisquam laborum veritatis. Beatae dicta praesentium necessitatibus dolorem maiores omnis commodi. Quis maxime nisi ipsa amet deserunt provident dolorum.	\N	t	ruckgaberecht	Spree::Cms::Pages::StandardPage	de	\N	2	2023-09-22 18:18:29.599495	2023-09-22 18:18:29.599495
13	Sobre nosotros	\N	Deleniti eligendi laboriosam minus quos consequuntur odio. Vero debitis iste accusantium eos fuga ad. Tenetur id perspiciatis dolor cum similique eos. Sequi facilis quo voluptatibus laboriosam inventore facere omnis. Recusandae vero porro impedit soluta sint veniam cum beatae. Tenetur accusantium nostrum qui quo. Harum quidem eos molestiae repellat ut. Fuga magni sunt odit adipisci eaque laudantium.	\N	t	sobre-nosotros	Spree::Cms::Pages::StandardPage	es	\N	2	2023-09-22 18:18:29.61027	2023-09-22 18:18:29.61027
14	Política de privacidad	\N	Sunt quod facilis consequuntur distinctio eaque quasi. Natus placeat porro optio architecto ducimus. Ab hic vel tempora sint voluptates eos ullam illo. Eos ipsam debitis ratione beatae est eaque magnam odio. Dolorum praesentium dolore qui similique quam. Eligendi quae aut nihil repudiandae voluptates officiis illum numquam. Eaque odio vel nisi placeat. Hic illo fugiat id explicabo ad voluptatum.	\N	t	politica-de-privacidad	Spree::Cms::Pages::StandardPage	es	\N	2	2023-09-22 18:18:29.62228	2023-09-22 18:18:29.62228
15	Politica de envios	\N	Minima similique dolorum dolor quis rem porro labore. Eum optio nesciunt eaque itaque. Dicta eaque nam quasi sint provident ab. Possimus repellendus nam tempora voluptas ab blanditiis. Iusto porro debitis maiores asperiores deleniti error rerum. Dolor earum ut repudiandae culpa ratione repellendus inventore. Nisi expedita maiores consectetur rerum facilis ea explicabo inventore. Similique quis doloremque explicabo voluptatem veritatis odit. Fugit ea similique saepe eligendi accusantium odio debitis.	\N	t	politica-de-envios	Spree::Cms::Pages::StandardPage	es	\N	2	2023-09-22 18:18:29.632694	2023-09-22 18:18:29.632694
16	Política de devoluciones	\N	Maiores qui provident itaque culpa repellat sunt rerum. Nihil inventore nam quam numquam. Consequuntur praesentium eaque enim blanditiis recusandae amet minima. Dicta voluptatibus inventore illo necessitatibus facere eveniet veritatis ex. Recusandae fugit soluta ducimus iure ipsa vel. Incidunt et quia voluptatum dignissimos. In nisi nesciunt eaque sapiente ex quam minima exercitationem. Officiis modi eum cupiditate eius. Incidunt corrupti beatae harum cum. Consectetur earum nam cumque quasi quod debitis quam.	\N	t	politica-de-devoluciones	Spree::Cms::Pages::StandardPage	es	\N	2	2023-09-22 18:18:29.642522	2023-09-22 18:18:29.642522
17	À propos de nous	\N	Perspiciatis laborum sequi sunt doloribus debitis minus facere. Illum labore architecto tenetur ipsa ea voluptatibus maiores recusandae. Magni est minima molestiae autem ipsum. Ex amet deleniti aliquam pariatur voluptate aspernatur voluptas. Deserunt distinctio ea quam inventore harum laudantium id. Neque nobis ipsum harum cupiditate suscipit labore possimus porro. Soluta cumque delectus ea odio eius omnis quibusdam unde. Quo quis ipsam itaque est esse. Reprehenderit architecto repellendus nulla eaque quos deserunt libero.	\N	t	a-propos-de-nous	Spree::Cms::Pages::StandardPage	fr	\N	2	2023-09-22 18:18:29.651769	2023-09-22 18:18:29.651769
18	Politique de confidentialité	\N	Autem ex eum animi voluptatem pariatur. Libero in ut saepe ratione sunt officiis quidem molestiae. Recusandae in nam vitae illum eius ipsa quidem. Nesciunt officiis alias fugit esse suscipit explicabo. Animi suscipit tempora molestiae occaecati fuga ducimus. Hic beatae atque et temporibus. Repellat pariatur vitae commodi minus. Molestiae repellat atque architecto maxime sapiente. Id deserunt enim suscipit placeat. Occaecati blanditiis quidem aperiam molestiae cupiditate.	\N	t	politique-de-confidentialite	Spree::Cms::Pages::StandardPage	fr	\N	2	2023-09-22 18:18:29.661207	2023-09-22 18:18:29.661207
19	Politique d'expédition	\N	Minima hic ex atque nesciunt excepturi illo commodi. Debitis labore ipsam accusantium dolorum quidem saepe. Quas consequatur alias ea iste facilis. Occaecati harum veritatis eaque aliquid. Quae minus aperiam inventore voluptas voluptatibus dignissimos tempore. Placeat aliquid amet iste laudantium assumenda vel. Amet assumenda ipsam explicabo neque eos saepe. Quos magni provident ex praesentium. Quasi numquam maxime ad eligendi magni.	\N	t	politique-dexpedition	Spree::Cms::Pages::StandardPage	fr	\N	2	2023-09-22 18:18:29.671401	2023-09-22 18:18:29.671401
20	Politique de retour	\N	Nemo rem sit iusto ad corporis. Fugit quae asperiores aspernatur tempore aliquam consectetur dolorem eaque. Enim officia nemo dolorem voluptatem nisi ab assumenda. Aspernatur beatae alias iure exercitationem voluptatem blanditiis dicta provident. Cumque impedit voluptatem et architecto ipsum vitae quis nihil. Nobis perferendis possimus ratione consectetur aut dolores delectus libero. Temporibus voluptatem vero eum pariatur iste at. Iste maxime possimus blanditiis officia aliquid odio.	\N	t	politique-de-retour	Spree::Cms::Pages::StandardPage	fr	\N	2	2023-09-22 18:18:29.681521	2023-09-22 18:18:29.681521
21	About Us	\N	Maiores culpa impedit neque aliquam. Optio iusto aut voluptatem illo repellendus tenetur. Quos assumenda magni facere sapiente minima esse. Nesciunt et quibusdam eligendi autem itaque dicta laudantium molestias. Odio aperiam unde eligendi natus dolores consectetur accusamus. Illo deserunt omnis eum laborum. Vel laboriosam officia harum a illum. Harum voluptates vero est eos. Saepe tempora cumque tenetur sed dolores. Eius sapiente tenetur voluptates eaque illum est.	\N	t	about-us	Spree::Cms::Pages::StandardPage	en	\N	3	2023-09-22 18:18:29.691412	2023-09-22 18:18:29.691412
22	Privacy Policy	\N	Ipsum veniam nostrum dolorem nam harum. Ducimus quos mollitia nemo necessitatibus. Mollitia ab rem sint repellat odio ducimus ut sapiente. Quam cumque nisi ad sed repellendus nesciunt corporis. Ad mollitia voluptate porro numquam repudiandae iusto eum maxime. Sint dolores molestiae quidem ea. Occaecati tempore beatae id quaerat itaque facilis. Cum sapiente est quidem dolorem vitae architecto.	\N	t	privacy-policy	Spree::Cms::Pages::StandardPage	en	\N	3	2023-09-22 18:18:29.704038	2023-09-22 18:18:29.704038
23	Shipping Policy	\N	Earum qui laborum voluptates corporis nulla explicabo rem. Soluta odio iste commodi omnis id eaque laboriosam perferendis. Alias quam non quidem delectus ex. Veniam ipsam accusamus expedita hic ullam provident quidem quo. Officiis nobis officia est dignissimos debitis error. Optio deleniti dolorem odio quo sed expedita tempora illo. Laudantium magni explicabo expedita deleniti magnam. Nobis aliquam earum eum magnam ea praesentium. Exercitationem pariatur quod autem ducimus similique quaerat.	\N	t	shipping-policy	Spree::Cms::Pages::StandardPage	en	\N	3	2023-09-22 18:18:29.713697	2023-09-22 18:18:29.713697
24	Returns Policy	\N	Quae id quisquam numquam distinctio modi. Sunt dignissimos natus laudantium illo inventore in. Fugit recusandae consectetur necessitatibus quia fugiat mollitia ad deserunt. Autem maxime quae possimus est sequi. Provident dicta eius assumenda non. Molestias numquam maiores minima amet sunt quam voluptatem. Itaque perspiciatis magni ipsam ab officia eligendi adipisci. Eaque accusantium natus iusto architecto doloremque hic tempora sequi. Laboriosam voluptatum temporibus architecto veritatis laudantium. Aspernatur ea atque esse molestias harum.	\N	t	returns-policy	Spree::Cms::Pages::StandardPage	en	\N	3	2023-09-22 18:18:29.725889	2023-09-22 18:18:29.725889
31	Homepage (English)	\N	\N	\N	t	\N	Spree::Cms::Pages::Homepage	en	\N	1	2023-09-22 18:18:29.829205	2023-09-22 18:18:31.321933
30	Feature Page	\N	\N	\N	t	feature-page	Spree::Cms::Pages::FeaturePage	en	\N	3	2023-09-22 18:18:29.812835	2023-09-22 18:18:31.34355
29	Page de fonctionnalité	\N	\N	\N	t	page-de-fonctionnalite	Spree::Cms::Pages::FeaturePage	fr	\N	2	2023-09-22 18:18:29.802036	2023-09-22 18:18:31.363652
28	Página de características	\N	\N	\N	t	pagina-de-caracteristicas	Spree::Cms::Pages::FeaturePage	es	\N	2	2023-09-22 18:18:29.792196	2023-09-22 18:18:31.384522
27	Feature-Seite	\N	\N	\N	t	feature-seite	Spree::Cms::Pages::FeaturePage	de	\N	2	2023-09-22 18:18:29.781009	2023-09-22 18:18:31.402736
26	Page de fonctionnalité	\N	\N	\N	t	page-de-fonctionnalite	Spree::Cms::Pages::FeaturePage	fr	\N	1	2023-09-22 18:18:29.765911	2023-09-22 18:18:31.424899
25	Feature Page	\N	\N	\N	t	feature-page	Spree::Cms::Pages::FeaturePage	en	\N	1	2023-09-22 18:18:29.746783	2023-09-22 18:18:31.443677
34	Página principal (Español)	\N	\N	\N	t	\N	Spree::Cms::Pages::Homepage	es	\N	2	2023-09-22 18:18:29.873456	2023-09-22 18:18:31.257161
33	Startseite (Deutsche)	\N	\N	\N	t	\N	Spree::Cms::Pages::Homepage	de	\N	2	2023-09-22 18:18:29.863626	2023-09-22 18:18:31.277666
32	Page d'accueil (Français)	\N	\N	\N	t	\N	Spree::Cms::Pages::Homepage	fr	\N	1	2023-09-22 18:18:29.848778	2023-09-22 18:18:31.299835
36	Homepage (English)	\N	\N	\N	t	\N	Spree::Cms::Pages::Homepage	en	\N	3	2023-09-22 18:18:29.892453	2023-09-22 18:18:31.218769
35	Page d'accueil (Français)	\N	\N	\N	t	\N	Spree::Cms::Pages::Homepage	fr	\N	2	2023-09-22 18:18:29.883528	2023-09-22 18:18:31.238512
\.


--
-- Name: spree_cms_pages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_cms_pages_id_seq', 36, true);


--
-- Data for Name: spree_cms_sections; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_cms_sections (id, name, content, settings, fit, destination, type, "position", linked_resource_type, linked_resource_id, cms_page_id, created_at, updated_at) FROM stdin;
1	Hero Image	{"title":"Summer Collection","button_text":"Shop Now"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	36	2023-09-22 18:18:29.937194	2023-09-22 18:18:29.946901
2	Image de héros	{"title":"Collection d'été","button_text":"Achetez maintenant"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	35	2023-09-22 18:18:29.956879	2023-09-22 18:18:29.965457
3	Imagen de héroe	{"title":"Colección de verano","button_text":"Compra ahora"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	34	2023-09-22 18:18:29.975476	2023-09-22 18:18:29.984152
4	Heldenbild	{"title":"Sommerkollektion","button_text":"Jetzt einkaufen"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	33	2023-09-22 18:18:29.994121	2023-09-22 18:18:30.005294
5	Image de héros	{"title":"Collection d'été","button_text":"Achetez maintenant"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	32	2023-09-22 18:18:30.015204	2023-09-22 18:18:30.024097
6	Hero Image	{"title":"Summer Collection","button_text":"Shop Now"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	31	2023-09-22 18:18:30.039905	2023-09-22 18:18:30.049813
7	Hero Image	{"title":"Summer Collection","button_text":"Shop Now"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	30	2023-09-22 18:18:30.061008	2023-09-22 18:18:30.070361
8	Image de héros	{"title":"Collection d'été","button_text":"Achetez maintenant"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	29	2023-09-22 18:18:30.081003	2023-09-22 18:18:30.08989
9	Imagen de héroe	{"title":"Colección de verano","button_text":"Compra ahora"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	28	2023-09-22 18:18:30.100733	2023-09-22 18:18:30.109527
10	Heldenbild	{"title":"Sommerkollektion","button_text":"Jetzt einkaufen"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	27	2023-09-22 18:18:30.120556	2023-09-22 18:18:30.129352
11	Image de héros	{"title":"Collection d'été","button_text":"Achetez maintenant"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	26	2023-09-22 18:18:30.140395	2023-09-22 18:18:30.149104
12	Hero Image	{"title":"Summer Collection","button_text":"Shop Now"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::HeroImage	1	Spree::Taxon	24	25	2023-09-22 18:18:30.159257	2023-09-22 18:18:30.168199
13	Main Taxons	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Men","title_two":"Women","title_three":"Sportswear"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	36	2023-09-22 18:18:30.182297	2023-09-22 18:18:30.191351
14	Main Taxons	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Hommes","title_two":"Femmes","title_three":"Tenue de sport"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	35	2023-09-22 18:18:30.201662	2023-09-22 18:18:30.212179
15	Taxón principal	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Hombres","title_two":"Mujeres","title_three":"Ropa de deporte"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	34	2023-09-22 18:18:30.223247	2023-09-22 18:18:30.233212
16	Haupttaxa	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Männer","title_two":"Frauen","title_three":"Sportbekleidung"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	33	2023-09-22 18:18:30.243852	2023-09-22 18:18:30.257435
17	Main Taxons	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Hommes","title_two":"Femmes","title_three":"Tenue de sport"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	32	2023-09-22 18:18:30.267233	2023-09-22 18:18:30.276786
18	Main Taxons	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Men","title_two":"Women","title_three":"Sportswear"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	31	2023-09-22 18:18:30.290539	2023-09-22 18:18:30.301409
19	Main Taxons	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Men","title_two":"Women","title_three":"Sportswear"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	30	2023-09-22 18:18:30.312047	2023-09-22 18:18:30.32306
20	Main Taxons	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Hommes","title_two":"Femmes","title_three":"Tenue de sport"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	29	2023-09-22 18:18:30.33413	2023-09-22 18:18:30.343824
21	Taxón principal	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Hombres","title_two":"Mujeres","title_three":"Ropa de deporte"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	28	2023-09-22 18:18:30.354132	2023-09-22 18:18:30.363955
22	Haupttaxa	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Männer","title_two":"Frauen","title_three":"Sportbekleidung"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	27	2023-09-22 18:18:30.3743	2023-09-22 18:18:30.384174
23	Main Taxons	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Hommes","title_two":"Femmes","title_three":"Tenue de sport"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	26	2023-09-22 18:18:30.394235	2023-09-22 18:18:30.403536
24	Main Taxons	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","link_type_three":"Spree::Taxon","link_one":"categories/men","link_two":"categories/women","link_three":"categories/sportswear","title_one":"Men","title_two":"Women","title_three":"Sportswear"}	{"layout_style":"Default"}	Container	\N	Spree::Cms::Sections::ImageGallery	2	\N	\N	25	2023-09-22 18:18:30.413457	2023-09-22 18:18:30.423226
25	Best Sellers Carousel	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	36	2023-09-22 18:18:30.438633	2023-09-22 18:18:30.447594
26	Carrousel des meilleures ventes	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	35	2023-09-22 18:18:30.458115	2023-09-22 18:18:30.467546
27	Carrusel de los más vendidos	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	34	2023-09-22 18:18:30.478751	2023-09-22 18:18:30.487763
28	Bestseller Karussell	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	33	2023-09-22 18:18:30.498345	2023-09-22 18:18:30.510296
29	Carrousel des meilleures ventes	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	32	2023-09-22 18:18:30.520041	2023-09-22 18:18:30.52903
30	Best Sellers Carousel	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	31	2023-09-22 18:18:30.542812	2023-09-22 18:18:30.553645
31	Best Sellers Carousel	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	30	2023-09-22 18:18:30.564978	2023-09-22 18:18:30.575052
32	Carrousel des meilleures ventes	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	29	2023-09-22 18:18:30.587151	2023-09-22 18:18:30.596337
33	Carrusel de los más vendidos	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	28	2023-09-22 18:18:30.607527	2023-09-22 18:18:30.617464
34	Bestseller Karussell	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	27	2023-09-22 18:18:30.628841	2023-09-22 18:18:30.638088
35	Carrousel des meilleures ventes	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	26	2023-09-22 18:18:30.649027	2023-09-22 18:18:30.658816
36	Best Sellers Carousel	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	3	Spree::Taxon	19	25	2023-09-22 18:18:30.669937	2023-09-22 18:18:30.679622
37	Fashion Trends	{"title":"Summer 2023","subtitle":"Fashion Trends","button_text":"Read More","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	36	2023-09-22 18:18:30.694651	2023-09-22 18:18:30.703714
38	Tendances de la mode	{"title":"Été 2023","subtitle":"Tendances de la mode","button_text":"Lire la suite","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	35	2023-09-22 18:18:30.714781	2023-09-22 18:18:30.72399
39	Tendencias de la moda	{"title":"Verano 2023","subtitle":"Tendencias de la moda","button_text":"Lee mas","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	34	2023-09-22 18:18:30.735818	2023-09-22 18:18:30.746477
40	Modetrends	{"title":"Sommer 2023","subtitle":"Modetrends","button_text":"Weiterlesen","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	33	2023-09-22 18:18:30.758218	2023-09-22 18:18:30.77048
41	Tendances de la mode	{"title":"Été 2023","subtitle":"Tendances de la mode","button_text":"Lire la suite","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	32	2023-09-22 18:18:30.780689	2023-09-22 18:18:30.78939
42	Fashion Trends	{"title":"Summer 2023","subtitle":"Fashion Trends","button_text":"Read More","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	31	2023-09-22 18:18:30.803767	2023-09-22 18:18:30.815915
43	Fashion Trends	{"title":"Summer 2023","subtitle":"Fashion Trends","button_text":"Read More","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	30	2023-09-22 18:18:30.827365	2023-09-22 18:18:30.838108
44	Tendances de la mode	{"title":"Été 2023","subtitle":"Tendances de la mode","button_text":"Lire la suite","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	29	2023-09-22 18:18:30.849498	2023-09-22 18:18:30.859129
45	Tendencias de la moda	{"title":"Verano 2023","subtitle":"Tendencias de la moda","button_text":"Lee mas","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	28	2023-09-22 18:18:30.871038	2023-09-22 18:18:30.881063
46	Modetrends	{"title":"Sommer 2023","subtitle":"Modetrends","button_text":"Weiterlesen","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	27	2023-09-22 18:18:30.89226	2023-09-22 18:18:30.901567
47	Tendances de la mode	{"title":"Été 2023","subtitle":"Tendances de la mode","button_text":"Lire la suite","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	26	2023-09-22 18:18:30.912173	2023-09-22 18:18:30.921791
48	Fashion Trends	{"title":"Summer 2023","subtitle":"Fashion Trends","button_text":"Read More","rte_content":"<div style=\\"text-center\\">Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam.</div>"}	{"gutters":"No Gutters"}	Screen	\N	Spree::Cms::Sections::FeaturedArticle	4	Spree::Taxon	20	25	2023-09-22 18:18:30.933061	2023-09-22 18:18:30.942312
49	Trending Carousel	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	36	2023-09-22 18:18:30.953089	2023-09-22 18:18:30.961945
50	Carrousel tendance	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	35	2023-09-22 18:18:30.972612	2023-09-22 18:18:30.981356
51	Carrusel de tendencias	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	34	2023-09-22 18:18:30.992506	2023-09-22 18:18:31.001898
52	Trendiges Karussell	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	33	2023-09-22 18:18:31.013977	2023-09-22 18:18:31.024728
53	Carrousel tendance	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	32	2023-09-22 18:18:31.034983	2023-09-22 18:18:31.046252
54	Trending Carousel	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	31	2023-09-22 18:18:31.05905	2023-09-22 18:18:31.069048
55	Trending Carousel	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	30	2023-09-22 18:18:31.08107	2023-09-22 18:18:31.091036
56	Carrousel tendance	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	29	2023-09-22 18:18:31.102312	2023-09-22 18:18:31.111925
57	Carrusel de tendencias	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	28	2023-09-22 18:18:31.124381	2023-09-22 18:18:31.134715
58	Trendiges Karussell	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	27	2023-09-22 18:18:31.145665	2023-09-22 18:18:31.154455
59	Carrousel tendance	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	26	2023-09-22 18:18:31.164972	2023-09-22 18:18:31.174428
60	Trending Carousel	\N	\N	Screen	\N	Spree::Cms::Sections::ProductCarousel	5	Spree::Taxon	20	25	2023-09-22 18:18:31.184115	2023-09-22 18:18:31.193689
61	Promotions	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"New Collection","subtitle_one":"Street Style","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Up To 30% OFF","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	36	2023-09-22 18:18:31.207352	2023-09-22 18:18:31.216824
62	Promotions	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"Nouvelle collection","subtitle_one":"Style de rue","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Jusqu'à 30% de réduction","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	35	2023-09-22 18:18:31.227274	2023-09-22 18:18:31.236728
63	Promociones	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"Nueva colección","subtitle_one":"Estilo callejero","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Hasta 30% DE DESCUENTO","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	34	2023-09-22 18:18:31.246437	2023-09-22 18:18:31.255363
64	Werbeaktionen	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"Neue Kollektion","subtitle_one":"Street Style","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Bis zu 30% RABATT","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	33	2023-09-22 18:18:31.267026	2023-09-22 18:18:31.276059
65	Promotions	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"Nouvelle collection","subtitle_one":"Style de rue","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Jusqu'à 30% de réduction","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	32	2023-09-22 18:18:31.285641	2023-09-22 18:18:31.297937
66	Promotions	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"New Collection","subtitle_one":"Street Style","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Up To 30% OFF","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	31	2023-09-22 18:18:31.309169	2023-09-22 18:18:31.319933
67	Promotions	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"New Collection","subtitle_one":"Street Style","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Up To 30% OFF","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	30	2023-09-22 18:18:31.331134	2023-09-22 18:18:31.341337
68	Promotions	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"Nouvelle collection","subtitle_one":"Style de rue","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Jusqu'à 30% de réduction","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	29	2023-09-22 18:18:31.352398	2023-09-22 18:18:31.362208
69	Promociones	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"Nueva colección","subtitle_one":"Estilo callejero","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Hasta 30% DE DESCUENTO","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	28	2023-09-22 18:18:31.372658	2023-09-22 18:18:31.382893
70	Werbeaktionen	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"Neue Kollektion","subtitle_one":"Street Style","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Bis zu 30% RABATT","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	27	2023-09-22 18:18:31.392454	2023-09-22 18:18:31.401205
71	Promotions	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"Nouvelle collection","subtitle_one":"Style de rue","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Jusqu'à 30% de réduction","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	26	2023-09-22 18:18:31.412797	2023-09-22 18:18:31.42291
72	Promotions	{"link_type_one":"Spree::Taxon","link_type_two":"Spree::Taxon","title_one":"New Collection","subtitle_one":"Street Style","link_one":"categories/streetstyle","title_two":"Summer Sale","subtitle_two":"Up To 30% OFF","link_two":"categories/special-offers/30-percent-off"}	{"gutters":"Gutters"}	Container	\N	Spree::Cms::Sections::SideBySideImages	6	\N	\N	25	2023-09-22 18:18:31.432771	2023-09-22 18:18:31.442265
\.


--
-- Name: spree_cms_sections_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_cms_sections_id_seq', 72, true);


--
-- Data for Name: spree_countries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_countries (id, iso_name, iso, iso3, name, numcode, states_required, updated_at, zipcode_required, created_at) FROM stdin;
1	ANDORRA	AD	AND	Andorra	20	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
3	AFGHANISTAN	AF	AFG	Afghanistan	4	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
5	ANGUILLA	AI	AIA	Anguilla	660	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
6	ALBANIA	AL	ALB	Albania	8	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
7	ARMENIA	AM	ARM	Armenia	51	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
9	ARGENTINA	AR	ARG	Argentina	32	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
10	AMERICAN SAMOA	AS	ASM	American Samoa	16	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
11	AUSTRIA	AT	AUT	Austria	40	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
14	AZERBAIJAN	AZ	AZE	Azerbaijan	31	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
15	BOSNIA AND HERZEGOVINA	BA	BIH	Bosnia and Herzegovina	70	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
16	BARBADOS	BB	BRB	Barbados	52	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
17	BANGLADESH	BD	BGD	Bangladesh	50	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
18	BELGIUM	BE	BEL	Belgium	56	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
20	BULGARIA	BG	BGR	Bulgaria	100	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
21	BAHRAIN	BH	BHR	Bahrain	48	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
24	SAINT BARTHÉLEMY	BL	BLM	Saint Barthélemy	652	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
26	BRUNEI DARUSSALAM	BN	BRN	Brunei Darussalam	96	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
28	BONAIRE, SINT EUSTATIUS AND SABA	BQ	BES	Bonaire, Sint Eustatius and Saba	535	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
31	BHUTAN	BT	BTN	Bhutan	64	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
33	BELARUS	BY	BLR	Belarus	112	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
36	COCOS (KEELING) ISLANDS	CC	CCK	Cocos (Keeling) Islands	166	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
40	SWITZERLAND	CH	CHE	Switzerland	756	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
43	CHILE	CL	CHL	Chile	152	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
46	COLOMBIA	CO	COL	Colombia	170	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
47	COSTA RICA	CR	CRI	Costa Rica	188	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
48	CUBA	CU	CUB	Cuba	192	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
49	CABO VERDE	CV	CPV	Cabo Verde	132	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
50	CURAÇAO	CW	CUW	Curaçao	531	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
51	CHRISTMAS ISLAND	CX	CXR	Christmas Island	162	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
52	CYPRUS	CY	CYP	Cyprus	196	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
53	CZECHIA	CZ	CZE	Czechia	203	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
54	GERMANY	DE	DEU	Germany	276	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
56	DENMARK	DK	DNK	Denmark	208	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
58	DOMINICAN REPUBLIC	DO	DOM	Dominican Republic	214	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
59	ALGERIA	DZ	DZA	Algeria	12	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
60	ECUADOR	EC	ECU	Ecuador	218	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
61	ESTONIA	EE	EST	Estonia	233	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
62	EGYPT	EG	EGY	Egypt	818	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
65	ETHIOPIA	ET	ETH	Ethiopia	231	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
66	FINLAND	FI	FIN	Finland	246	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
68	FALKLAND ISLANDS (MALVINAS)	FK	FLK	Falkland Islands (Malvinas)	238	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
69	MICRONESIA, FEDERATED STATES OF	FM	FSM	Micronesia, Federated States of	583	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
70	FAROE ISLANDS	FO	FRO	Faroe Islands	234	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
71	FRANCE	FR	FRA	France	250	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
72	GABON	GA	GAB	Gabon	266	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
73	UNITED KINGDOM	GB	GBR	United Kingdom	826	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
75	GEORGIA	GE	GEO	Georgia	268	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
76	FRENCH GUIANA	GF	GUF	French Guiana	254	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
77	GUERNSEY	GG	GGY	Guernsey	831	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
79	GIBRALTAR	GI	GIB	Gibraltar	292	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
80	GREENLAND	GL	GRL	Greenland	304	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
83	GUADELOUPE	GP	GLP	Guadeloupe	312	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
85	GREECE	GR	GRC	Greece	300	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
86	GUATEMALA	GT	GTM	Guatemala	320	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
87	GUAM	GU	GUM	Guam	316	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
88	GUINEA-BISSAU	GW	GNB	Guinea-Bissau	624	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
91	HONDURAS	HN	HND	Honduras	340	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
92	CROATIA	HR	HRV	Croatia	191	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
93	HAITI	HT	HTI	Haiti	332	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
94	HUNGARY	HU	HUN	Hungary	348	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
95	INDONESIA	ID	IDN	Indonesia	360	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
97	ISRAEL	IL	ISR	Israel	376	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
98	ISLE OF MAN	IM	IMN	Isle of Man	833	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
100	IRAQ	IQ	IRQ	Iraq	368	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
101	IRAN, ISLAMIC REPUBLIC OF	IR	IRN	Iran, Islamic Republic of	364	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
102	ICELAND	IS	ISL	Iceland	352	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
104	JERSEY	JE	JEY	Jersey	832	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
105	JAMAICA	JM	JAM	Jamaica	388	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
106	JORDAN	JO	JOR	Jordan	400	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
107	JAPAN	JP	JPN	Japan	392	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
108	KENYA	KE	KEN	Kenya	404	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
109	KYRGYZSTAN	KG	KGZ	Kyrgyzstan	417	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
110	CAMBODIA	KH	KHM	Cambodia	116	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
115	KOREA, REPUBLIC OF	KR	KOR	Korea, Republic of	410	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
116	KUWAIT	KW	KWT	Kuwait	414	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
117	CAYMAN ISLANDS	KY	CYM	Cayman Islands	136	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
118	KAZAKHSTAN	KZ	KAZ	Kazakhstan	398	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
119	LAO PEOPLE'S DEMOCRATIC REPUBLIC	LA	LAO	Lao People's Democratic Republic	418	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
120	LEBANON	LB	LBN	Lebanon	422	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
122	LIECHTENSTEIN	LI	LIE	Liechtenstein	438	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
123	SRI LANKA	LK	LKA	Sri Lanka	144	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
124	LIBERIA	LR	LBR	Liberia	430	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
125	LESOTHO	LS	LSO	Lesotho	426	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
126	LITHUANIA	LT	LTU	Lithuania	440	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
127	LUXEMBOURG	LU	LUX	Luxembourg	442	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
128	LATVIA	LV	LVA	Latvia	428	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
130	MOROCCO	MA	MAR	Morocco	504	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
131	MONACO	MC	MCO	Monaco	492	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
132	MOLDOVA, REPUBLIC OF	MD	MDA	Moldova, Republic of	498	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
133	MONTENEGRO	ME	MNE	Montenegro	499	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
134	SAINT MARTIN (FRENCH PART)	MF	MAF	Saint Martin (French part)	663	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
135	MADAGASCAR	MG	MDG	Madagascar	450	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
136	MARSHALL ISLANDS	MH	MHL	Marshall Islands	584	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
137	NORTH MACEDONIA	MK	MKD	North Macedonia	807	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
139	MYANMAR	MM	MMR	Myanmar	104	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
140	MONGOLIA	MN	MNG	Mongolia	496	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
142	NORTHERN MARIANA ISLANDS	MP	MNP	Northern Mariana Islands	580	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
143	MARTINIQUE	MQ	MTQ	Martinique	474	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
145	MONTSERRAT	MS	MSR	Montserrat	500	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
146	MALTA	MT	MLT	Malta	470	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
147	MAURITIUS	MU	MUS	Mauritius	480	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
148	MALDIVES	MV	MDV	Maldives	462	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
152	MOZAMBIQUE	MZ	MOZ	Mozambique	508	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
153	NAMIBIA	NA	NAM	Namibia	516	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
154	NEW CALEDONIA	NC	NCL	New Caledonia	540	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
155	NIGER	NE	NER	Niger	562	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
156	NORFOLK ISLAND	NF	NFK	Norfolk Island	574	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
157	NIGERIA	NG	NGA	Nigeria	566	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
158	NICARAGUA	NI	NIC	Nicaragua	558	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
159	NETHERLANDS	NL	NLD	Netherlands	528	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
160	NORWAY	NO	NOR	Norway	578	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
161	NEPAL	NP	NPL	Nepal	524	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
165	OMAN	OM	OMN	Oman	512	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
167	PERU	PE	PER	Peru	604	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
168	FRENCH POLYNESIA	PF	PYF	French Polynesia	258	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
169	PAPUA NEW GUINEA	PG	PNG	Papua New Guinea	598	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
170	PHILIPPINES	PH	PHL	Philippines	608	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
171	PAKISTAN	PK	PAK	Pakistan	586	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
172	POLAND	PL	POL	Poland	616	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
173	SAINT PIERRE AND MIQUELON	PM	SPM	Saint Pierre and Miquelon	666	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
174	PITCAIRN	PN	PCN	Pitcairn	612	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
175	PUERTO RICO	PR	PRI	Puerto Rico	630	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
176	PALESTINE, STATE OF	PS	PSE	Palestine, State of	275	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
178	PALAU	PW	PLW	Palau	585	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
179	PARAGUAY	PY	PRY	Paraguay	600	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
181	RÉUNION	RE	REU	Réunion	638	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
183	SERBIA	RS	SRB	Serbia	688	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
184	RUSSIA	RU	RUS	Russia	643	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
186	SAUDI ARABIA	SA	SAU	Saudi Arabia	682	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
189	SUDAN	SD	SDN	Sudan	729	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
190	SWEDEN	SE	SWE	Sweden	752	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
191	SINGAPORE	SG	SGP	Singapore	702	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
192	SAINT HELENA, ASCENSION AND TRISTAN DA CUNHA	SH	SHN	Saint Helena, Ascension and Tristan da Cunha	654	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
193	SLOVENIA	SI	SVN	Slovenia	705	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
194	SVALBARD AND JAN MAYEN	SJ	SJM	Svalbard and Jan Mayen	744	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
195	SLOVAKIA	SK	SVK	Slovakia	703	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
197	SAN MARINO	SM	SMR	San Marino	674	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
198	SENEGAL	SN	SEN	Senegal	686	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
201	SOUTH SUDAN	SS	SSD	South Sudan	728	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
203	EL SALVADOR	SV	SLV	El Salvador	222	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
204	SINT MAARTEN (DUTCH PART)	SX	SXM	Sint Maarten (Dutch part)	534	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
206	ESWATINI	SZ	SWZ	Eswatini	748	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
207	TURKS AND CAICOS ISLANDS	TC	TCA	Turks and Caicos Islands	796	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
208	CHAD	TD	TCD	Chad	148	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
211	TAJIKISTAN	TJ	TJK	Tajikistan	762	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
214	TURKMENISTAN	TM	TKM	Turkmenistan	795	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
215	TUNISIA	TN	TUN	Tunisia	788	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
217	TURKEY	TR	TUR	Turkey	792	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
218	TRINIDAD AND TOBAGO	TT	TTO	Trinidad and Tobago	780	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
220	TAIWAN	TW	TWN	Taiwan	158	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
222	UKRAINE	UA	UKR	Ukraine	804	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
225	URUGUAY	UY	URY	Uruguay	858	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
226	UZBEKISTAN	UZ	UZB	Uzbekistan	860	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
227	HOLY SEE (VATICAN CITY STATE)	VA	VAT	Holy See (Vatican City State)	336	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
228	SAINT VINCENT AND THE GRENADINES	VC	VCT	Saint Vincent and the Grenadines	670	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
229	VENEZUELA, BOLIVARIAN REPUBLIC OF	VE	VEN	Venezuela, Bolivarian Republic of	862	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
230	VIRGIN ISLANDS, BRITISH	VG	VGB	Virgin Islands, British	92	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
231	VIRGIN ISLANDS, U.S.	VI	VIR	Virgin Islands, U.S.	850	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
232	VIETNAM	VN	VNM	Vietnam	704	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
234	WALLIS AND FUTUNA	WF	WLF	Wallis and Futuna	876	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
235	SAMOA	WS	WSM	Samoa	882	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
237	MAYOTTE	YT	MYT	Mayotte	175	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
216	TONGA	TO	TON	Tonga	776	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
239	ZAMBIA	ZM	ZMB	Zambia	894	f	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
219	TUVALU	TV	TUV	Tuvalu	798	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
221	TANZANIA, UNITED REPUBLIC OF	TZ	TZA	Tanzania, United Republic of	834	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
22	BURUNDI	BI	BDI	Burundi	108	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
23	BENIN	BJ	BEN	Benin	204	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
25	BERMUDA	BM	BMU	Bermuda	60	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
27	BOLIVIA, PLURINATIONAL STATE OF	BO	BOL	Bolivia, Plurinational State of	68	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
30	BAHAMAS	BS	BHS	Bahamas	44	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
32	BOTSWANA	BW	BWA	Botswana	72	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
34	BELIZE	BZ	BLZ	Belize	84	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
37	CONGO, THE DEMOCRATIC REPUBLIC OF THE	CD	COD	Congo, The Democratic Republic of the	180	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
38	CENTRAL AFRICAN REPUBLIC	CF	CAF	Central African Republic	140	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
39	CONGO	CG	COG	Congo	178	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
41	CÔTE D'IVOIRE	CI	CIV	Côte d'Ivoire	384	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
42	COOK ISLANDS	CK	COK	Cook Islands	184	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
44	CAMEROON	CM	CMR	Cameroon	120	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
55	DJIBOUTI	DJ	DJI	Djibouti	262	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
57	DOMINICA	DM	DMA	Dominica	212	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
63	ERITREA	ER	ERI	Eritrea	232	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
67	FIJI	FJ	FJI	Fiji	242	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
74	GRENADA	GD	GRD	Grenada	308	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
78	GHANA	GH	GHA	Ghana	288	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
81	GAMBIA	GM	GMB	Gambia	270	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
82	GUINEA	GN	GIN	Guinea	324	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
84	EQUATORIAL GUINEA	GQ	GNQ	Equatorial Guinea	226	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
89	GUYANA	GY	GUY	Guyana	328	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
111	KIRIBATI	KI	KIR	Kiribati	296	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
112	COMOROS	KM	COM	Comoros	174	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
113	SAINT KITTS AND NEVIS	KN	KNA	Saint Kitts and Nevis	659	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
114	KOREA, DEMOCRATIC PEOPLE'S REPUBLIC OF	KP	PRK	Korea, Democratic People's Republic of	408	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
121	SAINT LUCIA	LC	LCA	Saint Lucia	662	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
129	LIBYA	LY	LBY	Libya	434	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
138	MALI	ML	MLI	Mali	466	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
141	MACAO	MO	MAC	Macao	446	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
144	MAURITANIA	MR	MRT	Mauritania	478	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
149	MALAWI	MW	MWI	Malawi	454	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
162	NAURU	NR	NRU	Nauru	520	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
163	NIUE	NU	NIU	Niue	570	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
166	PANAMA	PA	PAN	Panama	591	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
180	QATAR	QA	QAT	Qatar	634	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
185	RWANDA	RW	RWA	Rwanda	646	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
187	SOLOMON ISLANDS	SB	SLB	Solomon Islands	90	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
188	SEYCHELLES	SC	SYC	Seychelles	690	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
196	SIERRA LEONE	SL	SLE	Sierra Leone	694	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
199	SOMALIA	SO	SOM	Somalia	706	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
200	SURINAME	SR	SUR	Suriname	740	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
202	SAO TOME AND PRINCIPE	ST	STP	Sao Tome and Principe	678	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
205	SYRIAN ARAB REPUBLIC	SY	SYR	Syrian Arab Republic	760	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
209	TOGO	TG	TGO	Togo	768	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
212	TOKELAU	TK	TKL	Tokelau	772	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
213	TIMOR-LESTE	TL	TLS	Timor-Leste	626	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
223	UGANDA	UG	UGA	Uganda	800	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
233	VANUATU	VU	VUT	Vanuatu	548	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
236	YEMEN	YE	YEM	Yemen	887	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
240	ZIMBABWE	ZW	ZWE	Zimbabwe	716	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
4	ANTIGUA AND BARBUDA	AG	ATG	Antigua and Barbuda	28	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
8	ANGOLA	AO	AGO	Angola	24	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
13	ARUBA	AW	ABW	Aruba	533	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
19	BURKINA FASO	BF	BFA	Burkina Faso	854	f	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
12	AUSTRALIA	AU	AUS	Australia	36	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
29	BRAZIL	BR	BRA	Brazil	76	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
35	CANADA	CA	CAN	Canada	124	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
45	CHINA	CN	CHN	China	156	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
64	SPAIN	ES	ESP	Spain	724	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
99	INDIA	IN	IND	India	356	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
103	ITALY	IT	ITA	Italy	380	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
150	MEXICO	MX	MEX	Mexico	484	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
151	MALAYSIA	MY	MYS	Malaysia	458	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
164	NEW ZEALAND	NZ	NZL	New Zealand	554	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
177	PORTUGAL	PT	PRT	Portugal	620	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
182	ROMANIA	RO	ROU	Romania	642	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
210	THAILAND	TH	THA	Thailand	764	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
224	UNITED STATES	US	USA	United States	840	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
238	SOUTH AFRICA	ZA	ZAF	South Africa	710	t	2023-09-22 18:09:22.918195	t	2023-09-22 18:09:22.918195
90	HONG KONG	HK	HKG	Hong Kong	344	t	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
2	UNITED ARAB EMIRATES	AE	ARE	United Arab Emirates	784	t	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
96	IRELAND	IE	IRL	Ireland	372	t	2023-09-22 18:09:22.918195	f	2023-09-22 18:09:22.918195
\.


--
-- Name: spree_countries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_countries_id_seq', 720, true);


--
-- Data for Name: spree_credit_cards; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_credit_cards (id, month, year, cc_type, last_digits, address_id, gateway_customer_profile_id, gateway_payment_profile_id, created_at, updated_at, name, user_id, payment_method_id, "default", deleted_at, public_metadata, private_metadata) FROM stdin;
1	12	2025	visa	1111	\N	BGS-1234	\N	2023-09-22 18:18:28.855871	2023-09-22 18:18:28.855871	Sean Schofield	\N	\N	f	\N	\N	\N
\.


--
-- Name: spree_credit_cards_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_credit_cards_id_seq', 1, true);


--
-- Data for Name: spree_customer_returns; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_customer_returns (id, number, stock_location_id, created_at, updated_at, store_id, public_metadata, private_metadata) FROM stdin;
\.


--
-- Name: spree_customer_returns_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_customer_returns_id_seq', 1, false);


--
-- Data for Name: spree_data_feeds; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_data_feeds (id, store_id, name, type, slug, active, created_at, updated_at) FROM stdin;
1	1	Default Google Data Feed	Spree::DataFeed::Google	aa07a869-bd18-4b38-b557-0671a6649702	t	2023-09-22 18:18:29.439047	2023-09-22 18:18:29.439047
\.


--
-- Name: spree_data_feeds_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_data_feeds_id_seq', 1, true);


--
-- Data for Name: spree_digital_links; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_digital_links (id, digital_id, line_item_id, token, access_counter, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_digital_links_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_digital_links_id_seq', 1, false);


--
-- Data for Name: spree_digitals; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_digitals (id, variant_id, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_digitals_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_digitals_id_seq', 1, false);


--
-- Data for Name: spree_gateways; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_gateways (id, type, name, description, active, environment, server, test_mode, created_at, updated_at, preferences) FROM stdin;
\.


--
-- Name: spree_gateways_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_gateways_id_seq', 1, false);


--
-- Data for Name: spree_inventory_units; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_inventory_units (id, state, variant_id, order_id, shipment_id, created_at, updated_at, pending, line_item_id, quantity, original_return_item_id) FROM stdin;
1	on_hand	1	1	1	2023-09-22 18:18:28.657177	2023-09-22 18:18:28.657177	t	1	1	\N
2	on_hand	2	2	2	2023-09-22 18:18:28.729891	2023-09-22 18:18:28.729891	t	2	1	\N
\.


--
-- Name: spree_inventory_units_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_inventory_units_id_seq', 2, true);


--
-- Data for Name: spree_line_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_line_items (id, variant_id, order_id, quantity, price, created_at, updated_at, currency, cost_price, tax_category_id, adjustment_total, additional_tax_total, promo_total, included_tax_total, pre_tax_amount, taxable_adjustment_total, non_taxable_adjustment_total, public_metadata, private_metadata) FROM stdin;
1	1	1	1	52.99	2023-09-22 18:18:28.48859	2023-09-22 18:18:28.525958	USD	\N	1	0.00	0.00	0.00	0.00	52.9900	0.00	0.00	\N	\N
2	2	2	1	52.99	2023-09-22 18:18:28.546467	2023-09-22 18:18:28.567791	USD	\N	1	0.00	0.00	0.00	0.00	52.9900	0.00	0.00	\N	\N
\.


--
-- Name: spree_line_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_line_items_id_seq', 2, true);


--
-- Data for Name: spree_log_entries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_log_entries (id, source_type, source_id, details, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_log_entries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_log_entries_id_seq', 1, false);


--
-- Data for Name: spree_menu_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_menu_items (id, name, subtitle, destination, new_window, item_type, linked_resource_type, linked_resource_id, code, parent_id, lft, rgt, depth, menu_id, created_at, updated_at) FROM stdin;
19	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	13	17	22	2	1	2023-09-22 18:18:32.080832	2023-09-22 18:18:32.696482
16	Categories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	13	3	16	2	1	2023-09-22 18:18:31.97366	2023-09-22 18:18:32.722587
27	Special Offers	Get up to 30% off	\N	f	Link	Spree::Taxon	26	\N	21	54	55	3	1	2023-09-22 18:18:32.403638	2023-09-22 18:18:33.026555
29	Dresses	\N	\N	f	Link	Spree::Taxon	10	\N	16	6	7	3	1	2023-09-22 18:18:32.499989	2023-09-22 18:18:32.53092
28	Skirts	\N	\N	f	Link	Spree::Taxon	9	\N	16	4	5	3	1	2023-09-22 18:18:32.450347	2023-09-22 18:18:32.483536
22	New Collection	Summer 2023	\N	f	Link	Spree::Taxon	24	\N	19	18	19	3	1	2023-09-22 18:18:32.180643	2023-09-22 18:18:32.696482
23	Special Offers	Get up to 30% off	\N	f	Link	Spree::Taxon	26	\N	19	20	21	3	1	2023-09-22 18:18:32.222491	2023-09-22 18:18:32.696482
20	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	14	35	40	2	1	2023-09-22 18:18:32.112695	2023-09-22 18:18:32.883846
24	New Collection	Summer 2023	\N	f	Link	Spree::Taxon	24	\N	20	36	37	3	1	2023-09-22 18:18:32.271714	2023-09-22 18:18:32.883846
21	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	15	51	56	2	1	2023-09-22 18:18:32.146125	2023-09-22 18:18:33.026555
25	Special Offers	Get up to 30% off	\N	f	Link	Spree::Taxon	26	\N	20	38	39	3	1	2023-09-22 18:18:32.315684	2023-09-22 18:18:32.883846
26	New Collection	Summer 2023	\N	f	Link	Spree::Taxon	24	\N	21	52	53	3	1	2023-09-22 18:18:32.360294	2023-09-22 18:18:33.026555
18	Categories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	15	43	50	2	1	2023-09-22 18:18:32.043769	2023-09-22 18:18:33.050248
1	Main Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	1	58	0	1	2023-09-22 18:18:31.490718	2023-09-22 18:18:33.050248
30	Skirts and Blouses	\N	\N	f	Link	Spree::Taxon	11	\N	16	8	9	3	1	2023-09-22 18:18:32.546134	2023-09-22 18:18:32.577259
33	Jackets and Coats	\N	\N	f	Link	Spree::Taxon	14	\N	16	14	15	3	1	2023-09-22 18:18:32.686964	2023-09-22 18:18:32.718651
31	Sweaters	\N	\N	f	Link	Spree::Taxon	12	\N	16	10	11	3	1	2023-09-22 18:18:32.592672	2023-09-22 18:18:32.622228
13	Women	\N	\N	f	Link	Spree::Taxon	3	\N	1	2	23	1	1	2023-09-22 18:18:31.825216	2023-09-22 18:18:32.722587
32	Tops and T-Shirts	\N	\N	f	Link	Spree::Taxon	13	\N	16	12	13	3	1	2023-09-22 18:18:32.6378	2023-09-22 18:18:32.667978
34	Shirts	\N	\N	f	Link	Spree::Taxon	5	\N	17	26	27	3	1	2023-09-22 18:18:32.734867	2023-09-22 18:18:32.767729
35	T-Shirts	\N	\N	f	Link	Spree::Taxon	6	\N	17	28	29	3	1	2023-09-22 18:18:32.783526	2023-09-22 18:18:32.812428
36	Sweaters	\N	\N	f	Link	Spree::Taxon	7	\N	17	30	31	3	1	2023-09-22 18:18:32.827677	2023-09-22 18:18:32.857273
37	Jackets and Coats	\N	\N	f	Link	Spree::Taxon	8	\N	17	32	33	3	1	2023-09-22 18:18:32.873001	2023-09-22 18:18:32.906485
17	Categories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	14	25	34	2	1	2023-09-22 18:18:32.006524	2023-09-22 18:18:32.911435
14	Men	\N	\N	f	Link	Spree::Taxon	2	\N	1	24	41	1	1	2023-09-22 18:18:31.888041	2023-09-22 18:18:32.911435
39	Sweatshirts	\N	\N	f	Link	Spree::Taxon	16	\N	18	46	47	3	1	2023-09-22 18:18:32.972928	2023-09-22 18:18:33.002485
38	Tops	\N	\N	f	Link	Spree::Taxon	15	\N	18	44	45	3	1	2023-09-22 18:18:32.925197	2023-09-22 18:18:32.957071
40	Pants	\N	\N	f	Link	Spree::Taxon	17	\N	18	48	49	3	1	2023-09-22 18:18:33.018039	2023-09-22 18:18:33.046661
15	Sportswear	\N	\N	f	Link	Spree::Taxon	4	\N	1	42	57	1	1	2023-09-22 18:18:31.932077	2023-09-22 18:18:33.050248
2	Footer Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	59	92	0	2	2023-09-22 18:18:31.519318	2023-09-22 18:18:33.761305
46	Skirts and Blouses	\N	\N	f	Link	Spree::Taxon	11	\N	41	65	66	2	2	2023-09-22 18:18:33.289755	2023-09-22 18:18:33.318063
44	Skirts	\N	\N	f	Link	Spree::Taxon	9	\N	41	61	62	2	2	2023-09-22 18:18:33.203112	2023-09-22 18:18:33.232742
45	Dresses	\N	\N	f	Link	Spree::Taxon	10	\N	41	63	64	2	2	2023-09-22 18:18:33.246356	2023-09-22 18:18:33.274459
49	Jackets and Coats	\N	\N	f	Link	Spree::Taxon	14	\N	41	71	72	2	2	2023-09-22 18:18:33.431113	2023-09-22 18:18:33.460321
41	Women	\N	\N	f	Link	Spree::Taxon	3	\N	2	60	73	1	2	2023-09-22 18:18:33.061311	2023-09-22 18:18:33.464119
47	Sweaters	\N	\N	f	Link	Spree::Taxon	12	\N	41	67	68	2	2	2023-09-22 18:18:33.334862	2023-09-22 18:18:33.367408
48	Tops and T-Shirts	\N	\N	f	Link	Spree::Taxon	13	\N	41	69	70	2	2	2023-09-22 18:18:33.383503	2023-09-22 18:18:33.414626
52	Sweaters	\N	\N	f	Link	Spree::Taxon	7	\N	42	79	80	2	2	2023-09-22 18:18:33.558288	2023-09-22 18:18:33.5888
50	Shirts	\N	\N	f	Link	Spree::Taxon	5	\N	42	75	76	2	2	2023-09-22 18:18:33.476013	2023-09-22 18:18:33.503134
51	T-Shirts	\N	\N	f	Link	Spree::Taxon	6	\N	42	77	78	2	2	2023-09-22 18:18:33.516674	2023-09-22 18:18:33.545737
55	Sweatshirts	\N	\N	f	Link	Spree::Taxon	16	\N	43	87	88	2	2	2023-09-22 18:18:33.687962	2023-09-22 18:18:33.714682
53	Jackets and Coats	\N	\N	f	Link	Spree::Taxon	8	\N	42	81	82	2	2	2023-09-22 18:18:33.603411	2023-09-22 18:18:33.632672
42	Men	\N	\N	f	Link	Spree::Taxon	2	\N	2	74	83	1	2	2023-09-22 18:18:33.10619	2023-09-22 18:18:33.636253
54	Tops	\N	\N	f	Link	Spree::Taxon	15	\N	43	85	86	2	2	2023-09-22 18:18:33.646979	2023-09-22 18:18:33.673917
56	Pants	\N	\N	f	Link	Spree::Taxon	17	\N	43	89	90	2	2	2023-09-22 18:18:33.728933	2023-09-22 18:18:33.758103
43	Sportswear	\N	\N	f	Link	Spree::Taxon	4	\N	2	84	91	1	2	2023-09-22 18:18:33.15462	2023-09-22 18:18:33.761305
67	Offres spéciales	Obtenez jusqu'à 30% de réduction	\N	f	Link	Spree::Taxon	26	\N	63	112	113	3	3	2023-09-22 18:18:34.129602	2023-09-22 18:18:34.566084
63	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	57	109	114	2	3	2023-09-22 18:18:33.99634	2023-09-22 18:18:34.566084
66	Nouvelle collection	Été 2023	\N	f	Link	Spree::Taxon	24	\N	63	110	111	3	3	2023-09-22 18:18:34.089865	2023-09-22 18:18:34.566084
62	Catégories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	59	135	142	2	3	2023-09-22 18:18:33.963806	2023-09-22 18:18:34.894258
72	Jupes	\N	\N	f	Link	Spree::Taxon	9	\N	60	96	97	3	3	2023-09-22 18:18:34.339977	2023-09-22 18:18:34.368556
73	Robes	\N	\N	f	Link	Spree::Taxon	10	\N	60	98	99	3	3	2023-09-22 18:18:34.381135	2023-09-22 18:18:34.413224
74	Jupes et chemisiers	\N	\N	f	Link	Spree::Taxon	11	\N	60	100	101	3	3	2023-09-22 18:18:34.429164	2023-09-22 18:18:34.458556
75	Chandails	\N	\N	f	Link	Spree::Taxon	12	\N	60	102	103	3	3	2023-09-22 18:18:34.472432	2023-09-22 18:18:34.502908
76	Hauts et T-shirts	\N	\N	f	Link	Spree::Taxon	13	\N	60	104	105	3	3	2023-09-22 18:18:34.516862	2023-09-22 18:18:34.54445
77	Vestes et manteaux	\N	\N	f	Link	Spree::Taxon	14	\N	60	106	107	3	3	2023-09-22 18:18:34.558281	2023-09-22 18:18:34.58678
57	Femmes	\N	\N	f	Link	Spree::Taxon	3	\N	3	94	115	1	3	2023-09-22 18:18:33.771207	2023-09-22 18:18:34.589938
60	Catégories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	57	95	108	2	3	2023-09-22 18:18:33.902651	2023-09-22 18:18:34.589938
78	Chemises	\N	\N	f	Link	Spree::Taxon	5	\N	61	118	119	3	3	2023-09-22 18:18:34.602463	2023-09-22 18:18:34.63258
79	T-Shirts	\N	\N	f	Link	Spree::Taxon	6	\N	61	120	121	3	3	2023-09-22 18:18:34.647543	2023-09-22 18:18:34.676026
80	Chandails	\N	\N	f	Link	Spree::Taxon	7	\N	61	122	123	3	3	2023-09-22 18:18:34.690438	2023-09-22 18:18:34.717874
81	Vestes et manteaux	\N	\N	f	Link	Spree::Taxon	8	\N	61	124	125	3	3	2023-09-22 18:18:34.731738	2023-09-22 18:18:34.758516
58	Hommes	\N	\N	f	Link	Spree::Taxon	2	\N	3	116	133	1	3	2023-09-22 18:18:33.818272	2023-09-22 18:18:34.762071
68	Nouvelle collection	Été 2023	\N	f	Link	Spree::Taxon	24	\N	64	128	129	3	3	2023-09-22 18:18:34.170577	2023-09-22 18:18:34.739311
69	Offres spéciales	Obtenez jusqu'à 30% de réduction	\N	f	Link	Spree::Taxon	26	\N	64	130	131	3	3	2023-09-22 18:18:34.215896	2023-09-22 18:18:34.739311
64	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	58	127	132	2	3	2023-09-22 18:18:34.02747	2023-09-22 18:18:34.739311
61	Catégories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	58	117	126	2	3	2023-09-22 18:18:33.931742	2023-09-22 18:18:34.762071
82	Hauts	\N	\N	f	Link	Spree::Taxon	15	\N	62	136	137	3	3	2023-09-22 18:18:34.772364	2023-09-22 18:18:34.800335
83	Pulls molletonnés	\N	\N	f	Link	Spree::Taxon	16	\N	62	138	139	3	3	2023-09-22 18:18:34.817856	2023-09-22 18:18:34.847594
84	Pantalon	\N	\N	f	Link	Spree::Taxon	17	\N	62	140	141	3	3	2023-09-22 18:18:34.862308	2023-09-22 18:18:34.890675
70	Nouvelle collection	Été 2023	\N	f	Link	Spree::Taxon	24	\N	65	144	145	3	3	2023-09-22 18:18:34.258132	2023-09-22 18:18:34.870579
71	Offres spéciales	Obtenez jusqu'à 30% de réduction	\N	f	Link	Spree::Taxon	26	\N	65	146	147	3	3	2023-09-22 18:18:34.298713	2023-09-22 18:18:34.870579
65	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	59	143	148	2	3	2023-09-22 18:18:34.058243	2023-09-22 18:18:34.870579
59	Tenue de sport	\N	\N	f	Link	Spree::Taxon	4	\N	3	134	149	1	3	2023-09-22 18:18:33.862906	2023-09-22 18:18:34.894258
3	Main Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	93	150	0	3	2023-09-22 18:18:31.546235	2023-09-22 18:18:34.894258
88	Jupes	\N	\N	f	Link	Spree::Taxon	9	\N	85	153	154	2	4	2023-09-22 18:18:35.036318	2023-09-22 18:18:35.065368
89	Robes	\N	\N	f	Link	Spree::Taxon	10	\N	85	155	156	2	4	2023-09-22 18:18:35.079648	2023-09-22 18:18:35.107906
90	Jupes et chemisiers	\N	\N	f	Link	Spree::Taxon	11	\N	85	157	158	2	4	2023-09-22 18:18:35.122301	2023-09-22 18:18:35.149961
91	Chandails	\N	\N	f	Link	Spree::Taxon	12	\N	85	159	160	2	4	2023-09-22 18:18:35.163749	2023-09-22 18:18:35.191336
92	Hauts et T-shirts	\N	\N	f	Link	Spree::Taxon	13	\N	85	161	162	2	4	2023-09-22 18:18:35.208141	2023-09-22 18:18:35.244085
93	Vestes et manteaux	\N	\N	f	Link	Spree::Taxon	14	\N	85	163	164	2	4	2023-09-22 18:18:35.261183	2023-09-22 18:18:35.291814
85	Femmes	\N	\N	f	Link	Spree::Taxon	3	\N	4	152	165	1	4	2023-09-22 18:18:34.905737	2023-09-22 18:18:35.295946
94	Chemises	\N	\N	f	Link	Spree::Taxon	5	\N	86	167	168	2	4	2023-09-22 18:18:35.30717	2023-09-22 18:18:35.337216
95	T-Shirts	\N	\N	f	Link	Spree::Taxon	6	\N	86	169	170	2	4	2023-09-22 18:18:35.351478	2023-09-22 18:18:35.380487
99	Pulls molletonnés	\N	\N	f	Link	Spree::Taxon	16	\N	87	179	180	2	4	2023-09-22 18:18:35.535559	2023-09-22 18:18:35.564732
96	Chandails	\N	\N	f	Link	Spree::Taxon	7	\N	86	171	172	2	4	2023-09-22 18:18:35.39544	2023-09-22 18:18:35.42331
98	Hauts	\N	\N	f	Link	Spree::Taxon	15	\N	87	177	178	2	4	2023-09-22 18:18:35.487935	2023-09-22 18:18:35.519512
97	Vestes et manteaux	\N	\N	f	Link	Spree::Taxon	8	\N	86	173	174	2	4	2023-09-22 18:18:35.439725	2023-09-22 18:18:35.472599
86	Hommes	\N	\N	f	Link	Spree::Taxon	2	\N	4	166	175	1	4	2023-09-22 18:18:34.946573	2023-09-22 18:18:35.476519
100	Pantalon	\N	\N	f	Link	Spree::Taxon	17	\N	87	181	182	2	4	2023-09-22 18:18:35.57946	2023-09-22 18:18:35.606935
87	Tenue de sport	\N	\N	f	Link	Spree::Taxon	4	\N	4	176	183	1	4	2023-09-22 18:18:34.986746	2023-09-22 18:18:35.610207
4	Footer Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	151	184	0	4	2023-09-22 18:18:31.575572	2023-09-22 18:18:35.610207
116	die Röcke	\N	\N	f	Link	Spree::Taxon	9	\N	104	188	189	3	5	2023-09-22 18:18:36.243397	2023-09-22 18:18:36.272131
117	Kleider	\N	\N	f	Link	Spree::Taxon	10	\N	104	190	191	3	5	2023-09-22 18:18:36.286724	2023-09-22 18:18:36.316858
111	Sonderangebote	Erhalten Sie bis zu 30% Rabatt	\N	f	Link	Spree::Taxon	26	\N	107	204	205	3	5	2023-09-22 18:18:36.013293	2023-09-22 18:18:36.484619
107	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	101	201	206	2	5	2023-09-22 18:18:35.857755	2023-09-22 18:18:36.484619
104	Kategorien	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	101	187	200	2	5	2023-09-22 18:18:35.761192	2023-09-22 18:18:36.509358
101	Frauen	\N	\N	f	Link	Spree::Taxon	3	\N	5	186	207	1	5	2023-09-22 18:18:35.62319	2023-09-22 18:18:36.509358
5	Main Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	185	242	0	5	2023-09-22 18:18:31.603783	2023-09-22 18:18:36.840749
6	Footer Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	243	276	0	6	2023-09-22 18:18:31.630491	2023-09-22 18:18:37.583577
118	Röcke und Blusen	\N	\N	f	Link	Spree::Taxon	11	\N	104	192	193	3	5	2023-09-22 18:18:36.330263	2023-09-22 18:18:36.365082
119	Pullovers	\N	\N	f	Link	Spree::Taxon	12	\N	104	194	195	3	5	2023-09-22 18:18:36.38123	2023-09-22 18:18:36.412841
120	Tops und T-Shirts	\N	\N	f	Link	Spree::Taxon	13	\N	104	196	197	3	5	2023-09-22 18:18:36.42844	2023-09-22 18:18:36.457703
110	Neue Kollektion	Sommer 2023	\N	f	Link	Spree::Taxon	24	\N	107	202	203	3	5	2023-09-22 18:18:35.966334	2023-09-22 18:18:36.484619
121	Jacken und Mäntel	\N	\N	f	Link	Spree::Taxon	14	\N	104	198	199	3	5	2023-09-22 18:18:36.475882	2023-09-22 18:18:36.505747
113	Sonderangebote	Erhalten Sie bis zu 30% Rabatt	\N	f	Link	Spree::Taxon	26	\N	108	222	223	3	5	2023-09-22 18:18:36.100743	2023-09-22 18:18:36.676434
108	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	102	219	224	2	5	2023-09-22 18:18:35.894099	2023-09-22 18:18:36.676434
112	Neue Kollektion	Sommer 2023	\N	f	Link	Spree::Taxon	24	\N	108	220	221	3	5	2023-09-22 18:18:36.057091	2023-09-22 18:18:36.676434
106	Kategorien	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	103	227	234	2	5	2023-09-22 18:18:35.824358	2023-09-22 18:18:36.840749
105	Kategorien	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	102	209	218	2	5	2023-09-22 18:18:35.792726	2023-09-22 18:18:36.702533
125	Jacken und Mäntel	\N	\N	f	Link	Spree::Taxon	8	\N	105	216	217	3	5	2023-09-22 18:18:36.666074	2023-09-22 18:18:36.698664
122	Hemden	\N	\N	f	Link	Spree::Taxon	5	\N	105	210	211	3	5	2023-09-22 18:18:36.519844	2023-09-22 18:18:36.551149
102	Männer	\N	\N	f	Link	Spree::Taxon	2	\N	5	208	225	1	5	2023-09-22 18:18:35.667811	2023-09-22 18:18:36.702533
123	T-Shirts	\N	\N	f	Link	Spree::Taxon	6	\N	105	212	213	3	5	2023-09-22 18:18:36.568843	2023-09-22 18:18:36.602068
124	Pullovers	\N	\N	f	Link	Spree::Taxon	7	\N	105	214	215	3	5	2023-09-22 18:18:36.618467	2023-09-22 18:18:36.648777
103	Sportbekleidung	\N	\N	f	Link	Spree::Taxon	4	\N	5	226	241	1	5	2023-09-22 18:18:35.718509	2023-09-22 18:18:36.840749
126	Tops	\N	\N	f	Link	Spree::Taxon	15	\N	106	228	229	3	5	2023-09-22 18:18:36.713475	2023-09-22 18:18:36.74248
127	Sweatshirts	\N	\N	f	Link	Spree::Taxon	16	\N	106	230	231	3	5	2023-09-22 18:18:36.756826	2023-09-22 18:18:36.786426
115	Sonderangebote	Erhalten Sie bis zu 30% Rabatt	\N	f	Link	Spree::Taxon	26	\N	109	238	239	3	5	2023-09-22 18:18:36.197723	2023-09-22 18:18:36.814336
109	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	103	235	240	2	5	2023-09-22 18:18:35.929851	2023-09-22 18:18:36.814336
114	Neue Kollektion	Sommer 2023	\N	f	Link	Spree::Taxon	24	\N	109	236	237	3	5	2023-09-22 18:18:36.150657	2023-09-22 18:18:36.814336
135	Pullovers	\N	\N	f	Link	Spree::Taxon	12	\N	129	251	252	2	6	2023-09-22 18:18:37.120855	2023-09-22 18:18:37.151169
128	Hose	\N	\N	f	Link	Spree::Taxon	17	\N	106	232	233	3	5	2023-09-22 18:18:36.805091	2023-09-22 18:18:36.836935
133	Kleider	\N	\N	f	Link	Spree::Taxon	10	\N	129	247	248	2	6	2023-09-22 18:18:37.026442	2023-09-22 18:18:37.057746
132	die Röcke	\N	\N	f	Link	Spree::Taxon	9	\N	129	245	246	2	6	2023-09-22 18:18:36.978708	2023-09-22 18:18:37.008978
134	Röcke und Blusen	\N	\N	f	Link	Spree::Taxon	11	\N	129	249	250	2	6	2023-09-22 18:18:37.074168	2023-09-22 18:18:37.10466
138	Hemden	\N	\N	f	Link	Spree::Taxon	5	\N	130	259	260	2	6	2023-09-22 18:18:37.263476	2023-09-22 18:18:37.295711
136	Tops und T-Shirts	\N	\N	f	Link	Spree::Taxon	13	\N	129	253	254	2	6	2023-09-22 18:18:37.165689	2023-09-22 18:18:37.19541
137	Jacken und Mäntel	\N	\N	f	Link	Spree::Taxon	14	\N	129	255	256	2	6	2023-09-22 18:18:37.213584	2023-09-22 18:18:37.246003
129	Frauen	\N	\N	f	Link	Spree::Taxon	3	\N	6	244	257	1	6	2023-09-22 18:18:36.852659	2023-09-22 18:18:37.250444
140	Pullovers	\N	\N	f	Link	Spree::Taxon	7	\N	130	263	264	2	6	2023-09-22 18:18:37.357855	2023-09-22 18:18:37.38874
139	T-Shirts	\N	\N	f	Link	Spree::Taxon	6	\N	130	261	262	2	6	2023-09-22 18:18:37.311807	2023-09-22 18:18:37.34236
142	Tops	\N	\N	f	Link	Spree::Taxon	15	\N	131	269	270	2	6	2023-09-22 18:18:37.452175	2023-09-22 18:18:37.487066
141	Jacken und Mäntel	\N	\N	f	Link	Spree::Taxon	8	\N	130	265	266	2	6	2023-09-22 18:18:37.403353	2023-09-22 18:18:37.434733
130	Männer	\N	\N	f	Link	Spree::Taxon	2	\N	6	258	267	1	6	2023-09-22 18:18:36.894818	2023-09-22 18:18:37.441153
144	Hose	\N	\N	f	Link	Spree::Taxon	17	\N	131	273	274	2	6	2023-09-22 18:18:37.550531	2023-09-22 18:18:37.579682
143	Sweatshirts	\N	\N	f	Link	Spree::Taxon	16	\N	131	271	272	2	6	2023-09-22 18:18:37.503006	2023-09-22 18:18:37.534613
131	Sportbekleidung	\N	\N	f	Link	Spree::Taxon	4	\N	6	268	275	1	6	2023-09-22 18:18:36.936447	2023-09-22 18:18:37.583577
160	Faldas	\N	\N	f	Link	Spree::Taxon	9	\N	148	280	281	3	7	2023-09-22 18:18:38.213356	2023-09-22 18:18:38.243496
151	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	145	293	298	2	7	2023-09-22 18:18:37.828772	2023-09-22 18:18:38.454957
154	Nueva colección	Verano 2023	\N	f	Link	Spree::Taxon	24	\N	151	294	295	3	7	2023-09-22 18:18:37.9328	2023-09-22 18:18:38.454957
155	Ofertas especiales	Obtenga hasta un 30% de descuento	\N	f	Link	Spree::Taxon	26	\N	151	296	297	3	7	2023-09-22 18:18:37.978662	2023-09-22 18:18:38.454957
157	Ofertas especiales	Obtenga hasta un 30% de descuento	\N	f	Link	Spree::Taxon	26	\N	152	314	315	3	7	2023-09-22 18:18:38.067543	2023-09-22 18:18:38.751087
152	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	146	311	316	2	7	2023-09-22 18:18:37.860006	2023-09-22 18:18:38.751087
156	Nueva colección	Verano 2023	\N	f	Link	Spree::Taxon	24	\N	152	312	313	3	7	2023-09-22 18:18:38.020341	2023-09-22 18:18:38.751087
149	Categorías	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	146	301	310	2	7	2023-09-22 18:18:37.765794	2023-09-22 18:18:38.778757
146	Mujeres	\N	\N	f	Link	Spree::Taxon	2	\N	7	300	317	1	7	2023-09-22 18:18:37.640682	2023-09-22 18:18:38.778757
161	Vestidos	\N	\N	f	Link	Spree::Taxon	10	\N	148	282	283	3	7	2023-09-22 18:18:38.258003	2023-09-22 18:18:38.288695
162	Faldas y blusas	\N	\N	f	Link	Spree::Taxon	11	\N	148	284	285	3	7	2023-09-22 18:18:38.304358	2023-09-22 18:18:38.335162
163	Suéteres	\N	\N	f	Link	Spree::Taxon	12	\N	148	286	287	3	7	2023-09-22 18:18:38.351037	2023-09-22 18:18:38.383611
148	Categorías	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	145	279	292	2	7	2023-09-22 18:18:37.734334	2023-09-22 18:18:38.483947
145	Hombres	\N	\N	f	Link	Spree::Taxon	3	\N	7	278	299	1	7	2023-09-22 18:18:37.596001	2023-09-22 18:18:38.483947
159	Ofertas especiales	Obtenga hasta un 30% de descuento	\N	f	Link	Spree::Taxon	26	\N	153	330	331	3	7	2023-09-22 18:18:38.164233	2023-09-22 18:18:38.894156
158	Nueva colección	Verano 2023	\N	f	Link	Spree::Taxon	24	\N	153	328	329	3	7	2023-09-22 18:18:38.113595	2023-09-22 18:18:38.894156
150	Categorías	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	147	319	326	2	7	2023-09-22 18:18:37.797335	2023-09-22 18:18:38.921593
147	Ropa de deporte	\N	\N	f	Link	Spree::Taxon	4	\N	7	318	333	1	7	2023-09-22 18:18:37.683992	2023-09-22 18:18:38.921593
8	Footer Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	335	368	0	8	2023-09-22 18:18:31.68513	2023-09-22 18:18:39.681819
9	Main Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	369	426	0	9	2023-09-22 18:18:31.709985	2023-09-22 18:18:40.91261
10	Footer Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	427	460	0	10	2023-09-22 18:18:31.734131	2023-09-22 18:18:41.651239
164	Tops y camisetas	\N	\N	f	Link	Spree::Taxon	13	\N	148	288	289	3	7	2023-09-22 18:18:38.40063	2023-09-22 18:18:38.431565
169	Chaquetas y abrigos	\N	\N	f	Link	Spree::Taxon	8	\N	149	308	309	3	7	2023-09-22 18:18:38.74149	2023-09-22 18:18:38.775222
165	Chaquetas y abrigos	\N	\N	f	Link	Spree::Taxon	14	\N	148	290	291	3	7	2023-09-22 18:18:38.446744	2023-09-22 18:18:38.48043
166	Camisas	\N	\N	f	Link	Spree::Taxon	5	\N	149	302	303	3	7	2023-09-22 18:18:38.494231	2023-09-22 18:18:38.522021
167	Camisetas	\N	\N	f	Link	Spree::Taxon	6	\N	149	304	305	3	7	2023-09-22 18:18:38.537066	2023-09-22 18:18:38.615384
168	Suéteres	\N	\N	f	Link	Spree::Taxon	7	\N	149	306	307	3	7	2023-09-22 18:18:38.686479	2023-09-22 18:18:38.723764
170	Tops	\N	\N	f	Link	Spree::Taxon	15	\N	150	320	321	3	7	2023-09-22 18:18:38.790027	2023-09-22 18:18:38.821294
171	Sudaderas	\N	\N	f	Link	Spree::Taxon	16	\N	150	322	323	3	7	2023-09-22 18:18:38.836139	2023-09-22 18:18:38.865812
153	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	147	327	332	2	7	2023-09-22 18:18:37.893659	2023-09-22 18:18:38.894156
172	Pantalones	\N	\N	f	Link	Spree::Taxon	17	\N	150	324	325	3	7	2023-09-22 18:18:38.880774	2023-09-22 18:18:38.915358
7	Main Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	277	334	0	7	2023-09-22 18:18:31.658929	2023-09-22 18:18:38.921593
177	Vestidos	\N	\N	f	Link	Spree::Taxon	10	\N	173	339	340	2	8	2023-09-22 18:18:39.125835	2023-09-22 18:18:39.159462
176	Faldas	\N	\N	f	Link	Spree::Taxon	9	\N	173	337	338	2	8	2023-09-22 18:18:39.079866	2023-09-22 18:18:39.109869
178	Faldas y blusas	\N	\N	f	Link	Spree::Taxon	11	\N	173	341	342	2	8	2023-09-22 18:18:39.176659	2023-09-22 18:18:39.208898
179	Suéteres	\N	\N	f	Link	Spree::Taxon	12	\N	173	343	344	2	8	2023-09-22 18:18:39.227713	2023-09-22 18:18:39.258166
182	Camisas	\N	\N	f	Link	Spree::Taxon	5	\N	174	351	352	2	8	2023-09-22 18:18:39.361833	2023-09-22 18:18:39.391836
180	Tops y camisetas	\N	\N	f	Link	Spree::Taxon	13	\N	173	345	346	2	8	2023-09-22 18:18:39.272258	2023-09-22 18:18:39.301249
184	Suéteres	\N	\N	f	Link	Spree::Taxon	7	\N	174	355	356	2	8	2023-09-22 18:18:39.457871	2023-09-22 18:18:39.489155
181	Chaquetas y abrigos	\N	\N	f	Link	Spree::Taxon	14	\N	173	347	348	2	8	2023-09-22 18:18:39.316511	2023-09-22 18:18:39.34469
173	Hombres	\N	\N	f	Link	Spree::Taxon	3	\N	8	336	349	1	8	2023-09-22 18:18:38.936059	2023-09-22 18:18:39.34819
183	Camisetas	\N	\N	f	Link	Spree::Taxon	6	\N	174	353	354	2	8	2023-09-22 18:18:39.409025	2023-09-22 18:18:39.441538
186	Tops	\N	\N	f	Link	Spree::Taxon	15	\N	175	361	362	2	8	2023-09-22 18:18:39.549805	2023-09-22 18:18:39.580434
185	Chaquetas y abrigos	\N	\N	f	Link	Spree::Taxon	8	\N	174	357	358	2	8	2023-09-22 18:18:39.505145	2023-09-22 18:18:39.534855
174	Mujeres	\N	\N	f	Link	Spree::Taxon	2	\N	8	350	359	1	8	2023-09-22 18:18:38.985757	2023-09-22 18:18:39.538656
188	Pantalones	\N	\N	f	Link	Spree::Taxon	17	\N	175	365	366	2	8	2023-09-22 18:18:39.646228	2023-09-22 18:18:39.677683
187	Sudaderas	\N	\N	f	Link	Spree::Taxon	16	\N	175	363	364	2	8	2023-09-22 18:18:39.596504	2023-09-22 18:18:39.629673
175	Ropa de deporte	\N	\N	f	Link	Spree::Taxon	4	\N	8	360	367	1	8	2023-09-22 18:18:39.032412	2023-09-22 18:18:39.681819
189	Femmes	\N	\N	f	Link	Spree::Taxon	3	\N	9	370	391	1	9	2023-09-22 18:18:39.695047	2023-09-22 18:18:40.584315
204	Jupes	\N	\N	f	Link	Spree::Taxon	9	\N	192	372	373	3	9	2023-09-22 18:18:40.312974	2023-09-22 18:18:40.343329
206	Jupes et chemisiers	\N	\N	f	Link	Spree::Taxon	11	\N	192	376	377	3	9	2023-09-22 18:18:40.404314	2023-09-22 18:18:40.434821
205	Robes	\N	\N	f	Link	Spree::Taxon	10	\N	192	374	375	3	9	2023-09-22 18:18:40.35851	2023-09-22 18:18:40.389194
207	Chandails	\N	\N	f	Link	Spree::Taxon	12	\N	192	378	379	3	9	2023-09-22 18:18:40.450143	2023-09-22 18:18:40.480568
208	Hauts et T-shirts	\N	\N	f	Link	Spree::Taxon	13	\N	192	380	381	3	9	2023-09-22 18:18:40.49856	2023-09-22 18:18:40.531699
199	Offres spéciales	Obtenez jusqu'à 30% de réduction	\N	f	Link	Spree::Taxon	26	\N	195	388	389	3	9	2023-09-22 18:18:40.083832	2023-09-22 18:18:40.556669
195	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	189	385	390	2	9	2023-09-22 18:18:39.937644	2023-09-22 18:18:40.556669
198	Nouvelle collection	Été 2023	\N	f	Link	Spree::Taxon	24	\N	195	386	387	3	9	2023-09-22 18:18:40.033385	2023-09-22 18:18:40.556669
200	Nouvelle collection	Été 2023	\N	f	Link	Spree::Taxon	24	\N	196	404	405	3	9	2023-09-22 18:18:40.127856	2023-09-22 18:18:40.74354
201	Offres spéciales	Obtenez jusqu'à 30% de réduction	\N	f	Link	Spree::Taxon	26	\N	196	406	407	3	9	2023-09-22 18:18:40.174362	2023-09-22 18:18:40.74354
196	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	190	403	408	2	9	2023-09-22 18:18:39.969662	2023-09-22 18:18:40.74354
202	Nouvelle collection	Été 2023	\N	f	Link	Spree::Taxon	24	\N	197	420	421	3	9	2023-09-22 18:18:40.219386	2023-09-22 18:18:40.887798
203	Offres spéciales	Obtenez jusqu'à 30% de réduction	\N	f	Link	Spree::Taxon	26	\N	197	422	423	3	9	2023-09-22 18:18:40.266898	2023-09-22 18:18:40.887798
194	Catégories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	191	411	418	2	9	2023-09-22 18:18:39.902559	2023-09-22 18:18:40.91261
11	Main Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	461	518	0	11	2023-09-22 18:18:31.76525	2023-09-22 18:18:42.881294
209	Vestes et manteaux	\N	\N	f	Link	Spree::Taxon	14	\N	192	382	383	3	9	2023-09-22 18:18:40.547736	2023-09-22 18:18:40.579862
192	Catégories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	189	371	384	2	9	2023-09-22 18:18:39.832006	2023-09-22 18:18:40.584315
210	Chemises	\N	\N	f	Link	Spree::Taxon	5	\N	193	394	395	3	9	2023-09-22 18:18:40.595731	2023-09-22 18:18:40.625483
222	Jupes et chemisiers	\N	\N	f	Link	Spree::Taxon	11	\N	217	433	434	2	10	2023-09-22 18:18:41.159532	2023-09-22 18:18:41.190939
213	Vestes et manteaux	\N	\N	f	Link	Spree::Taxon	8	\N	193	400	401	3	9	2023-09-22 18:18:40.73399	2023-09-22 18:18:40.768716
193	Catégories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	190	393	402	2	9	2023-09-22 18:18:39.867413	2023-09-22 18:18:40.773245
211	T-Shirts	\N	\N	f	Link	Spree::Taxon	6	\N	193	396	397	3	9	2023-09-22 18:18:40.640916	2023-09-22 18:18:40.67123
190	Hommes	\N	\N	f	Link	Spree::Taxon	2	\N	9	392	409	1	9	2023-09-22 18:18:39.741219	2023-09-22 18:18:40.773245
212	Chandails	\N	\N	f	Link	Spree::Taxon	7	\N	193	398	399	3	9	2023-09-22 18:18:40.686373	2023-09-22 18:18:40.719478
216	Pantalon	\N	\N	f	Link	Spree::Taxon	17	\N	194	416	417	3	9	2023-09-22 18:18:40.879273	2023-09-22 18:18:40.909124
191	Tenue de sport	\N	\N	f	Link	Spree::Taxon	4	\N	9	410	425	1	9	2023-09-22 18:18:39.787494	2023-09-22 18:18:40.91261
214	Hauts	\N	\N	f	Link	Spree::Taxon	15	\N	194	412	413	3	9	2023-09-22 18:18:40.786292	2023-09-22 18:18:40.817809
215	Pulls molletonnés	\N	\N	f	Link	Spree::Taxon	16	\N	194	414	415	3	9	2023-09-22 18:18:40.833268	2023-09-22 18:18:40.863461
197	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	191	419	424	2	9	2023-09-22 18:18:40.0015	2023-09-22 18:18:40.887798
220	Jupes	\N	\N	f	Link	Spree::Taxon	9	\N	217	429	430	2	10	2023-09-22 18:18:41.072629	2023-09-22 18:18:41.101333
221	Robes	\N	\N	f	Link	Spree::Taxon	10	\N	217	431	432	2	10	2023-09-22 18:18:41.115819	2023-09-22 18:18:41.143661
225	Vestes et manteaux	\N	\N	f	Link	Spree::Taxon	14	\N	217	439	440	2	10	2023-09-22 18:18:41.297393	2023-09-22 18:18:41.326218
223	Chandails	\N	\N	f	Link	Spree::Taxon	12	\N	217	435	436	2	10	2023-09-22 18:18:41.207792	2023-09-22 18:18:41.238177
217	Femmes	\N	\N	f	Link	Spree::Taxon	3	\N	10	428	441	1	10	2023-09-22 18:18:40.925376	2023-09-22 18:18:41.329917
224	Hauts et T-shirts	\N	\N	f	Link	Spree::Taxon	13	\N	217	437	438	2	10	2023-09-22 18:18:41.253157	2023-09-22 18:18:41.283353
227	T-Shirts	\N	\N	f	Link	Spree::Taxon	6	\N	218	445	446	2	10	2023-09-22 18:18:41.385148	2023-09-22 18:18:41.415015
226	Chemises	\N	\N	f	Link	Spree::Taxon	5	\N	218	443	444	2	10	2023-09-22 18:18:41.34077	2023-09-22 18:18:41.369931
229	Vestes et manteaux	\N	\N	f	Link	Spree::Taxon	8	\N	218	449	450	2	10	2023-09-22 18:18:41.482256	2023-09-22 18:18:41.513567
218	Hommes	\N	\N	f	Link	Spree::Taxon	2	\N	10	442	451	1	10	2023-09-22 18:18:40.971713	2023-09-22 18:18:41.517273
228	Chandails	\N	\N	f	Link	Spree::Taxon	7	\N	218	447	448	2	10	2023-09-22 18:18:41.432458	2023-09-22 18:18:41.465568
230	Hauts	\N	\N	f	Link	Spree::Taxon	15	\N	219	453	454	2	10	2023-09-22 18:18:41.528353	2023-09-22 18:18:41.557027
231	Pulls molletonnés	\N	\N	f	Link	Spree::Taxon	16	\N	219	455	456	2	10	2023-09-22 18:18:41.57227	2023-09-22 18:18:41.601445
232	Pantalon	\N	\N	f	Link	Spree::Taxon	17	\N	219	457	458	2	10	2023-09-22 18:18:41.616494	2023-09-22 18:18:41.64662
219	Tenue de sport	\N	\N	f	Link	Spree::Taxon	4	\N	10	452	459	1	10	2023-09-22 18:18:41.023968	2023-09-22 18:18:41.651239
233	Women	\N	\N	f	Link	Spree::Taxon	3	\N	11	462	483	1	11	2023-09-22 18:18:41.663661	2023-09-22 18:18:42.56164
249	Dresses	\N	\N	f	Link	Spree::Taxon	10	\N	236	466	467	3	11	2023-09-22 18:18:42.332194	2023-09-22 18:18:42.364879
248	Skirts	\N	\N	f	Link	Spree::Taxon	9	\N	236	464	465	3	11	2023-09-22 18:18:42.282088	2023-09-22 18:18:42.31334
250	Skirts and Blouses	\N	\N	f	Link	Spree::Taxon	11	\N	236	468	469	3	11	2023-09-22 18:18:42.381285	2023-09-22 18:18:42.415341
234	Men	\N	\N	f	Link	Spree::Taxon	2	\N	11	484	501	1	11	2023-09-22 18:18:41.710708	2023-09-22 18:18:42.744399
242	New Collection	Summer 2023	\N	f	Link	Spree::Taxon	24	\N	239	478	479	3	11	2023-09-22 18:18:42.010742	2023-09-22 18:18:42.53448
243	Special Offers	Get up to 30% off	\N	f	Link	Spree::Taxon	26	\N	239	480	481	3	11	2023-09-22 18:18:42.055492	2023-09-22 18:18:42.53448
239	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	233	477	482	2	11	2023-09-22 18:18:41.91016	2023-09-22 18:18:42.53448
240	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	234	495	500	2	11	2023-09-22 18:18:41.943673	2023-09-22 18:18:42.719058
241	Promos	\N	\N	f	Container	Spree::Linkable::Uri	\N	promo	235	511	516	2	11	2023-09-22 18:18:41.97556	2023-09-22 18:18:42.857534
238	Categories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	235	503	510	2	11	2023-09-22 18:18:41.873536	2023-09-22 18:18:42.881294
12	Footer Menu	\N	\N	f	Container	Spree::Linkable::Uri	\N	\N	\N	519	552	0	12	2023-09-22 18:18:31.795273	2023-09-22 18:18:43.626972
251	Sweaters	\N	\N	f	Link	Spree::Taxon	12	\N	236	470	471	3	11	2023-09-22 18:18:42.431181	2023-09-22 18:18:42.462742
254	Shirts	\N	\N	f	Link	Spree::Taxon	5	\N	237	486	487	3	11	2023-09-22 18:18:42.573707	2023-09-22 18:18:42.606749
252	Tops and T-Shirts	\N	\N	f	Link	Spree::Taxon	13	\N	236	472	473	3	11	2023-09-22 18:18:42.478885	2023-09-22 18:18:42.509661
253	Jackets and Coats	\N	\N	f	Link	Spree::Taxon	14	\N	236	474	475	3	11	2023-09-22 18:18:42.524312	2023-09-22 18:18:42.557092
236	Categories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	233	463	476	2	11	2023-09-22 18:18:41.807925	2023-09-22 18:18:42.56164
246	New Collection	Summer 2023	\N	f	Link	Spree::Taxon	24	\N	241	512	513	3	11	2023-09-22 18:18:42.192871	2023-09-22 18:18:42.857534
247	Special Offers	Get up to 30% off	\N	f	Link	Spree::Taxon	26	\N	241	514	515	3	11	2023-09-22 18:18:42.236892	2023-09-22 18:18:42.857534
257	Jackets and Coats	\N	\N	f	Link	Spree::Taxon	8	\N	237	492	493	3	11	2023-09-22 18:18:42.710949	2023-09-22 18:18:42.740353
255	T-Shirts	\N	\N	f	Link	Spree::Taxon	6	\N	237	488	489	3	11	2023-09-22 18:18:42.623872	2023-09-22 18:18:42.653491
237	Categories	\N	\N	f	Container	Spree::Linkable::Uri	\N	category	234	485	494	2	11	2023-09-22 18:18:41.84005	2023-09-22 18:18:42.744399
256	Sweaters	\N	\N	f	Link	Spree::Taxon	7	\N	237	490	491	3	11	2023-09-22 18:18:42.668165	2023-09-22 18:18:42.69664
244	New Collection	Summer 2023	\N	f	Link	Spree::Taxon	24	\N	240	496	497	3	11	2023-09-22 18:18:42.1042	2023-09-22 18:18:42.719058
245	Special Offers	Get up to 30% off	\N	f	Link	Spree::Taxon	26	\N	240	498	499	3	11	2023-09-22 18:18:42.147636	2023-09-22 18:18:42.719058
258	Tops	\N	\N	f	Link	Spree::Taxon	15	\N	238	504	505	3	11	2023-09-22 18:18:42.756661	2023-09-22 18:18:42.787391
266	Skirts and Blouses	\N	\N	f	Link	Spree::Taxon	11	\N	261	525	526	2	12	2023-09-22 18:18:43.12432	2023-09-22 18:18:43.152657
259	Sweatshirts	\N	\N	f	Link	Spree::Taxon	16	\N	238	506	507	3	11	2023-09-22 18:18:42.803334	2023-09-22 18:18:42.834138
260	Pants	\N	\N	f	Link	Spree::Taxon	17	\N	238	508	509	3	11	2023-09-22 18:18:42.848742	2023-09-22 18:18:42.877705
235	Sportswear	\N	\N	f	Link	Spree::Taxon	4	\N	11	502	517	1	11	2023-09-22 18:18:41.764632	2023-09-22 18:18:42.881294
264	Skirts	\N	\N	f	Link	Spree::Taxon	9	\N	261	521	522	2	12	2023-09-22 18:18:43.033564	2023-09-22 18:18:43.065285
265	Dresses	\N	\N	f	Link	Spree::Taxon	10	\N	261	523	524	2	12	2023-09-22 18:18:43.080926	2023-09-22 18:18:43.10983
267	Sweaters	\N	\N	f	Link	Spree::Taxon	12	\N	261	527	528	2	12	2023-09-22 18:18:43.167237	2023-09-22 18:18:43.198872
268	Tops and T-Shirts	\N	\N	f	Link	Spree::Taxon	13	\N	261	529	530	2	12	2023-09-22 18:18:43.212253	2023-09-22 18:18:43.246036
269	Jackets and Coats	\N	\N	f	Link	Spree::Taxon	14	\N	261	531	532	2	12	2023-09-22 18:18:43.261443	2023-09-22 18:18:43.291124
261	Women	\N	\N	f	Link	Spree::Taxon	3	\N	12	520	533	1	12	2023-09-22 18:18:42.893295	2023-09-22 18:18:43.295344
271	T-Shirts	\N	\N	f	Link	Spree::Taxon	6	\N	262	537	538	2	12	2023-09-22 18:18:43.354768	2023-09-22 18:18:43.382708
270	Shirts	\N	\N	f	Link	Spree::Taxon	5	\N	262	535	536	2	12	2023-09-22 18:18:43.305793	2023-09-22 18:18:43.338582
273	Jackets and Coats	\N	\N	f	Link	Spree::Taxon	8	\N	262	541	542	2	12	2023-09-22 18:18:43.443049	2023-09-22 18:18:43.480077
262	Men	\N	\N	f	Link	Spree::Taxon	2	\N	12	534	543	1	12	2023-09-22 18:18:42.936813	2023-09-22 18:18:43.484591
272	Sweaters	\N	\N	f	Link	Spree::Taxon	7	\N	262	539	540	2	12	2023-09-22 18:18:43.398042	2023-09-22 18:18:43.429248
263	Sportswear	\N	\N	f	Link	Spree::Taxon	4	\N	12	544	551	1	12	2023-09-22 18:18:42.981711	2023-09-22 18:18:43.626972
274	Tops	\N	\N	f	Link	Spree::Taxon	15	\N	263	545	546	2	12	2023-09-22 18:18:43.497259	2023-09-22 18:18:43.530577
275	Sweatshirts	\N	\N	f	Link	Spree::Taxon	16	\N	263	547	548	2	12	2023-09-22 18:18:43.5463	2023-09-22 18:18:43.577454
276	Pants	\N	\N	f	Link	Spree::Taxon	17	\N	263	549	550	2	12	2023-09-22 18:18:43.593272	2023-09-22 18:18:43.623053
\.


--
-- Name: spree_menu_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_menu_items_id_seq', 276, true);


--
-- Data for Name: spree_menus; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_menus (id, name, location, locale, store_id, created_at, updated_at) FROM stdin;
3	Main Menu	header	fr	1	2023-09-22 18:18:31.543645	2023-09-22 18:18:34.895085
8	Footer Menu	footer	es	2	2023-09-22 18:18:31.682059	2023-09-22 18:18:39.682832
9	Main Menu	header	fr	2	2023-09-22 18:18:31.70735	2023-09-22 18:18:40.913942
12	Footer Menu	footer	en	3	2023-09-22 18:18:31.792397	2023-09-22 18:18:43.628028
6	Footer Menu	footer	de	2	2023-09-22 18:18:31.627791	2023-09-22 18:18:37.584413
1	Main Menu	header	en	1	2023-09-22 18:18:31.466277	2023-09-22 18:18:33.051076
7	Main Menu	header	es	2	2023-09-22 18:18:31.655844	2023-09-22 18:18:38.922587
4	Footer Menu	footer	fr	1	2023-09-22 18:18:31.572428	2023-09-22 18:18:35.611521
10	Footer Menu	footer	fr	2	2023-09-22 18:18:31.731212	2023-09-22 18:18:41.65215
5	Main Menu	header	de	2	2023-09-22 18:18:31.600743	2023-09-22 18:18:36.84162
11	Main Menu	header	en	3	2023-09-22 18:18:31.762831	2023-09-22 18:18:42.882376
2	Footer Menu	footer	en	1	2023-09-22 18:18:31.516735	2023-09-22 18:18:33.762117
\.


--
-- Name: spree_menus_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_menus_id_seq', 12, true);


--
-- Data for Name: spree_oauth_access_grants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_oauth_access_grants (id, resource_owner_id, application_id, token, expires_in, redirect_uri, created_at, revoked_at, scopes, resource_owner_type) FROM stdin;
\.


--
-- Name: spree_oauth_access_grants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_oauth_access_grants_id_seq', 1, false);


--
-- Data for Name: spree_oauth_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_oauth_access_tokens (id, resource_owner_id, application_id, token, refresh_token, expires_in, revoked_at, created_at, scopes, previous_refresh_token, resource_owner_type) FROM stdin;
\.


--
-- Name: spree_oauth_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_oauth_access_tokens_id_seq', 1, false);


--
-- Data for Name: spree_oauth_applications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_oauth_applications (id, name, uid, secret, redirect_uri, scopes, confidential, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_oauth_applications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_oauth_applications_id_seq', 1, false);


--
-- Data for Name: spree_option_type_prototypes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_option_type_prototypes (id, prototype_id, option_type_id, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_option_type_prototypes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_option_type_prototypes_id_seq', 1, false);


--
-- Data for Name: spree_option_type_translations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_option_type_translations (id, name, presentation, locale, spree_option_type_id, created_at, updated_at) FROM stdin;
1	color	Color	en	1	2023-09-22 18:17:14.067086	2023-09-22 18:17:14.067086
2	length	Length	en	2	2023-09-22 18:17:14.101879	2023-09-22 18:17:14.101879
3	size	Size	en	3	2023-09-22 18:17:14.148183	2023-09-22 18:17:14.148183
\.


--
-- Name: spree_option_type_translations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_option_type_translations_id_seq', 3, true);


--
-- Data for Name: spree_option_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_option_types (id, name, presentation, "position", created_at, updated_at, filterable, public_metadata, private_metadata) FROM stdin;
1	\N	\N	1	2023-09-22 18:17:14.062534	2023-09-22 18:17:14.749657	t	\N	\N
2	\N	\N	2	2023-09-22 18:17:14.088603	2023-09-22 18:17:14.819074	t	\N	\N
3	\N	\N	3	2023-09-22 18:17:14.138698	2023-09-22 18:17:14.921372	t	\N	\N
\.


--
-- Name: spree_option_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_option_types_id_seq', 3, true);


--
-- Data for Name: spree_option_value_translations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_option_value_translations (id, name, presentation, locale, spree_option_value_id, created_at, updated_at) FROM stdin;
1	white	#FFFFFF	en	1	2023-09-22 18:17:14.323194	2023-09-22 18:17:14.323194
2	purple	#800080	en	2	2023-09-22 18:17:14.355438	2023-09-22 18:17:14.355438
3	red	#FF0000	en	3	2023-09-22 18:17:14.373275	2023-09-22 18:17:14.373275
4	black	#000000	en	4	2023-09-22 18:17:14.403705	2023-09-22 18:17:14.403705
5	brown	#8B4513	en	5	2023-09-22 18:17:14.428019	2023-09-22 18:17:14.428019
6	green	#228C22	en	6	2023-09-22 18:17:14.455824	2023-09-22 18:17:14.455824
7	grey	#808080	en	7	2023-09-22 18:17:14.481899	2023-09-22 18:17:14.481899
8	orange	#FF8800	en	8	2023-09-22 18:17:14.506146	2023-09-22 18:17:14.506146
9	burgundy	#A8003B	en	9	2023-09-22 18:17:14.527644	2023-09-22 18:17:14.527644
10	beige	#E1C699	en	10	2023-09-22 18:17:14.546632	2023-09-22 18:17:14.546632
11	mint	#AAF0D1	en	11	2023-09-22 18:17:14.56707	2023-09-22 18:17:14.56707
12	blue	#0000FF	en	12	2023-09-22 18:17:14.586073	2023-09-22 18:17:14.586073
13	dark_blue	#00008b	en	13	2023-09-22 18:17:14.614897	2023-09-22 18:17:14.614897
14	khaki	#BDB76B	en	14	2023-09-22 18:17:14.637131	2023-09-22 18:17:14.637131
15	yellow	#FFFF00	en	15	2023-09-22 18:17:14.661306	2023-09-22 18:17:14.661306
16	light_blue	#add8e6	en	16	2023-09-22 18:17:14.683937	2023-09-22 18:17:14.683937
17	pink	#FFA6C9	en	17	2023-09-22 18:17:14.704823	2023-09-22 18:17:14.704823
18	lila	#cf9de6	en	18	2023-09-22 18:17:14.726617	2023-09-22 18:17:14.726617
19	ecru	#F4F2D6	en	19	2023-09-22 18:17:14.747016	2023-09-22 18:17:14.747016
20	mini	Mini	en	20	2023-09-22 18:17:14.767502	2023-09-22 18:17:14.767502
21	midi	Midi	en	21	2023-09-22 18:17:14.793767	2023-09-22 18:17:14.793767
22	maxi	Maxi	en	22	2023-09-22 18:17:14.816492	2023-09-22 18:17:14.816492
23	xs	XS	en	23	2023-09-22 18:17:14.837977	2023-09-22 18:17:14.837977
24	s	S	en	24	2023-09-22 18:17:14.858342	2023-09-22 18:17:14.858342
25	m	M	en	25	2023-09-22 18:17:14.879027	2023-09-22 18:17:14.879027
26	l	L	en	26	2023-09-22 18:17:14.897999	2023-09-22 18:17:14.897999
27	xl	XL	en	27	2023-09-22 18:17:14.916598	2023-09-22 18:17:14.916598
\.


--
-- Name: spree_option_value_translations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_option_value_translations_id_seq', 27, true);


--
-- Data for Name: spree_option_value_variants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_option_value_variants (id, variant_id, option_value_id, created_at, updated_at) FROM stdin;
1	117	12	2023-09-22 18:18:11.459243	2023-09-22 18:18:11.459243
2	117	23	2023-09-22 18:18:11.46216	2023-09-22 18:18:11.46216
3	118	3	2023-09-22 18:18:11.543241	2023-09-22 18:18:11.543241
4	118	23	2023-09-22 18:18:11.54556	2023-09-22 18:18:11.54556
5	119	13	2023-09-22 18:18:11.622164	2023-09-22 18:18:11.622164
6	119	23	2023-09-22 18:18:11.625014	2023-09-22 18:18:11.625014
7	120	13	2023-09-22 18:18:11.706207	2023-09-22 18:18:11.706207
8	120	23	2023-09-22 18:18:11.708616	2023-09-22 18:18:11.708616
9	121	9	2023-09-22 18:18:11.804324	2023-09-22 18:18:11.804324
10	121	23	2023-09-22 18:18:11.806364	2023-09-22 18:18:11.806364
11	122	5	2023-09-22 18:18:11.875966	2023-09-22 18:18:11.875966
12	122	23	2023-09-22 18:18:11.878665	2023-09-22 18:18:11.878665
13	123	12	2023-09-22 18:18:11.946397	2023-09-22 18:18:11.946397
14	123	23	2023-09-22 18:18:11.948886	2023-09-22 18:18:11.948886
15	124	4	2023-09-22 18:18:12.009577	2023-09-22 18:18:12.009577
16	124	23	2023-09-22 18:18:12.012076	2023-09-22 18:18:12.012076
17	125	1	2023-09-22 18:18:12.07587	2023-09-22 18:18:12.07587
18	125	23	2023-09-22 18:18:12.079291	2023-09-22 18:18:12.079291
19	126	16	2023-09-22 18:18:12.149008	2023-09-22 18:18:12.149008
20	126	23	2023-09-22 18:18:12.151649	2023-09-22 18:18:12.151649
21	127	16	2023-09-22 18:18:12.225511	2023-09-22 18:18:12.225511
22	127	23	2023-09-22 18:18:12.228052	2023-09-22 18:18:12.228052
23	128	16	2023-09-22 18:18:12.290657	2023-09-22 18:18:12.290657
24	128	23	2023-09-22 18:18:12.292926	2023-09-22 18:18:12.292926
25	129	7	2023-09-22 18:18:12.387989	2023-09-22 18:18:12.387989
26	129	23	2023-09-22 18:18:12.390799	2023-09-22 18:18:12.390799
27	130	1	2023-09-22 18:18:12.456115	2023-09-22 18:18:12.456115
28	130	23	2023-09-22 18:18:12.458911	2023-09-22 18:18:12.458911
29	131	7	2023-09-22 18:18:12.522307	2023-09-22 18:18:12.522307
30	131	23	2023-09-22 18:18:12.524969	2023-09-22 18:18:12.524969
31	132	5	2023-09-22 18:18:12.594287	2023-09-22 18:18:12.594287
32	132	23	2023-09-22 18:18:12.597574	2023-09-22 18:18:12.597574
33	133	7	2023-09-22 18:18:12.665676	2023-09-22 18:18:12.665676
34	133	23	2023-09-22 18:18:12.667972	2023-09-22 18:18:12.667972
35	134	17	2023-09-22 18:18:12.741342	2023-09-22 18:18:12.741342
36	134	23	2023-09-22 18:18:12.74361	2023-09-22 18:18:12.74361
37	135	7	2023-09-22 18:18:12.810321	2023-09-22 18:18:12.810321
38	135	23	2023-09-22 18:18:12.812787	2023-09-22 18:18:12.812787
39	136	4	2023-09-22 18:18:12.920871	2023-09-22 18:18:12.920871
40	136	23	2023-09-22 18:18:12.922926	2023-09-22 18:18:12.922926
41	137	5	2023-09-22 18:18:12.987939	2023-09-22 18:18:12.987939
42	137	23	2023-09-22 18:18:12.990466	2023-09-22 18:18:12.990466
43	138	19	2023-09-22 18:18:13.047911	2023-09-22 18:18:13.047911
44	138	23	2023-09-22 18:18:13.049922	2023-09-22 18:18:13.049922
45	139	7	2023-09-22 18:18:13.121833	2023-09-22 18:18:13.121833
46	139	23	2023-09-22 18:18:13.12422	2023-09-22 18:18:13.12422
47	140	11	2023-09-22 18:18:13.185913	2023-09-22 18:18:13.185913
48	140	23	2023-09-22 18:18:13.188241	2023-09-22 18:18:13.188241
49	141	7	2023-09-22 18:18:13.277458	2023-09-22 18:18:13.277458
50	141	23	2023-09-22 18:18:13.279624	2023-09-22 18:18:13.279624
51	142	6	2023-09-22 18:18:13.348049	2023-09-22 18:18:13.348049
52	142	23	2023-09-22 18:18:13.351257	2023-09-22 18:18:13.351257
53	143	13	2023-09-22 18:18:13.412856	2023-09-22 18:18:13.412856
54	143	23	2023-09-22 18:18:13.41508	2023-09-22 18:18:13.41508
55	144	5	2023-09-22 18:18:13.485219	2023-09-22 18:18:13.485219
56	144	23	2023-09-22 18:18:13.487563	2023-09-22 18:18:13.487563
57	145	10	2023-09-22 18:18:13.557051	2023-09-22 18:18:13.557051
58	145	23	2023-09-22 18:18:13.56005	2023-09-22 18:18:13.56005
59	146	15	2023-09-22 18:18:13.631467	2023-09-22 18:18:13.631467
60	146	23	2023-09-22 18:18:13.633668	2023-09-22 18:18:13.633668
61	147	16	2023-09-22 18:18:13.708055	2023-09-22 18:18:13.708055
62	147	23	2023-09-22 18:18:13.710674	2023-09-22 18:18:13.710674
63	148	5	2023-09-22 18:18:13.776287	2023-09-22 18:18:13.776287
64	148	23	2023-09-22 18:18:13.779449	2023-09-22 18:18:13.779449
65	149	13	2023-09-22 18:18:13.847157	2023-09-22 18:18:13.847157
66	149	23	2023-09-22 18:18:13.849645	2023-09-22 18:18:13.849645
67	150	10	2023-09-22 18:18:13.950097	2023-09-22 18:18:13.950097
68	150	23	2023-09-22 18:18:13.952254	2023-09-22 18:18:13.952254
69	151	4	2023-09-22 18:18:14.014199	2023-09-22 18:18:14.014199
70	151	23	2023-09-22 18:18:14.016089	2023-09-22 18:18:14.016089
71	152	9	2023-09-22 18:18:14.095266	2023-09-22 18:18:14.095266
72	152	20	2023-09-22 18:18:14.097996	2023-09-22 18:18:14.097996
73	152	23	2023-09-22 18:18:14.100339	2023-09-22 18:18:14.100339
74	153	6	2023-09-22 18:18:14.178044	2023-09-22 18:18:14.178044
75	153	20	2023-09-22 18:18:14.180433	2023-09-22 18:18:14.180433
76	153	23	2023-09-22 18:18:14.182743	2023-09-22 18:18:14.182743
77	154	8	2023-09-22 18:18:14.300673	2023-09-22 18:18:14.300673
78	154	20	2023-09-22 18:18:14.303242	2023-09-22 18:18:14.303242
79	154	23	2023-09-22 18:18:14.306176	2023-09-22 18:18:14.306176
80	155	13	2023-09-22 18:18:14.384678	2023-09-22 18:18:14.384678
81	155	20	2023-09-22 18:18:14.387298	2023-09-22 18:18:14.387298
82	155	23	2023-09-22 18:18:14.389457	2023-09-22 18:18:14.389457
83	156	4	2023-09-22 18:18:14.490685	2023-09-22 18:18:14.490685
84	156	20	2023-09-22 18:18:14.494191	2023-09-22 18:18:14.494191
85	156	23	2023-09-22 18:18:14.496856	2023-09-22 18:18:14.496856
86	157	8	2023-09-22 18:18:14.578182	2023-09-22 18:18:14.578182
87	157	20	2023-09-22 18:18:14.580399	2023-09-22 18:18:14.580399
88	157	23	2023-09-22 18:18:14.582671	2023-09-22 18:18:14.582671
89	158	5	2023-09-22 18:18:14.651314	2023-09-22 18:18:14.651314
90	158	20	2023-09-22 18:18:14.653677	2023-09-22 18:18:14.653677
91	158	23	2023-09-22 18:18:14.655646	2023-09-22 18:18:14.655646
92	159	1	2023-09-22 18:18:14.731137	2023-09-22 18:18:14.731137
93	159	20	2023-09-22 18:18:14.733948	2023-09-22 18:18:14.733948
94	159	23	2023-09-22 18:18:14.736616	2023-09-22 18:18:14.736616
95	160	16	2023-09-22 18:18:14.820869	2023-09-22 18:18:14.820869
96	160	20	2023-09-22 18:18:14.823512	2023-09-22 18:18:14.823512
97	160	23	2023-09-22 18:18:14.825919	2023-09-22 18:18:14.825919
98	161	6	2023-09-22 18:18:14.923937	2023-09-22 18:18:14.923937
99	161	20	2023-09-22 18:18:14.926329	2023-09-22 18:18:14.926329
100	161	23	2023-09-22 18:18:14.9286	2023-09-22 18:18:14.9286
101	162	4	2023-09-22 18:18:15.104015	2023-09-22 18:18:15.104015
102	162	20	2023-09-22 18:18:15.106311	2023-09-22 18:18:15.106311
103	162	23	2023-09-22 18:18:15.108435	2023-09-22 18:18:15.108435
104	163	17	2023-09-22 18:18:15.185919	2023-09-22 18:18:15.185919
105	163	20	2023-09-22 18:18:15.18851	2023-09-22 18:18:15.18851
106	163	23	2023-09-22 18:18:15.191451	2023-09-22 18:18:15.191451
107	164	3	2023-09-22 18:18:15.307008	2023-09-22 18:18:15.307008
108	164	20	2023-09-22 18:18:15.309371	2023-09-22 18:18:15.309371
109	164	23	2023-09-22 18:18:15.311455	2023-09-22 18:18:15.311455
110	165	4	2023-09-22 18:18:15.409732	2023-09-22 18:18:15.409732
111	165	20	2023-09-22 18:18:15.412432	2023-09-22 18:18:15.412432
112	165	23	2023-09-22 18:18:15.415514	2023-09-22 18:18:15.415514
113	166	7	2023-09-22 18:18:15.509941	2023-09-22 18:18:15.509941
114	166	20	2023-09-22 18:18:15.512551	2023-09-22 18:18:15.512551
115	166	23	2023-09-22 18:18:15.51471	2023-09-22 18:18:15.51471
116	167	16	2023-09-22 18:18:15.6253	2023-09-22 18:18:15.6253
117	167	20	2023-09-22 18:18:15.627503	2023-09-22 18:18:15.627503
118	167	23	2023-09-22 18:18:15.629439	2023-09-22 18:18:15.629439
119	168	16	2023-09-22 18:18:15.729922	2023-09-22 18:18:15.729922
120	168	20	2023-09-22 18:18:15.732331	2023-09-22 18:18:15.732331
121	168	23	2023-09-22 18:18:15.735066	2023-09-22 18:18:15.735066
122	169	16	2023-09-22 18:18:15.821813	2023-09-22 18:18:15.821813
123	169	20	2023-09-22 18:18:15.824014	2023-09-22 18:18:15.824014
124	169	23	2023-09-22 18:18:15.82677	2023-09-22 18:18:15.82677
125	170	3	2023-09-22 18:18:15.954988	2023-09-22 18:18:15.954988
126	170	20	2023-09-22 18:18:15.957218	2023-09-22 18:18:15.957218
127	170	23	2023-09-22 18:18:15.959818	2023-09-22 18:18:15.959818
128	171	16	2023-09-22 18:18:16.053746	2023-09-22 18:18:16.053746
129	171	20	2023-09-22 18:18:16.056361	2023-09-22 18:18:16.056361
130	171	23	2023-09-22 18:18:16.05871	2023-09-22 18:18:16.05871
131	172	10	2023-09-22 18:18:16.182653	2023-09-22 18:18:16.182653
132	172	20	2023-09-22 18:18:16.185177	2023-09-22 18:18:16.185177
133	172	23	2023-09-22 18:18:16.187702	2023-09-22 18:18:16.187702
134	173	3	2023-09-22 18:18:16.260267	2023-09-22 18:18:16.260267
135	173	20	2023-09-22 18:18:16.262598	2023-09-22 18:18:16.262598
136	173	23	2023-09-22 18:18:16.26466	2023-09-22 18:18:16.26466
137	174	5	2023-09-22 18:18:16.33739	2023-09-22 18:18:16.33739
138	174	23	2023-09-22 18:18:16.3401	2023-09-22 18:18:16.3401
139	175	12	2023-09-22 18:18:16.416578	2023-09-22 18:18:16.416578
140	175	23	2023-09-22 18:18:16.418873	2023-09-22 18:18:16.418873
141	176	13	2023-09-22 18:18:16.487867	2023-09-22 18:18:16.487867
142	176	23	2023-09-22 18:18:16.490224	2023-09-22 18:18:16.490224
143	177	1	2023-09-22 18:18:16.567422	2023-09-22 18:18:16.567422
144	177	23	2023-09-22 18:18:16.570152	2023-09-22 18:18:16.570152
145	178	8	2023-09-22 18:18:16.641267	2023-09-22 18:18:16.641267
146	178	23	2023-09-22 18:18:16.643807	2023-09-22 18:18:16.643807
147	179	16	2023-09-22 18:18:16.707115	2023-09-22 18:18:16.707115
148	179	23	2023-09-22 18:18:16.709468	2023-09-22 18:18:16.709468
149	180	17	2023-09-22 18:18:16.772004	2023-09-22 18:18:16.772004
150	180	23	2023-09-22 18:18:16.775089	2023-09-22 18:18:16.775089
151	181	11	2023-09-22 18:18:16.837755	2023-09-22 18:18:16.837755
152	181	23	2023-09-22 18:18:16.840274	2023-09-22 18:18:16.840274
153	182	17	2023-09-22 18:18:16.920503	2023-09-22 18:18:16.920503
154	182	23	2023-09-22 18:18:16.922682	2023-09-22 18:18:16.922682
155	183	1	2023-09-22 18:18:16.996049	2023-09-22 18:18:16.996049
156	183	23	2023-09-22 18:18:16.998289	2023-09-22 18:18:16.998289
157	184	17	2023-09-22 18:18:17.064926	2023-09-22 18:18:17.064926
158	184	23	2023-09-22 18:18:17.067777	2023-09-22 18:18:17.067777
159	185	6	2023-09-22 18:18:17.144934	2023-09-22 18:18:17.144934
160	185	23	2023-09-22 18:18:17.147375	2023-09-22 18:18:17.147375
161	186	12	2023-09-22 18:18:17.208393	2023-09-22 18:18:17.208393
162	186	23	2023-09-22 18:18:17.210807	2023-09-22 18:18:17.210807
163	187	3	2023-09-22 18:18:17.297066	2023-09-22 18:18:17.297066
164	187	23	2023-09-22 18:18:17.299616	2023-09-22 18:18:17.299616
165	188	5	2023-09-22 18:18:17.362263	2023-09-22 18:18:17.362263
166	188	23	2023-09-22 18:18:17.364756	2023-09-22 18:18:17.364756
167	189	12	2023-09-22 18:18:17.424398	2023-09-22 18:18:17.424398
168	189	23	2023-09-22 18:18:17.427104	2023-09-22 18:18:17.427104
169	190	12	2023-09-22 18:18:17.5124	2023-09-22 18:18:17.5124
170	190	23	2023-09-22 18:18:17.515178	2023-09-22 18:18:17.515178
171	191	3	2023-09-22 18:18:17.608138	2023-09-22 18:18:17.608138
172	191	23	2023-09-22 18:18:17.610417	2023-09-22 18:18:17.610417
173	192	3	2023-09-22 18:18:17.68119	2023-09-22 18:18:17.68119
174	192	23	2023-09-22 18:18:17.68373	2023-09-22 18:18:17.68373
175	193	1	2023-09-22 18:18:17.748776	2023-09-22 18:18:17.748776
176	193	23	2023-09-22 18:18:17.751412	2023-09-22 18:18:17.751412
177	194	4	2023-09-22 18:18:17.821208	2023-09-22 18:18:17.821208
178	194	23	2023-09-22 18:18:17.823471	2023-09-22 18:18:17.823471
179	195	10	2023-09-22 18:18:17.883454	2023-09-22 18:18:17.883454
180	195	23	2023-09-22 18:18:17.885993	2023-09-22 18:18:17.885993
181	196	7	2023-09-22 18:18:17.959247	2023-09-22 18:18:17.959247
182	196	23	2023-09-22 18:18:17.964635	2023-09-22 18:18:17.964635
183	197	4	2023-09-22 18:18:18.030942	2023-09-22 18:18:18.030942
184	197	23	2023-09-22 18:18:18.033762	2023-09-22 18:18:18.033762
185	198	1	2023-09-22 18:18:18.096242	2023-09-22 18:18:18.096242
186	198	23	2023-09-22 18:18:18.098608	2023-09-22 18:18:18.098608
187	199	1	2023-09-22 18:18:18.156553	2023-09-22 18:18:18.156553
188	199	23	2023-09-22 18:18:18.158796	2023-09-22 18:18:18.158796
189	200	6	2023-09-22 18:18:18.224221	2023-09-22 18:18:18.224221
190	200	23	2023-09-22 18:18:18.226948	2023-09-22 18:18:18.226948
191	201	17	2023-09-22 18:18:18.353895	2023-09-22 18:18:18.353895
192	201	23	2023-09-22 18:18:18.355965	2023-09-22 18:18:18.355965
193	202	13	2023-09-22 18:18:18.434686	2023-09-22 18:18:18.434686
194	202	23	2023-09-22 18:18:18.437048	2023-09-22 18:18:18.437048
195	203	1	2023-09-22 18:18:18.512584	2023-09-22 18:18:18.512584
196	203	23	2023-09-22 18:18:18.514746	2023-09-22 18:18:18.514746
197	204	10	2023-09-22 18:18:18.57202	2023-09-22 18:18:18.57202
198	204	23	2023-09-22 18:18:18.574295	2023-09-22 18:18:18.574295
199	205	1	2023-09-22 18:18:18.633286	2023-09-22 18:18:18.633286
200	205	23	2023-09-22 18:18:18.635377	2023-09-22 18:18:18.635377
201	206	12	2023-09-22 18:18:18.701742	2023-09-22 18:18:18.701742
202	206	23	2023-09-22 18:18:18.704786	2023-09-22 18:18:18.704786
203	207	16	2023-09-22 18:18:18.764514	2023-09-22 18:18:18.764514
204	207	23	2023-09-22 18:18:18.76673	2023-09-22 18:18:18.76673
205	208	1	2023-09-22 18:18:18.823414	2023-09-22 18:18:18.823414
206	208	23	2023-09-22 18:18:18.825747	2023-09-22 18:18:18.825747
207	209	4	2023-09-22 18:18:18.887036	2023-09-22 18:18:18.887036
208	209	23	2023-09-22 18:18:18.890056	2023-09-22 18:18:18.890056
209	210	9	2023-09-22 18:18:18.951288	2023-09-22 18:18:18.951288
210	210	23	2023-09-22 18:18:18.953482	2023-09-22 18:18:18.953482
211	211	12	2023-09-22 18:18:19.021926	2023-09-22 18:18:19.021926
212	211	23	2023-09-22 18:18:19.024176	2023-09-22 18:18:19.024176
213	212	14	2023-09-22 18:18:19.086044	2023-09-22 18:18:19.086044
214	212	23	2023-09-22 18:18:19.088325	2023-09-22 18:18:19.088325
215	213	7	2023-09-22 18:18:19.15521	2023-09-22 18:18:19.15521
216	213	23	2023-09-22 18:18:19.157553	2023-09-22 18:18:19.157553
217	214	11	2023-09-22 18:18:19.224213	2023-09-22 18:18:19.224213
218	214	23	2023-09-22 18:18:19.226437	2023-09-22 18:18:19.226437
219	215	17	2023-09-22 18:18:19.304318	2023-09-22 18:18:19.304318
220	215	23	2023-09-22 18:18:19.307355	2023-09-22 18:18:19.307355
221	216	4	2023-09-22 18:18:19.370177	2023-09-22 18:18:19.370177
222	216	23	2023-09-22 18:18:19.372363	2023-09-22 18:18:19.372363
223	217	4	2023-09-22 18:18:19.431084	2023-09-22 18:18:19.431084
224	217	23	2023-09-22 18:18:19.433288	2023-09-22 18:18:19.433288
225	218	4	2023-09-22 18:18:19.490717	2023-09-22 18:18:19.490717
226	218	23	2023-09-22 18:18:19.492958	2023-09-22 18:18:19.492958
227	219	6	2023-09-22 18:18:19.556647	2023-09-22 18:18:19.556647
228	219	23	2023-09-22 18:18:19.558684	2023-09-22 18:18:19.558684
229	220	9	2023-09-22 18:18:19.642376	2023-09-22 18:18:19.642376
230	220	23	2023-09-22 18:18:19.644654	2023-09-22 18:18:19.644654
231	221	16	2023-09-22 18:18:19.703258	2023-09-22 18:18:19.703258
232	221	23	2023-09-22 18:18:19.705576	2023-09-22 18:18:19.705576
233	222	7	2023-09-22 18:18:19.773935	2023-09-22 18:18:19.773935
234	222	23	2023-09-22 18:18:19.776686	2023-09-22 18:18:19.776686
235	223	17	2023-09-22 18:18:19.840203	2023-09-22 18:18:19.840203
236	223	23	2023-09-22 18:18:19.842749	2023-09-22 18:18:19.842749
237	224	12	2023-09-22 18:18:19.907007	2023-09-22 18:18:19.907007
238	224	23	2023-09-22 18:18:19.909445	2023-09-22 18:18:19.909445
239	225	2	2023-09-22 18:18:19.972533	2023-09-22 18:18:19.972533
240	225	23	2023-09-22 18:18:19.975134	2023-09-22 18:18:19.975134
241	226	16	2023-09-22 18:18:20.042209	2023-09-22 18:18:20.042209
242	226	23	2023-09-22 18:18:20.04495	2023-09-22 18:18:20.04495
243	227	4	2023-09-22 18:18:20.126218	2023-09-22 18:18:20.126218
244	227	23	2023-09-22 18:18:20.128912	2023-09-22 18:18:20.128912
245	228	4	2023-09-22 18:18:20.189949	2023-09-22 18:18:20.189949
246	228	23	2023-09-22 18:18:20.195475	2023-09-22 18:18:20.195475
247	229	4	2023-09-22 18:18:20.263217	2023-09-22 18:18:20.263217
248	229	23	2023-09-22 18:18:20.265626	2023-09-22 18:18:20.265626
249	230	7	2023-09-22 18:18:20.330999	2023-09-22 18:18:20.330999
250	230	23	2023-09-22 18:18:20.333347	2023-09-22 18:18:20.333347
251	231	17	2023-09-22 18:18:20.394525	2023-09-22 18:18:20.394525
252	231	23	2023-09-22 18:18:20.397809	2023-09-22 18:18:20.397809
253	232	12	2023-09-22 18:18:20.472412	2023-09-22 18:18:20.472412
254	232	23	2023-09-22 18:18:20.474915	2023-09-22 18:18:20.474915
\.


--
-- Name: spree_option_value_variants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_option_value_variants_id_seq', 254, true);


--
-- Data for Name: spree_option_values; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_option_values (id, "position", name, presentation, option_type_id, created_at, updated_at, public_metadata, private_metadata) FROM stdin;
1	1	\N	\N	1	2023-09-22 18:17:14.318944	2023-09-22 18:17:14.324579	\N	\N
2	2	\N	\N	1	2023-09-22 18:17:14.350699	2023-09-22 18:17:14.356423	\N	\N
3	3	\N	\N	1	2023-09-22 18:17:14.36958	2023-09-22 18:17:14.374355	\N	\N
4	4	\N	\N	1	2023-09-22 18:17:14.393434	2023-09-22 18:17:14.405133	\N	\N
5	5	\N	\N	1	2023-09-22 18:17:14.422145	2023-09-22 18:17:14.429333	\N	\N
6	6	\N	\N	1	2023-09-22 18:17:14.444926	2023-09-22 18:17:14.457572	\N	\N
7	7	\N	\N	1	2023-09-22 18:17:14.476655	2023-09-22 18:17:14.483254	\N	\N
8	8	\N	\N	1	2023-09-22 18:17:14.501752	2023-09-22 18:17:14.507398	\N	\N
9	9	\N	\N	1	2023-09-22 18:17:14.522616	2023-09-22 18:17:14.528866	\N	\N
10	10	\N	\N	1	2023-09-22 18:17:14.542613	2023-09-22 18:17:14.547851	\N	\N
11	11	\N	\N	1	2023-09-22 18:17:14.56194	2023-09-22 18:17:14.568211	\N	\N
12	12	\N	\N	1	2023-09-22 18:17:14.581253	2023-09-22 18:17:14.587356	\N	\N
13	13	\N	\N	1	2023-09-22 18:17:14.608732	2023-09-22 18:17:14.616657	\N	\N
14	14	\N	\N	1	2023-09-22 18:17:14.633161	2023-09-22 18:17:14.638913	\N	\N
15	15	\N	\N	1	2023-09-22 18:17:14.65539	2023-09-22 18:17:14.662505	\N	\N
16	16	\N	\N	1	2023-09-22 18:17:14.677986	2023-09-22 18:17:14.685264	\N	\N
17	17	\N	\N	1	2023-09-22 18:17:14.700011	2023-09-22 18:17:14.706823	\N	\N
18	18	\N	\N	1	2023-09-22 18:17:14.722359	2023-09-22 18:17:14.727779	\N	\N
19	19	\N	\N	1	2023-09-22 18:17:14.74227	2023-09-22 18:17:14.748431	\N	\N
20	1	\N	\N	2	2023-09-22 18:17:14.763498	2023-09-22 18:17:14.771249	\N	\N
21	2	\N	\N	2	2023-09-22 18:17:14.788105	2023-09-22 18:17:14.795166	\N	\N
22	3	\N	\N	2	2023-09-22 18:17:14.811218	2023-09-22 18:17:14.817693	\N	\N
23	1	\N	\N	3	2023-09-22 18:17:14.833186	2023-09-22 18:17:14.839433	\N	\N
24	2	\N	\N	3	2023-09-22 18:17:14.853531	2023-09-22 18:17:14.859507	\N	\N
25	3	\N	\N	3	2023-09-22 18:17:14.874228	2023-09-22 18:17:14.880122	\N	\N
26	4	\N	\N	3	2023-09-22 18:17:14.893859	2023-09-22 18:17:14.899171	\N	\N
27	5	\N	\N	3	2023-09-22 18:17:14.912743	2023-09-22 18:17:14.919673	\N	\N
\.


--
-- Name: spree_option_values_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_option_values_id_seq', 27, true);


--
-- Data for Name: spree_order_promotions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_order_promotions (id, order_id, promotion_id, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_order_promotions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_order_promotions_id_seq', 1, false);


--
-- Data for Name: spree_orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_orders (id, number, item_total, total, state, adjustment_total, user_id, completed_at, bill_address_id, ship_address_id, payment_total, shipment_state, payment_state, email, special_instructions, created_at, updated_at, currency, last_ip_address, created_by_id, shipment_total, additional_tax_total, promo_total, channel, included_tax_total, item_count, approver_id, approved_at, confirmation_delivered, considered_risky, token, canceled_at, canceler_id, store_id, state_lock_version, taxable_adjustment_total, non_taxable_adjustment_total, store_owner_notification_delivered, public_metadata, private_metadata, internal_note) FROM stdin;
1	R123456789	52.99	58.29	complete	5.30	\N	2023-09-21 18:18:28.744568	\N	\N	0.00	pending	balance_due	spree@example.com	\N	2023-09-22 18:18:28.432459	2023-09-22 18:18:28.953564	USD	\N	\N	0.00	0.00	0.00	spree	0.00	1	\N	\N	f	f	siDYD7R7SBYTDgdNzijJYA1695406708432	\N	\N	1	0	0.00	0.00	\N	\N	\N	\N
2	R987654321	52.99	63.29	complete	5.30	\N	2023-09-21 18:18:28.750439	2	1	0.00	pending	balance_due	spree@example.com	\N	2023-09-22 18:18:28.457069	2023-09-22 18:18:29.215649	USD	\N	\N	5.00	0.00	0.00	spree	0.00	1	\N	\N	f	f	w1XioGc2Egawd5DZh51Uow1695406708457	\N	\N	1	0	0.00	0.00	\N	\N	\N	\N
\.


--
-- Name: spree_orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_orders_id_seq', 2, true);


--
-- Data for Name: spree_payment_capture_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_payment_capture_events (id, amount, payment_id, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_payment_capture_events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_payment_capture_events_id_seq', 1, false);


--
-- Data for Name: spree_payment_methods; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_payment_methods (id, type, name, description, active, deleted_at, created_at, updated_at, display_on, auto_capture, preferences, "position", public_metadata, private_metadata, settings) FROM stdin;
1	Spree::Gateway::Bogus	Credit Card	Bogus payment gateway.	t	\N	2023-09-22 18:17:13.098541	2023-09-22 18:17:13.120532	both	\N	---\n:dummy_key: PUBLICKEY123\n:server: test\n:test_mode: true\n	1	\N	\N	\N
2	Spree::PaymentMethod::Check	Check	Pay by check.	t	\N	2023-09-22 18:17:13.238673	2023-09-22 18:17:13.258969	both	\N	\N	2	\N	\N	\N
\.


--
-- Name: spree_payment_methods_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_payment_methods_id_seq', 2, true);


--
-- Data for Name: spree_payment_methods_stores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_payment_methods_stores (payment_method_id, store_id) FROM stdin;
1	1
1	2
1	3
2	1
2	2
2	3
\.


--
-- Data for Name: spree_payment_sources; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_payment_sources (id, gateway_payment_profile_id, type, payment_method_id, user_id, public_metadata, private_metadata, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_payment_sources_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_payment_sources_id_seq', 1, false);


--
-- Data for Name: spree_payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_payments (id, amount, order_id, source_type, source_id, payment_method_id, state, response_code, avs_response, created_at, updated_at, number, cvv_response_code, cvv_response_message, public_metadata, private_metadata, intent_client_key) FROM stdin;
1	58.29	1	Spree::CreditCard	1	1	pending	12345	\N	2023-09-22 18:18:28.952102	2023-09-22 18:18:28.952102	PM4SHC6L	\N	\N	\N	\N	\N
2	63.29	2	Spree::CreditCard	1	1	pending	12345	\N	2023-09-22 18:18:29.214057	2023-09-22 18:18:29.214057	PRYFRUW1	\N	\N	\N	\N	\N
\.


--
-- Name: spree_payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_payments_id_seq', 2, true);


--
-- Data for Name: spree_preferences; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_preferences (id, value, key, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_preferences_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_preferences_id_seq', 1, false);


--
-- Data for Name: spree_prices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_prices (id, variant_id, amount, currency, deleted_at, created_at, updated_at, compare_at_amount) FROM stdin;
1	1	52.99	USD	\N	2023-09-22 18:17:16.983992	2023-09-22 18:17:16.983992	\N
2	2	73.99	USD	\N	2023-09-22 18:17:17.174621	2023-09-22 18:17:17.174621	\N
3	3	40.99	USD	\N	2023-09-22 18:17:17.355704	2023-09-22 18:17:17.355704	\N
4	4	95.99	USD	\N	2023-09-22 18:17:17.538784	2023-09-22 18:17:17.538784	\N
5	5	12.99	USD	\N	2023-09-22 18:17:17.713216	2023-09-22 18:17:17.713216	\N
6	6	15.99	USD	\N	2023-09-22 18:17:17.960853	2023-09-22 18:17:17.960853	\N
7	7	48.99	USD	\N	2023-09-22 18:17:18.139786	2023-09-22 18:17:18.139786	\N
8	8	41.99	USD	\N	2023-09-22 18:17:18.317435	2023-09-22 18:17:18.317435	\N
9	9	38.99	USD	\N	2023-09-22 18:17:18.499555	2023-09-22 18:17:18.499555	\N
10	10	87.99	USD	\N	2023-09-22 18:17:18.671606	2023-09-22 18:17:18.671606	\N
11	11	11.99	USD	\N	2023-09-22 18:17:18.844954	2023-09-22 18:17:18.844954	\N
12	12	49.99	USD	\N	2023-09-22 18:17:19.016295	2023-09-22 18:17:19.016295	\N
13	13	69.99	USD	\N	2023-09-22 18:17:19.190858	2023-09-22 18:17:19.190858	\N
14	14	24.99	USD	\N	2023-09-22 18:17:19.363071	2023-09-22 18:17:19.363071	\N
15	15	64.99	USD	\N	2023-09-22 18:17:19.532524	2023-09-22 18:17:19.532524	\N
16	16	48.99	USD	\N	2023-09-22 18:17:19.77949	2023-09-22 18:17:19.77949	\N
17	17	45.99	USD	\N	2023-09-22 18:17:19.954959	2023-09-22 18:17:19.954959	\N
18	18	50.99	USD	\N	2023-09-22 18:17:20.129055	2023-09-22 18:17:20.129055	\N
19	19	50.99	USD	\N	2023-09-22 18:17:20.301676	2023-09-22 18:17:20.301676	\N
20	20	42.99	USD	\N	2023-09-22 18:17:20.480149	2023-09-22 18:17:20.480149	\N
21	21	70.99	USD	\N	2023-09-22 18:17:20.657526	2023-09-22 18:17:20.657526	\N
22	22	36.99	USD	\N	2023-09-22 18:17:20.82658	2023-09-22 18:17:20.82658	\N
23	23	85.99	USD	\N	2023-09-22 18:17:21.002303	2023-09-22 18:17:21.002303	\N
24	24	77.99	USD	\N	2023-09-22 18:17:21.183325	2023-09-22 18:17:21.183325	\N
25	25	50.99	USD	\N	2023-09-22 18:17:21.358377	2023-09-22 18:17:21.358377	\N
26	26	96.99	USD	\N	2023-09-22 18:17:21.614416	2023-09-22 18:17:21.614416	\N
27	27	39.99	USD	\N	2023-09-22 18:17:21.795684	2023-09-22 18:17:21.795684	\N
28	28	31.99	USD	\N	2023-09-22 18:17:21.973538	2023-09-22 18:17:21.973538	\N
29	29	14.99	USD	\N	2023-09-22 18:17:22.154663	2023-09-22 18:17:22.154663	\N
30	30	39.99	USD	\N	2023-09-22 18:17:22.331919	2023-09-22 18:17:22.331919	\N
31	31	24.99	USD	\N	2023-09-22 18:17:22.506377	2023-09-22 18:17:22.506377	\N
32	32	84.99	USD	\N	2023-09-22 18:17:22.682372	2023-09-22 18:17:22.682372	\N
33	33	27.99	USD	\N	2023-09-22 18:17:22.854173	2023-09-22 18:17:22.854173	\N
34	34	11.99	USD	\N	2023-09-22 18:17:23.028564	2023-09-22 18:17:23.028564	\N
35	35	31.99	USD	\N	2023-09-22 18:17:23.206276	2023-09-22 18:17:23.206276	\N
36	36	94.99	USD	\N	2023-09-22 18:17:23.469354	2023-09-22 18:17:23.469354	\N
37	37	76.99	USD	\N	2023-09-22 18:17:23.652917	2023-09-22 18:17:23.652917	\N
38	38	19.99	USD	\N	2023-09-22 18:17:23.833098	2023-09-22 18:17:23.833098	\N
39	39	77.99	USD	\N	2023-09-22 18:17:24.014156	2023-09-22 18:17:24.014156	\N
40	40	51.99	USD	\N	2023-09-22 18:17:24.198095	2023-09-22 18:17:24.198095	\N
41	41	70.99	USD	\N	2023-09-22 18:17:24.378374	2023-09-22 18:17:24.378374	\N
42	42	81.99	USD	\N	2023-09-22 18:17:24.560794	2023-09-22 18:17:24.560794	\N
43	43	85.99	USD	\N	2023-09-22 18:17:24.74231	2023-09-22 18:17:24.74231	\N
44	44	62.99	USD	\N	2023-09-22 18:17:24.923455	2023-09-22 18:17:24.923455	\N
45	45	81.99	USD	\N	2023-09-22 18:17:25.100724	2023-09-22 18:17:25.100724	\N
46	46	51.99	USD	\N	2023-09-22 18:17:25.363954	2023-09-22 18:17:25.363954	\N
47	47	23.99	USD	\N	2023-09-22 18:17:25.5409	2023-09-22 18:17:25.5409	\N
48	48	16.99	USD	\N	2023-09-22 18:17:25.719069	2023-09-22 18:17:25.719069	\N
49	49	20.99	USD	\N	2023-09-22 18:17:25.901282	2023-09-22 18:17:25.901282	\N
50	50	89.99	USD	\N	2023-09-22 18:17:26.088019	2023-09-22 18:17:26.088019	\N
51	51	18.99	USD	\N	2023-09-22 18:17:26.264892	2023-09-22 18:17:26.264892	\N
52	52	54.99	USD	\N	2023-09-22 18:17:26.472358	2023-09-22 18:17:26.472358	\N
53	53	62.99	USD	\N	2023-09-22 18:17:26.650564	2023-09-22 18:17:26.650564	\N
54	54	82.99	USD	\N	2023-09-22 18:17:26.826126	2023-09-22 18:17:26.826126	\N
55	55	54.99	USD	\N	2023-09-22 18:17:27.001116	2023-09-22 18:17:27.001116	\N
56	56	35.99	USD	\N	2023-09-22 18:17:27.251302	2023-09-22 18:17:27.251302	\N
57	57	41.99	USD	\N	2023-09-22 18:17:27.430045	2023-09-22 18:17:27.430045	\N
58	58	90.99	USD	\N	2023-09-22 18:17:27.60862	2023-09-22 18:17:27.60862	\N
59	59	81.99	USD	\N	2023-09-22 18:17:27.780498	2023-09-22 18:17:27.780498	\N
60	60	24.99	USD	\N	2023-09-22 18:17:27.955505	2023-09-22 18:17:27.955505	\N
61	61	25.99	USD	\N	2023-09-22 18:17:28.127742	2023-09-22 18:17:28.127742	\N
62	62	60.99	USD	\N	2023-09-22 18:17:28.299573	2023-09-22 18:17:28.299573	\N
63	63	64.99	USD	\N	2023-09-22 18:17:28.475804	2023-09-22 18:17:28.475804	\N
64	64	27.99	USD	\N	2023-09-22 18:17:28.65467	2023-09-22 18:17:28.65467	\N
65	65	23.99	USD	\N	2023-09-22 18:17:28.825585	2023-09-22 18:17:28.825585	\N
66	66	14.99	USD	\N	2023-09-22 18:17:29.073296	2023-09-22 18:17:29.073296	\N
67	67	25.99	USD	\N	2023-09-22 18:17:29.247806	2023-09-22 18:17:29.247806	\N
68	68	48.99	USD	\N	2023-09-22 18:17:29.421743	2023-09-22 18:17:29.421743	\N
69	69	65.99	USD	\N	2023-09-22 18:17:29.595781	2023-09-22 18:17:29.595781	\N
70	70	68.99	USD	\N	2023-09-22 18:17:29.768752	2023-09-22 18:17:29.768752	\N
71	71	94.99	USD	\N	2023-09-22 18:17:29.943384	2023-09-22 18:17:29.943384	\N
72	72	19.99	USD	\N	2023-09-22 18:17:30.111667	2023-09-22 18:17:30.111667	\N
73	73	82.99	USD	\N	2023-09-22 18:17:30.283659	2023-09-22 18:17:30.283659	\N
74	74	29.99	USD	\N	2023-09-22 18:17:30.459655	2023-09-22 18:17:30.459655	\N
75	75	42.99	USD	\N	2023-09-22 18:17:30.642072	2023-09-22 18:17:30.642072	\N
76	76	21.99	USD	\N	2023-09-22 18:17:30.893006	2023-09-22 18:17:30.893006	\N
77	77	69.99	USD	\N	2023-09-22 18:17:31.064957	2023-09-22 18:17:31.064957	\N
78	78	22.99	USD	\N	2023-09-22 18:17:31.235573	2023-09-22 18:17:31.235573	\N
79	79	38.99	USD	\N	2023-09-22 18:17:31.408046	2023-09-22 18:17:31.408046	\N
80	80	69.99	USD	\N	2023-09-22 18:17:31.584065	2023-09-22 18:17:31.584065	\N
81	81	16.99	USD	\N	2023-09-22 18:17:31.762943	2023-09-22 18:17:31.762943	\N
82	82	86.99	USD	\N	2023-09-22 18:17:31.936851	2023-09-22 18:17:31.936851	\N
83	83	49.99	USD	\N	2023-09-22 18:17:32.106602	2023-09-22 18:17:32.106602	\N
84	84	45.99	USD	\N	2023-09-22 18:17:32.28334	2023-09-22 18:17:32.28334	\N
85	85	15.99	USD	\N	2023-09-22 18:17:32.463733	2023-09-22 18:17:32.463733	\N
86	86	92.99	USD	\N	2023-09-22 18:17:32.715867	2023-09-22 18:17:32.715867	\N
87	87	38.99	USD	\N	2023-09-22 18:17:32.889598	2023-09-22 18:17:32.889598	\N
88	88	40.99	USD	\N	2023-09-22 18:17:33.06234	2023-09-22 18:17:33.06234	\N
89	89	75.99	USD	\N	2023-09-22 18:17:33.234809	2023-09-22 18:17:33.234809	\N
90	90	42.99	USD	\N	2023-09-22 18:17:33.408401	2023-09-22 18:17:33.408401	\N
91	91	10.99	USD	\N	2023-09-22 18:17:33.576894	2023-09-22 18:17:33.576894	\N
92	92	70.99	USD	\N	2023-09-22 18:17:33.749473	2023-09-22 18:17:33.749473	\N
93	93	77.99	USD	\N	2023-09-22 18:17:33.916801	2023-09-22 18:17:33.916801	\N
94	94	30.99	USD	\N	2023-09-22 18:17:34.089564	2023-09-22 18:17:34.089564	\N
95	95	51.99	USD	\N	2023-09-22 18:17:34.265027	2023-09-22 18:17:34.265027	\N
96	96	26.99	USD	\N	2023-09-22 18:17:34.522346	2023-09-22 18:17:34.522346	\N
97	97	19.99	USD	\N	2023-09-22 18:17:34.702843	2023-09-22 18:17:34.702843	\N
98	98	85.99	USD	\N	2023-09-22 18:17:34.879117	2023-09-22 18:17:34.879117	\N
99	99	60.99	USD	\N	2023-09-22 18:17:35.055619	2023-09-22 18:17:35.055619	\N
100	100	99.99	USD	\N	2023-09-22 18:17:35.237314	2023-09-22 18:17:35.237314	\N
101	101	95.99	USD	\N	2023-09-22 18:17:35.419443	2023-09-22 18:17:35.419443	\N
102	102	29.99	USD	\N	2023-09-22 18:17:35.594182	2023-09-22 18:17:35.594182	\N
103	103	76.99	USD	\N	2023-09-22 18:17:35.770119	2023-09-22 18:17:35.770119	\N
104	104	71.99	USD	\N	2023-09-22 18:17:35.94607	2023-09-22 18:17:35.94607	\N
105	105	95.99	USD	\N	2023-09-22 18:17:36.125289	2023-09-22 18:17:36.125289	\N
106	106	19.99	USD	\N	2023-09-22 18:17:36.385437	2023-09-22 18:17:36.385437	\N
107	107	94.99	USD	\N	2023-09-22 18:17:36.567694	2023-09-22 18:17:36.567694	\N
108	108	89.99	USD	\N	2023-09-22 18:17:36.746213	2023-09-22 18:17:36.746213	\N
109	109	58.99	USD	\N	2023-09-22 18:17:36.919096	2023-09-22 18:17:36.919096	\N
110	110	64.99	USD	\N	2023-09-22 18:17:37.092947	2023-09-22 18:17:37.092947	\N
111	111	66.99	USD	\N	2023-09-22 18:17:37.272386	2023-09-22 18:17:37.272386	\N
112	112	46.99	USD	\N	2023-09-22 18:17:37.449579	2023-09-22 18:17:37.449579	\N
113	113	49.99	USD	\N	2023-09-22 18:17:37.624454	2023-09-22 18:17:37.624454	\N
114	114	88.99	USD	\N	2023-09-22 18:17:37.792593	2023-09-22 18:17:37.792593	\N
115	115	67.99	USD	\N	2023-09-22 18:17:37.965092	2023-09-22 18:17:37.965092	\N
116	116	19.99	USD	\N	2023-09-22 18:17:38.218346	2023-09-22 18:17:38.218346	\N
117	117	52.99	USD	\N	2023-09-22 18:18:11.45374	2023-09-22 18:18:11.45374	\N
118	118	73.99	USD	\N	2023-09-22 18:18:11.538204	2023-09-22 18:18:11.538204	\N
119	119	40.99	USD	\N	2023-09-22 18:18:11.616009	2023-09-22 18:18:11.616009	\N
120	120	95.99	USD	\N	2023-09-22 18:18:11.700439	2023-09-22 18:18:11.700439	\N
121	121	12.99	USD	\N	2023-09-22 18:18:11.79927	2023-09-22 18:18:11.79927	\N
122	122	15.99	USD	\N	2023-09-22 18:18:11.869696	2023-09-22 18:18:11.869696	\N
123	123	48.99	USD	\N	2023-09-22 18:18:11.940595	2023-09-22 18:18:11.940595	\N
124	124	41.99	USD	\N	2023-09-22 18:18:12.004303	2023-09-22 18:18:12.004303	\N
125	125	38.99	USD	\N	2023-09-22 18:18:12.069104	2023-09-22 18:18:12.069104	\N
126	126	87.99	USD	\N	2023-09-22 18:18:12.142885	2023-09-22 18:18:12.142885	\N
127	127	11.99	USD	\N	2023-09-22 18:18:12.220281	2023-09-22 18:18:12.220281	\N
128	128	49.99	USD	\N	2023-09-22 18:18:12.283177	2023-09-22 18:18:12.283177	\N
129	129	69.99	USD	\N	2023-09-22 18:18:12.381531	2023-09-22 18:18:12.381531	\N
130	130	24.99	USD	\N	2023-09-22 18:18:12.450895	2023-09-22 18:18:12.450895	\N
131	131	64.99	USD	\N	2023-09-22 18:18:12.516402	2023-09-22 18:18:12.516402	\N
132	132	48.99	USD	\N	2023-09-22 18:18:12.587389	2023-09-22 18:18:12.587389	\N
133	133	45.99	USD	\N	2023-09-22 18:18:12.659291	2023-09-22 18:18:12.659291	\N
134	134	50.99	USD	\N	2023-09-22 18:18:12.735383	2023-09-22 18:18:12.735383	\N
135	135	50.99	USD	\N	2023-09-22 18:18:12.80198	2023-09-22 18:18:12.80198	\N
136	136	42.99	USD	\N	2023-09-22 18:18:12.915179	2023-09-22 18:18:12.915179	\N
137	137	70.99	USD	\N	2023-09-22 18:18:12.982572	2023-09-22 18:18:12.982572	\N
138	138	36.99	USD	\N	2023-09-22 18:18:13.042916	2023-09-22 18:18:13.042916	\N
139	139	85.99	USD	\N	2023-09-22 18:18:13.115447	2023-09-22 18:18:13.115447	\N
140	140	77.99	USD	\N	2023-09-22 18:18:13.180864	2023-09-22 18:18:13.180864	\N
141	141	50.99	USD	\N	2023-09-22 18:18:13.272374	2023-09-22 18:18:13.272374	\N
142	142	96.99	USD	\N	2023-09-22 18:18:13.341871	2023-09-22 18:18:13.341871	\N
143	143	39.99	USD	\N	2023-09-22 18:18:13.406872	2023-09-22 18:18:13.406872	\N
144	144	31.99	USD	\N	2023-09-22 18:18:13.479922	2023-09-22 18:18:13.479922	\N
145	145	14.99	USD	\N	2023-09-22 18:18:13.550694	2023-09-22 18:18:13.550694	\N
146	146	39.99	USD	\N	2023-09-22 18:18:13.626054	2023-09-22 18:18:13.626054	\N
147	147	24.99	USD	\N	2023-09-22 18:18:13.702678	2023-09-22 18:18:13.702678	\N
148	148	84.99	USD	\N	2023-09-22 18:18:13.768329	2023-09-22 18:18:13.768329	\N
149	149	27.99	USD	\N	2023-09-22 18:18:13.841065	2023-09-22 18:18:13.841065	\N
150	150	11.99	USD	\N	2023-09-22 18:18:13.943854	2023-09-22 18:18:13.943854	\N
151	151	31.99	USD	\N	2023-09-22 18:18:14.00937	2023-09-22 18:18:14.00937	\N
152	152	94.99	USD	\N	2023-09-22 18:18:14.089209	2023-09-22 18:18:14.089209	\N
153	153	76.99	USD	\N	2023-09-22 18:18:14.171702	2023-09-22 18:18:14.171702	\N
154	154	19.99	USD	\N	2023-09-22 18:18:14.294394	2023-09-22 18:18:14.294394	\N
155	155	77.99	USD	\N	2023-09-22 18:18:14.379362	2023-09-22 18:18:14.379362	\N
156	156	51.99	USD	\N	2023-09-22 18:18:14.482416	2023-09-22 18:18:14.482416	\N
157	157	70.99	USD	\N	2023-09-22 18:18:14.572451	2023-09-22 18:18:14.572451	\N
158	158	81.99	USD	\N	2023-09-22 18:18:14.646102	2023-09-22 18:18:14.646102	\N
159	159	85.99	USD	\N	2023-09-22 18:18:14.72538	2023-09-22 18:18:14.72538	\N
160	160	62.99	USD	\N	2023-09-22 18:18:14.81497	2023-09-22 18:18:14.81497	\N
161	161	81.99	USD	\N	2023-09-22 18:18:14.917254	2023-09-22 18:18:14.917254	\N
162	162	51.99	USD	\N	2023-09-22 18:18:15.098202	2023-09-22 18:18:15.098202	\N
163	163	23.99	USD	\N	2023-09-22 18:18:15.178549	2023-09-22 18:18:15.178549	\N
164	164	16.99	USD	\N	2023-09-22 18:18:15.301891	2023-09-22 18:18:15.301891	\N
165	165	20.99	USD	\N	2023-09-22 18:18:15.401838	2023-09-22 18:18:15.401838	\N
166	166	89.99	USD	\N	2023-09-22 18:18:15.504339	2023-09-22 18:18:15.504339	\N
167	167	18.99	USD	\N	2023-09-22 18:18:15.62018	2023-09-22 18:18:15.62018	\N
168	168	54.99	USD	\N	2023-09-22 18:18:15.724049	2023-09-22 18:18:15.724049	\N
169	169	62.99	USD	\N	2023-09-22 18:18:15.815946	2023-09-22 18:18:15.815946	\N
170	170	82.99	USD	\N	2023-09-22 18:18:15.949272	2023-09-22 18:18:15.949272	\N
171	171	54.99	USD	\N	2023-09-22 18:18:16.047961	2023-09-22 18:18:16.047961	\N
172	172	35.99	USD	\N	2023-09-22 18:18:16.176776	2023-09-22 18:18:16.176776	\N
173	173	41.99	USD	\N	2023-09-22 18:18:16.255124	2023-09-22 18:18:16.255124	\N
174	174	90.99	USD	\N	2023-09-22 18:18:16.331224	2023-09-22 18:18:16.331224	\N
175	175	81.99	USD	\N	2023-09-22 18:18:16.410792	2023-09-22 18:18:16.410792	\N
176	176	24.99	USD	\N	2023-09-22 18:18:16.482341	2023-09-22 18:18:16.482341	\N
177	177	25.99	USD	\N	2023-09-22 18:18:16.559649	2023-09-22 18:18:16.559649	\N
178	178	60.99	USD	\N	2023-09-22 18:18:16.634795	2023-09-22 18:18:16.634795	\N
179	179	64.99	USD	\N	2023-09-22 18:18:16.700921	2023-09-22 18:18:16.700921	\N
180	180	27.99	USD	\N	2023-09-22 18:18:16.76536	2023-09-22 18:18:16.76536	\N
181	181	23.99	USD	\N	2023-09-22 18:18:16.832211	2023-09-22 18:18:16.832211	\N
182	182	14.99	USD	\N	2023-09-22 18:18:16.915174	2023-09-22 18:18:16.915174	\N
183	183	25.99	USD	\N	2023-09-22 18:18:16.990182	2023-09-22 18:18:16.990182	\N
184	184	48.99	USD	\N	2023-09-22 18:18:17.057948	2023-09-22 18:18:17.057948	\N
185	185	65.99	USD	\N	2023-09-22 18:18:17.139101	2023-09-22 18:18:17.139101	\N
186	186	68.99	USD	\N	2023-09-22 18:18:17.202938	2023-09-22 18:18:17.202938	\N
187	187	94.99	USD	\N	2023-09-22 18:18:17.291188	2023-09-22 18:18:17.291188	\N
188	188	19.99	USD	\N	2023-09-22 18:18:17.35702	2023-09-22 18:18:17.35702	\N
189	189	82.99	USD	\N	2023-09-22 18:18:17.418428	2023-09-22 18:18:17.418428	\N
190	190	29.99	USD	\N	2023-09-22 18:18:17.506308	2023-09-22 18:18:17.506308	\N
191	191	42.99	USD	\N	2023-09-22 18:18:17.602633	2023-09-22 18:18:17.602633	\N
192	192	21.99	USD	\N	2023-09-22 18:18:17.675466	2023-09-22 18:18:17.675466	\N
193	193	69.99	USD	\N	2023-09-22 18:18:17.742274	2023-09-22 18:18:17.742274	\N
194	194	22.99	USD	\N	2023-09-22 18:18:17.81554	2023-09-22 18:18:17.81554	\N
195	195	38.99	USD	\N	2023-09-22 18:18:17.87767	2023-09-22 18:18:17.87767	\N
196	196	69.99	USD	\N	2023-09-22 18:18:17.954714	2023-09-22 18:18:17.954714	\N
197	197	16.99	USD	\N	2023-09-22 18:18:18.025316	2023-09-22 18:18:18.025316	\N
198	198	86.99	USD	\N	2023-09-22 18:18:18.090664	2023-09-22 18:18:18.090664	\N
199	199	49.99	USD	\N	2023-09-22 18:18:18.151493	2023-09-22 18:18:18.151493	\N
200	200	45.99	USD	\N	2023-09-22 18:18:18.218444	2023-09-22 18:18:18.218444	\N
201	201	15.99	USD	\N	2023-09-22 18:18:18.348571	2023-09-22 18:18:18.348571	\N
202	202	92.99	USD	\N	2023-09-22 18:18:18.428498	2023-09-22 18:18:18.428498	\N
203	203	38.99	USD	\N	2023-09-22 18:18:18.507156	2023-09-22 18:18:18.507156	\N
204	204	40.99	USD	\N	2023-09-22 18:18:18.566656	2023-09-22 18:18:18.566656	\N
205	205	75.99	USD	\N	2023-09-22 18:18:18.628198	2023-09-22 18:18:18.628198	\N
206	206	42.99	USD	\N	2023-09-22 18:18:18.695905	2023-09-22 18:18:18.695905	\N
207	207	10.99	USD	\N	2023-09-22 18:18:18.759619	2023-09-22 18:18:18.759619	\N
208	208	70.99	USD	\N	2023-09-22 18:18:18.818008	2023-09-22 18:18:18.818008	\N
209	209	77.99	USD	\N	2023-09-22 18:18:18.881408	2023-09-22 18:18:18.881408	\N
210	210	30.99	USD	\N	2023-09-22 18:18:18.946369	2023-09-22 18:18:18.946369	\N
211	211	51.99	USD	\N	2023-09-22 18:18:19.016874	2023-09-22 18:18:19.016874	\N
212	212	26.99	USD	\N	2023-09-22 18:18:19.079229	2023-09-22 18:18:19.079229	\N
213	213	19.99	USD	\N	2023-09-22 18:18:19.150167	2023-09-22 18:18:19.150167	\N
214	214	85.99	USD	\N	2023-09-22 18:18:19.219069	2023-09-22 18:18:19.219069	\N
215	215	60.99	USD	\N	2023-09-22 18:18:19.298104	2023-09-22 18:18:19.298104	\N
216	216	99.99	USD	\N	2023-09-22 18:18:19.363894	2023-09-22 18:18:19.363894	\N
217	217	95.99	USD	\N	2023-09-22 18:18:19.425972	2023-09-22 18:18:19.425972	\N
218	218	29.99	USD	\N	2023-09-22 18:18:19.484928	2023-09-22 18:18:19.484928	\N
219	219	76.99	USD	\N	2023-09-22 18:18:19.550506	2023-09-22 18:18:19.550506	\N
220	220	71.99	USD	\N	2023-09-22 18:18:19.63698	2023-09-22 18:18:19.63698	\N
221	221	95.99	USD	\N	2023-09-22 18:18:19.697101	2023-09-22 18:18:19.697101	\N
222	222	19.99	USD	\N	2023-09-22 18:18:19.767961	2023-09-22 18:18:19.767961	\N
223	223	94.99	USD	\N	2023-09-22 18:18:19.834287	2023-09-22 18:18:19.834287	\N
224	224	89.99	USD	\N	2023-09-22 18:18:19.901632	2023-09-22 18:18:19.901632	\N
225	225	58.99	USD	\N	2023-09-22 18:18:19.965659	2023-09-22 18:18:19.965659	\N
226	226	64.99	USD	\N	2023-09-22 18:18:20.036945	2023-09-22 18:18:20.036945	\N
227	227	66.99	USD	\N	2023-09-22 18:18:20.119967	2023-09-22 18:18:20.119967	\N
228	228	46.99	USD	\N	2023-09-22 18:18:20.183351	2023-09-22 18:18:20.183351	\N
229	229	49.99	USD	\N	2023-09-22 18:18:20.256893	2023-09-22 18:18:20.256893	\N
230	230	88.99	USD	\N	2023-09-22 18:18:20.325095	2023-09-22 18:18:20.325095	\N
231	231	67.99	USD	\N	2023-09-22 18:18:20.388639	2023-09-22 18:18:20.388639	\N
232	232	19.99	USD	\N	2023-09-22 18:18:20.466417	2023-09-22 18:18:20.466417	\N
\.


--
-- Name: spree_prices_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_prices_id_seq', 232, true);


--
-- Data for Name: spree_product_option_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_product_option_types (id, "position", product_id, option_type_id, created_at, updated_at) FROM stdin;
1	1	1	1	2023-09-22 18:17:16.962974	2023-09-22 18:17:16.962974
2	2	1	3	2023-09-22 18:17:16.966992	2023-09-22 18:17:16.966992
3	1	2	1	2023-09-22 18:17:17.154524	2023-09-22 18:17:17.154524
4	2	2	3	2023-09-22 18:17:17.158254	2023-09-22 18:17:17.158254
5	1	3	1	2023-09-22 18:17:17.335124	2023-09-22 18:17:17.335124
6	2	3	3	2023-09-22 18:17:17.339052	2023-09-22 18:17:17.339052
7	1	4	1	2023-09-22 18:17:17.517323	2023-09-22 18:17:17.517323
8	2	4	3	2023-09-22 18:17:17.521378	2023-09-22 18:17:17.521378
9	1	5	1	2023-09-22 18:17:17.691708	2023-09-22 18:17:17.691708
10	2	5	3	2023-09-22 18:17:17.695939	2023-09-22 18:17:17.695939
11	1	6	1	2023-09-22 18:17:17.859394	2023-09-22 18:17:17.859394
12	2	6	3	2023-09-22 18:17:17.885591	2023-09-22 18:17:17.885591
13	1	7	1	2023-09-22 18:17:18.121411	2023-09-22 18:17:18.121411
14	2	7	3	2023-09-22 18:17:18.124968	2023-09-22 18:17:18.124968
15	1	8	1	2023-09-22 18:17:18.297509	2023-09-22 18:17:18.297509
16	2	8	3	2023-09-22 18:17:18.301397	2023-09-22 18:17:18.301397
17	1	9	1	2023-09-22 18:17:18.476714	2023-09-22 18:17:18.476714
18	2	9	3	2023-09-22 18:17:18.481318	2023-09-22 18:17:18.481318
19	1	10	1	2023-09-22 18:17:18.647568	2023-09-22 18:17:18.647568
20	2	10	3	2023-09-22 18:17:18.653612	2023-09-22 18:17:18.653612
21	1	11	1	2023-09-22 18:17:18.823672	2023-09-22 18:17:18.823672
22	2	11	3	2023-09-22 18:17:18.826753	2023-09-22 18:17:18.826753
23	1	12	1	2023-09-22 18:17:18.996993	2023-09-22 18:17:18.996993
24	2	12	3	2023-09-22 18:17:19.000748	2023-09-22 18:17:19.000748
25	1	13	1	2023-09-22 18:17:19.172311	2023-09-22 18:17:19.172311
26	2	13	3	2023-09-22 18:17:19.175972	2023-09-22 18:17:19.175972
27	1	14	1	2023-09-22 18:17:19.342667	2023-09-22 18:17:19.342667
28	2	14	3	2023-09-22 18:17:19.346489	2023-09-22 18:17:19.346489
29	1	15	1	2023-09-22 18:17:19.51182	2023-09-22 18:17:19.51182
30	2	15	3	2023-09-22 18:17:19.515303	2023-09-22 18:17:19.515303
31	1	16	1	2023-09-22 18:17:19.721216	2023-09-22 18:17:19.721216
32	2	16	3	2023-09-22 18:17:19.761131	2023-09-22 18:17:19.761131
33	1	17	1	2023-09-22 18:17:19.937212	2023-09-22 18:17:19.937212
34	2	17	3	2023-09-22 18:17:19.940329	2023-09-22 18:17:19.940329
35	1	18	1	2023-09-22 18:17:20.108845	2023-09-22 18:17:20.108845
36	2	18	3	2023-09-22 18:17:20.112578	2023-09-22 18:17:20.112578
37	1	19	1	2023-09-22 18:17:20.281595	2023-09-22 18:17:20.281595
38	2	19	3	2023-09-22 18:17:20.285429	2023-09-22 18:17:20.285429
39	1	20	1	2023-09-22 18:17:20.457969	2023-09-22 18:17:20.457969
40	2	20	3	2023-09-22 18:17:20.462231	2023-09-22 18:17:20.462231
41	1	21	1	2023-09-22 18:17:20.634246	2023-09-22 18:17:20.634246
42	2	21	3	2023-09-22 18:17:20.63877	2023-09-22 18:17:20.63877
43	1	22	1	2023-09-22 18:17:20.807415	2023-09-22 18:17:20.807415
44	2	22	3	2023-09-22 18:17:20.810951	2023-09-22 18:17:20.810951
45	1	23	1	2023-09-22 18:17:20.983697	2023-09-22 18:17:20.983697
46	2	23	3	2023-09-22 18:17:20.987044	2023-09-22 18:17:20.987044
47	1	24	1	2023-09-22 18:17:21.163645	2023-09-22 18:17:21.163645
48	2	24	3	2023-09-22 18:17:21.16753	2023-09-22 18:17:21.16753
49	1	25	1	2023-09-22 18:17:21.337164	2023-09-22 18:17:21.337164
50	2	25	3	2023-09-22 18:17:21.341609	2023-09-22 18:17:21.341609
51	1	26	1	2023-09-22 18:17:21.589452	2023-09-22 18:17:21.589452
52	2	26	3	2023-09-22 18:17:21.594072	2023-09-22 18:17:21.594072
53	1	27	1	2023-09-22 18:17:21.772159	2023-09-22 18:17:21.772159
54	2	27	3	2023-09-22 18:17:21.775478	2023-09-22 18:17:21.775478
55	1	28	1	2023-09-22 18:17:21.954077	2023-09-22 18:17:21.954077
56	2	28	3	2023-09-22 18:17:21.957646	2023-09-22 18:17:21.957646
57	1	29	1	2023-09-22 18:17:22.133047	2023-09-22 18:17:22.133047
58	2	29	3	2023-09-22 18:17:22.137054	2023-09-22 18:17:22.137054
59	1	30	1	2023-09-22 18:17:22.309397	2023-09-22 18:17:22.309397
60	2	30	3	2023-09-22 18:17:22.313766	2023-09-22 18:17:22.313766
61	1	31	1	2023-09-22 18:17:22.481551	2023-09-22 18:17:22.481551
62	2	31	3	2023-09-22 18:17:22.487767	2023-09-22 18:17:22.487767
63	1	32	1	2023-09-22 18:17:22.660955	2023-09-22 18:17:22.660955
64	2	32	3	2023-09-22 18:17:22.664094	2023-09-22 18:17:22.664094
65	1	33	1	2023-09-22 18:17:22.83469	2023-09-22 18:17:22.83469
66	2	33	3	2023-09-22 18:17:22.838595	2023-09-22 18:17:22.838595
67	1	34	1	2023-09-22 18:17:23.008324	2023-09-22 18:17:23.008324
68	2	34	3	2023-09-22 18:17:23.012425	2023-09-22 18:17:23.012425
69	1	35	1	2023-09-22 18:17:23.185564	2023-09-22 18:17:23.185564
70	2	35	3	2023-09-22 18:17:23.189795	2023-09-22 18:17:23.189795
71	1	36	1	2023-09-22 18:17:23.443273	2023-09-22 18:17:23.443273
72	2	36	2	2023-09-22 18:17:23.448059	2023-09-22 18:17:23.448059
73	3	36	3	2023-09-22 18:17:23.452571	2023-09-22 18:17:23.452571
74	1	37	1	2023-09-22 18:17:23.627	2023-09-22 18:17:23.627
75	2	37	2	2023-09-22 18:17:23.631342	2023-09-22 18:17:23.631342
76	3	37	3	2023-09-22 18:17:23.635639	2023-09-22 18:17:23.635639
77	1	38	1	2023-09-22 18:17:23.806161	2023-09-22 18:17:23.806161
78	2	38	2	2023-09-22 18:17:23.809339	2023-09-22 18:17:23.809339
79	3	38	3	2023-09-22 18:17:23.813566	2023-09-22 18:17:23.813566
80	1	39	1	2023-09-22 18:17:23.991348	2023-09-22 18:17:23.991348
81	2	39	2	2023-09-22 18:17:23.995064	2023-09-22 18:17:23.995064
82	3	39	3	2023-09-22 18:17:23.998401	2023-09-22 18:17:23.998401
83	1	40	1	2023-09-22 18:17:24.173699	2023-09-22 18:17:24.173699
84	2	40	2	2023-09-22 18:17:24.177179	2023-09-22 18:17:24.177179
85	3	40	3	2023-09-22 18:17:24.180851	2023-09-22 18:17:24.180851
86	1	41	1	2023-09-22 18:17:24.354866	2023-09-22 18:17:24.354866
87	2	41	2	2023-09-22 18:17:24.358707	2023-09-22 18:17:24.358707
88	3	41	3	2023-09-22 18:17:24.362465	2023-09-22 18:17:24.362465
89	1	42	1	2023-09-22 18:17:24.536478	2023-09-22 18:17:24.536478
90	2	42	2	2023-09-22 18:17:24.540951	2023-09-22 18:17:24.540951
91	3	42	3	2023-09-22 18:17:24.5446	2023-09-22 18:17:24.5446
92	1	43	1	2023-09-22 18:17:24.715942	2023-09-22 18:17:24.715942
93	2	43	2	2023-09-22 18:17:24.720793	2023-09-22 18:17:24.720793
94	3	43	3	2023-09-22 18:17:24.725177	2023-09-22 18:17:24.725177
95	1	44	1	2023-09-22 18:17:24.897852	2023-09-22 18:17:24.897852
96	2	44	2	2023-09-22 18:17:24.901911	2023-09-22 18:17:24.901911
97	3	44	3	2023-09-22 18:17:24.905724	2023-09-22 18:17:24.905724
98	1	45	1	2023-09-22 18:17:25.074698	2023-09-22 18:17:25.074698
99	2	45	2	2023-09-22 18:17:25.078893	2023-09-22 18:17:25.078893
100	3	45	3	2023-09-22 18:17:25.083101	2023-09-22 18:17:25.083101
101	1	46	1	2023-09-22 18:17:25.295636	2023-09-22 18:17:25.295636
102	2	46	2	2023-09-22 18:17:25.341785	2023-09-22 18:17:25.341785
103	3	46	3	2023-09-22 18:17:25.345875	2023-09-22 18:17:25.345875
104	1	47	1	2023-09-22 18:17:25.515058	2023-09-22 18:17:25.515058
105	2	47	2	2023-09-22 18:17:25.518254	2023-09-22 18:17:25.518254
106	3	47	3	2023-09-22 18:17:25.521336	2023-09-22 18:17:25.521336
107	1	48	1	2023-09-22 18:17:25.694064	2023-09-22 18:17:25.694064
108	2	48	2	2023-09-22 18:17:25.697792	2023-09-22 18:17:25.697792
109	3	48	3	2023-09-22 18:17:25.70128	2023-09-22 18:17:25.70128
110	1	49	1	2023-09-22 18:17:25.87811	2023-09-22 18:17:25.87811
111	2	49	2	2023-09-22 18:17:25.881852	2023-09-22 18:17:25.881852
112	3	49	3	2023-09-22 18:17:25.885352	2023-09-22 18:17:25.885352
113	1	50	1	2023-09-22 18:17:26.064201	2023-09-22 18:17:26.064201
114	2	50	2	2023-09-22 18:17:26.068647	2023-09-22 18:17:26.068647
115	3	50	3	2023-09-22 18:17:26.072209	2023-09-22 18:17:26.072209
116	1	51	1	2023-09-22 18:17:26.240312	2023-09-22 18:17:26.240312
117	2	51	2	2023-09-22 18:17:26.244566	2023-09-22 18:17:26.244566
118	3	51	3	2023-09-22 18:17:26.248697	2023-09-22 18:17:26.248697
119	1	52	1	2023-09-22 18:17:26.446229	2023-09-22 18:17:26.446229
120	2	52	2	2023-09-22 18:17:26.450491	2023-09-22 18:17:26.450491
121	3	52	3	2023-09-22 18:17:26.4546	2023-09-22 18:17:26.4546
122	1	53	1	2023-09-22 18:17:26.621941	2023-09-22 18:17:26.621941
123	2	53	2	2023-09-22 18:17:26.628407	2023-09-22 18:17:26.628407
124	3	53	3	2023-09-22 18:17:26.632416	2023-09-22 18:17:26.632416
125	1	54	1	2023-09-22 18:17:26.798963	2023-09-22 18:17:26.798963
126	2	54	2	2023-09-22 18:17:26.803302	2023-09-22 18:17:26.803302
127	3	54	3	2023-09-22 18:17:26.806217	2023-09-22 18:17:26.806217
128	1	55	1	2023-09-22 18:17:26.975089	2023-09-22 18:17:26.975089
129	2	55	2	2023-09-22 18:17:26.978267	2023-09-22 18:17:26.978267
130	3	55	3	2023-09-22 18:17:26.981595	2023-09-22 18:17:26.981595
131	1	56	1	2023-09-22 18:17:27.149052	2023-09-22 18:17:27.149052
132	2	56	2	2023-09-22 18:17:27.15224	2023-09-22 18:17:27.15224
133	3	56	3	2023-09-22 18:17:27.155363	2023-09-22 18:17:27.155363
134	1	57	1	2023-09-22 18:17:27.406655	2023-09-22 18:17:27.406655
135	2	57	2	2023-09-22 18:17:27.410814	2023-09-22 18:17:27.410814
136	3	57	3	2023-09-22 18:17:27.414367	2023-09-22 18:17:27.414367
137	1	58	1	2023-09-22 18:17:27.58812	2023-09-22 18:17:27.58812
138	2	58	3	2023-09-22 18:17:27.592068	2023-09-22 18:17:27.592068
139	1	59	1	2023-09-22 18:17:27.759207	2023-09-22 18:17:27.759207
140	2	59	3	2023-09-22 18:17:27.763003	2023-09-22 18:17:27.763003
141	1	60	1	2023-09-22 18:17:27.931132	2023-09-22 18:17:27.931132
142	2	60	3	2023-09-22 18:17:27.934386	2023-09-22 18:17:27.934386
143	1	61	1	2023-09-22 18:17:28.108548	2023-09-22 18:17:28.108548
144	2	61	3	2023-09-22 18:17:28.111715	2023-09-22 18:17:28.111715
145	1	62	1	2023-09-22 18:17:28.281386	2023-09-22 18:17:28.281386
146	2	62	3	2023-09-22 18:17:28.284716	2023-09-22 18:17:28.284716
147	1	63	1	2023-09-22 18:17:28.455144	2023-09-22 18:17:28.455144
148	2	63	3	2023-09-22 18:17:28.459084	2023-09-22 18:17:28.459084
149	1	64	1	2023-09-22 18:17:28.63255	2023-09-22 18:17:28.63255
150	2	64	3	2023-09-22 18:17:28.636955	2023-09-22 18:17:28.636955
151	1	65	1	2023-09-22 18:17:28.805498	2023-09-22 18:17:28.805498
152	2	65	3	2023-09-22 18:17:28.809358	2023-09-22 18:17:28.809358
153	1	66	1	2023-09-22 18:17:28.993405	2023-09-22 18:17:28.993405
154	2	66	3	2023-09-22 18:17:29.052692	2023-09-22 18:17:29.052692
155	1	67	1	2023-09-22 18:17:29.228625	2023-09-22 18:17:29.228625
156	2	67	3	2023-09-22 18:17:29.232078	2023-09-22 18:17:29.232078
157	1	68	1	2023-09-22 18:17:29.400973	2023-09-22 18:17:29.400973
158	2	68	3	2023-09-22 18:17:29.404932	2023-09-22 18:17:29.404932
159	1	69	1	2023-09-22 18:17:29.575391	2023-09-22 18:17:29.575391
160	2	69	3	2023-09-22 18:17:29.579248	2023-09-22 18:17:29.579248
161	1	70	1	2023-09-22 18:17:29.747077	2023-09-22 18:17:29.747077
162	2	70	3	2023-09-22 18:17:29.751464	2023-09-22 18:17:29.751464
163	1	71	1	2023-09-22 18:17:29.921449	2023-09-22 18:17:29.921449
164	2	71	3	2023-09-22 18:17:29.924854	2023-09-22 18:17:29.924854
165	1	72	1	2023-09-22 18:17:30.092876	2023-09-22 18:17:30.092876
166	2	72	3	2023-09-22 18:17:30.096443	2023-09-22 18:17:30.096443
167	1	73	1	2023-09-22 18:17:30.262656	2023-09-22 18:17:30.262656
168	2	73	3	2023-09-22 18:17:30.266971	2023-09-22 18:17:30.266971
169	1	74	1	2023-09-22 18:17:30.439472	2023-09-22 18:17:30.439472
170	2	74	3	2023-09-22 18:17:30.443461	2023-09-22 18:17:30.443461
171	1	75	1	2023-09-22 18:17:30.618963	2023-09-22 18:17:30.618963
172	2	75	3	2023-09-22 18:17:30.62338	2023-09-22 18:17:30.62338
173	1	76	1	2023-09-22 18:17:30.871196	2023-09-22 18:17:30.871196
174	2	76	3	2023-09-22 18:17:30.87535	2023-09-22 18:17:30.87535
175	1	77	1	2023-09-22 18:17:31.042004	2023-09-22 18:17:31.042004
176	2	77	3	2023-09-22 18:17:31.045249	2023-09-22 18:17:31.045249
177	1	78	1	2023-09-22 18:17:31.215493	2023-09-22 18:17:31.215493
178	2	78	3	2023-09-22 18:17:31.219064	2023-09-22 18:17:31.219064
179	1	79	1	2023-09-22 18:17:31.388059	2023-09-22 18:17:31.388059
180	2	79	3	2023-09-22 18:17:31.391892	2023-09-22 18:17:31.391892
181	1	80	1	2023-09-22 18:17:31.561717	2023-09-22 18:17:31.561717
182	2	80	3	2023-09-22 18:17:31.565586	2023-09-22 18:17:31.565586
183	1	81	1	2023-09-22 18:17:31.739203	2023-09-22 18:17:31.739203
184	2	81	3	2023-09-22 18:17:31.742343	2023-09-22 18:17:31.742343
185	1	82	1	2023-09-22 18:17:31.915691	2023-09-22 18:17:31.915691
186	2	82	3	2023-09-22 18:17:31.919012	2023-09-22 18:17:31.919012
187	1	83	1	2023-09-22 18:17:32.08685	2023-09-22 18:17:32.08685
188	2	83	3	2023-09-22 18:17:32.090452	2023-09-22 18:17:32.090452
189	1	84	1	2023-09-22 18:17:32.26372	2023-09-22 18:17:32.26372
190	2	84	3	2023-09-22 18:17:32.267439	2023-09-22 18:17:32.267439
191	1	85	1	2023-09-22 18:17:32.444237	2023-09-22 18:17:32.444237
192	2	85	3	2023-09-22 18:17:32.447952	2023-09-22 18:17:32.447952
193	1	86	1	2023-09-22 18:17:32.69422	2023-09-22 18:17:32.69422
194	2	86	3	2023-09-22 18:17:32.698404	2023-09-22 18:17:32.698404
195	1	87	1	2023-09-22 18:17:32.866101	2023-09-22 18:17:32.866101
196	2	87	3	2023-09-22 18:17:32.869691	2023-09-22 18:17:32.869691
197	1	88	1	2023-09-22 18:17:33.043528	2023-09-22 18:17:33.043528
198	2	88	3	2023-09-22 18:17:33.047032	2023-09-22 18:17:33.047032
199	1	89	1	2023-09-22 18:17:33.215803	2023-09-22 18:17:33.215803
200	2	89	3	2023-09-22 18:17:33.219308	2023-09-22 18:17:33.219308
201	1	90	1	2023-09-22 18:17:33.386602	2023-09-22 18:17:33.386602
202	2	90	3	2023-09-22 18:17:33.39154	2023-09-22 18:17:33.39154
203	1	91	1	2023-09-22 18:17:33.555459	2023-09-22 18:17:33.555459
204	2	91	3	2023-09-22 18:17:33.559696	2023-09-22 18:17:33.559696
205	1	92	1	2023-09-22 18:17:33.725407	2023-09-22 18:17:33.725407
206	2	92	3	2023-09-22 18:17:33.72964	2023-09-22 18:17:33.72964
207	1	93	1	2023-09-22 18:17:33.89854	2023-09-22 18:17:33.89854
208	2	93	3	2023-09-22 18:17:33.902068	2023-09-22 18:17:33.902068
209	1	94	1	2023-09-22 18:17:34.070228	2023-09-22 18:17:34.070228
210	2	94	3	2023-09-22 18:17:34.073731	2023-09-22 18:17:34.073731
211	1	95	1	2023-09-22 18:17:34.243935	2023-09-22 18:17:34.243935
212	2	95	3	2023-09-22 18:17:34.247915	2023-09-22 18:17:34.247915
213	1	96	1	2023-09-22 18:17:34.502616	2023-09-22 18:17:34.502616
214	2	96	3	2023-09-22 18:17:34.506442	2023-09-22 18:17:34.506442
215	1	97	1	2023-09-22 18:17:34.680133	2023-09-22 18:17:34.680133
216	2	97	3	2023-09-22 18:17:34.684552	2023-09-22 18:17:34.684552
217	1	98	1	2023-09-22 18:17:34.856657	2023-09-22 18:17:34.856657
218	2	98	3	2023-09-22 18:17:34.860074	2023-09-22 18:17:34.860074
219	1	99	1	2023-09-22 18:17:35.036359	2023-09-22 18:17:35.036359
220	2	99	3	2023-09-22 18:17:35.040292	2023-09-22 18:17:35.040292
221	1	100	1	2023-09-22 18:17:35.216846	2023-09-22 18:17:35.216846
222	2	100	3	2023-09-22 18:17:35.220716	2023-09-22 18:17:35.220716
223	1	101	1	2023-09-22 18:17:35.396625	2023-09-22 18:17:35.396625
224	2	101	3	2023-09-22 18:17:35.400633	2023-09-22 18:17:35.400633
225	1	102	1	2023-09-22 18:17:35.569601	2023-09-22 18:17:35.569601
226	2	102	3	2023-09-22 18:17:35.575792	2023-09-22 18:17:35.575792
227	1	103	1	2023-09-22 18:17:35.748389	2023-09-22 18:17:35.748389
228	2	103	3	2023-09-22 18:17:35.751713	2023-09-22 18:17:35.751713
229	1	104	1	2023-09-22 18:17:35.926942	2023-09-22 18:17:35.926942
230	2	104	3	2023-09-22 18:17:35.930434	2023-09-22 18:17:35.930434
231	1	105	1	2023-09-22 18:17:36.104727	2023-09-22 18:17:36.104727
232	2	105	3	2023-09-22 18:17:36.108801	2023-09-22 18:17:36.108801
233	1	106	1	2023-09-22 18:17:36.363809	2023-09-22 18:17:36.363809
234	2	106	3	2023-09-22 18:17:36.367985	2023-09-22 18:17:36.367985
235	1	107	1	2023-09-22 18:17:36.545806	2023-09-22 18:17:36.545806
236	2	107	3	2023-09-22 18:17:36.550257	2023-09-22 18:17:36.550257
237	1	108	1	2023-09-22 18:17:36.723161	2023-09-22 18:17:36.723161
238	2	108	3	2023-09-22 18:17:36.726505	2023-09-22 18:17:36.726505
239	1	109	1	2023-09-22 18:17:36.899817	2023-09-22 18:17:36.899817
240	2	109	3	2023-09-22 18:17:36.903507	2023-09-22 18:17:36.903507
241	1	110	1	2023-09-22 18:17:37.073023	2023-09-22 18:17:37.073023
242	2	110	3	2023-09-22 18:17:37.076708	2023-09-22 18:17:37.076708
243	1	111	1	2023-09-22 18:17:37.250647	2023-09-22 18:17:37.250647
244	2	111	3	2023-09-22 18:17:37.255319	2023-09-22 18:17:37.255319
245	1	112	1	2023-09-22 18:17:37.427803	2023-09-22 18:17:37.427803
246	2	112	3	2023-09-22 18:17:37.431748	2023-09-22 18:17:37.431748
247	1	113	1	2023-09-22 18:17:37.601584	2023-09-22 18:17:37.601584
248	2	113	3	2023-09-22 18:17:37.604723	2023-09-22 18:17:37.604723
249	1	114	1	2023-09-22 18:17:37.773633	2023-09-22 18:17:37.773633
250	2	114	3	2023-09-22 18:17:37.777674	2023-09-22 18:17:37.777674
251	1	115	1	2023-09-22 18:17:37.945016	2023-09-22 18:17:37.945016
252	2	115	3	2023-09-22 18:17:37.94864	2023-09-22 18:17:37.94864
253	1	116	1	2023-09-22 18:17:38.198011	2023-09-22 18:17:38.198011
254	2	116	3	2023-09-22 18:17:38.201598	2023-09-22 18:17:38.201598
\.


--
-- Name: spree_product_option_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_product_option_types_id_seq', 254, true);


--
-- Data for Name: spree_product_promotion_rules; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_product_promotion_rules (id, product_id, promotion_rule_id, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_product_promotion_rules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_product_promotion_rules_id_seq', 1, false);


--
-- Data for Name: spree_product_properties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_product_properties (id, value, product_id, property_id, created_at, updated_at, "position", show_property, filter_param) FROM stdin;
6	\N	12	6	2023-09-22 18:17:42.380919	2023-09-22 18:18:08.759462	6	t	\N
4	\N	12	4	2023-09-22 18:17:42.220331	2023-09-22 18:17:42.244848	4	t	\N
5	\N	12	5	2023-09-22 18:17:42.351137	2023-09-22 18:17:42.355467	5	t	\N
7	\N	12	7	2023-09-22 18:17:42.407896	2023-09-22 18:18:08.787497	7	t	\N
3	\N	12	3	2023-09-22 18:17:42.192392	2023-09-22 18:18:08.828856	3	t	\N
8	\N	12	8	2023-09-22 18:17:42.43615	2023-09-22 18:17:42.439641	8	t	\N
2	\N	12	2	2023-09-22 18:17:42.164822	2023-09-22 18:18:08.729831	2	t	\N
14	\N	13	6	2023-09-22 18:17:42.575426	2023-09-22 18:18:08.533128	6	t	\N
1	\N	12	1	2023-09-22 18:17:42.125301	2023-09-22 18:18:08.698447	1	t	\N
12	\N	13	4	2023-09-22 18:17:42.529066	2023-09-22 18:17:42.532252	4	t	\N
13	\N	13	5	2023-09-22 18:17:42.551587	2023-09-22 18:17:42.554801	5	t	\N
15	\N	13	7	2023-09-22 18:17:42.607958	2023-09-22 18:18:08.563493	7	t	\N
11	\N	13	3	2023-09-22 18:17:42.506529	2023-09-22 18:18:08.606628	3	t	\N
16	\N	13	8	2023-09-22 18:17:42.638214	2023-09-22 18:17:42.642242	8	t	\N
10	\N	13	2	2023-09-22 18:17:42.483704	2023-09-22 18:18:08.50069	2	t	\N
22	\N	14	6	2023-09-22 18:17:42.788283	2023-09-22 18:18:08.303469	6	t	\N
9	\N	13	1	2023-09-22 18:17:42.45936	2023-09-22 18:18:08.468878	1	t	\N
20	\N	14	4	2023-09-22 18:17:42.740197	2023-09-22 18:17:42.74399	4	t	\N
21	\N	14	5	2023-09-22 18:17:42.76393	2023-09-22 18:17:42.767484	5	t	\N
23	\N	14	7	2023-09-22 18:17:42.810392	2023-09-22 18:18:08.332789	7	t	\N
19	\N	14	3	2023-09-22 18:17:42.714944	2023-09-22 18:18:08.370234	3	t	\N
24	\N	14	8	2023-09-22 18:17:42.833697	2023-09-22 18:17:42.836867	8	t	\N
25	\N	15	1	2023-09-22 18:17:42.85801	2023-09-22 18:17:42.862739	1	t	\N
18	\N	14	2	2023-09-22 18:17:42.690557	2023-09-22 18:18:08.275312	2	t	\N
17	\N	14	1	2023-09-22 18:17:42.664911	2023-09-22 18:18:08.248061	1	t	\N
28	\N	15	4	2023-09-22 18:17:42.954149	2023-09-22 18:17:42.957535	4	t	\N
29	\N	15	5	2023-09-22 18:17:42.979612	2023-09-22 18:17:42.983083	5	t	\N
31	\N	15	7	2023-09-22 18:17:43.029308	2023-09-22 18:18:08.106624	7	t	\N
27	\N	15	3	2023-09-22 18:17:42.923648	2023-09-22 18:18:08.154092	3	t	\N
32	\N	15	8	2023-09-22 18:17:43.054782	2023-09-22 18:17:43.058298	8	t	\N
30	\N	15	6	2023-09-22 18:17:43.00439	2023-09-22 18:18:08.077201	6	t	\N
38	\N	16	6	2023-09-22 18:17:43.218855	2023-09-22 18:17:47.522096	6	t	\N
41	\N	17	1	2023-09-22 18:17:43.293031	2023-09-22 18:17:48.628188	1	t	\N
36	\N	16	4	2023-09-22 18:17:43.160377	2023-09-22 18:17:43.164672	4	t	\N
37	\N	16	5	2023-09-22 18:17:43.189262	2023-09-22 18:17:43.193895	5	t	\N
39	\N	16	7	2023-09-22 18:17:43.244944	2023-09-22 18:17:47.556895	7	t	\N
35	\N	16	3	2023-09-22 18:17:43.130365	2023-09-22 18:17:47.599472	3	t	\N
40	\N	16	8	2023-09-22 18:17:43.269233	2023-09-22 18:17:43.272818	8	t	\N
42	\N	17	2	2023-09-22 18:17:43.317144	2023-09-22 18:17:48.663256	2	t	\N
46	\N	17	6	2023-09-22 18:17:43.422551	2023-09-22 18:17:48.695953	6	t	\N
89	\N	79	1	2023-09-22 18:17:44.551613	2023-09-22 18:17:57.911861	1	t	\N
44	\N	17	4	2023-09-22 18:17:43.367579	2023-09-22 18:17:43.370711	4	t	\N
45	\N	17	5	2023-09-22 18:17:43.392749	2023-09-22 18:17:43.397315	5	t	\N
47	\N	17	7	2023-09-22 18:17:43.452216	2023-09-22 18:17:48.725618	7	t	\N
43	\N	17	3	2023-09-22 18:17:43.341118	2023-09-22 18:17:48.767665	3	t	\N
48	\N	17	8	2023-09-22 18:17:43.483124	2023-09-22 18:17:43.487122	8	t	\N
49	\N	18	1	2023-09-22 18:17:43.509755	2023-09-22 18:17:43.513295	1	t	\N
54	\N	18	6	2023-09-22 18:17:43.640115	2023-09-22 18:18:07.857734	6	t	\N
26	\N	15	2	2023-09-22 18:17:42.891897	2023-09-22 18:18:08.045643	2	t	\N
52	\N	18	4	2023-09-22 18:17:43.589283	2023-09-22 18:17:43.592768	4	t	\N
53	\N	18	5	2023-09-22 18:17:43.615047	2023-09-22 18:17:43.618306	5	t	\N
55	\N	18	7	2023-09-22 18:17:43.666872	2023-09-22 18:18:07.895723	7	t	\N
51	\N	18	3	2023-09-22 18:17:43.563865	2023-09-22 18:18:07.944936	3	t	\N
56	\N	18	8	2023-09-22 18:17:43.695919	2023-09-22 18:17:43.700441	8	t	\N
58	\N	19	2	2023-09-22 18:17:43.753656	2023-09-22 18:18:07.624981	2	t	\N
62	\N	19	6	2023-09-22 18:17:43.85042	2023-09-22 18:18:07.65925	6	t	\N
50	\N	18	2	2023-09-22 18:17:43.537728	2023-09-22 18:18:07.829771	2	t	\N
60	\N	19	4	2023-09-22 18:17:43.803603	2023-09-22 18:17:43.806937	4	t	\N
61	\N	19	5	2023-09-22 18:17:43.825992	2023-09-22 18:17:43.829401	5	t	\N
63	\N	19	7	2023-09-22 18:17:43.876039	2023-09-22 18:18:07.692877	7	t	\N
59	\N	19	3	2023-09-22 18:17:43.778986	2023-09-22 18:18:07.733036	3	t	\N
64	\N	19	8	2023-09-22 18:17:43.901703	2023-09-22 18:17:43.904875	8	t	\N
65	\N	76	1	2023-09-22 18:17:43.933679	2023-09-22 18:17:43.937775	1	t	\N
70	\N	76	6	2023-09-22 18:17:44.062568	2023-09-22 18:17:58.569831	6	t	\N
57	\N	19	1	2023-09-22 18:17:43.726554	2023-09-22 18:18:07.593564	1	t	\N
68	\N	76	4	2023-09-22 18:17:44.014037	2023-09-22 18:17:44.017552	4	t	\N
69	\N	76	5	2023-09-22 18:17:44.037776	2023-09-22 18:17:44.041436	5	t	\N
71	\N	76	7	2023-09-22 18:17:44.085307	2023-09-22 18:17:58.600902	7	t	\N
67	\N	76	3	2023-09-22 18:17:43.988033	2023-09-22 18:17:58.640256	3	t	\N
72	\N	76	8	2023-09-22 18:17:44.109143	2023-09-22 18:17:44.112873	8	t	\N
74	\N	77	2	2023-09-22 18:17:44.159147	2023-09-22 18:17:58.356867	2	t	\N
78	\N	77	6	2023-09-22 18:17:44.269052	2023-09-22 18:17:58.384355	6	t	\N
66	\N	76	2	2023-09-22 18:17:43.962279	2023-09-22 18:17:58.53906	2	t	\N
76	\N	77	4	2023-09-22 18:17:44.210784	2023-09-22 18:17:44.21505	4	t	\N
77	\N	77	5	2023-09-22 18:17:44.239842	2023-09-22 18:17:44.244114	5	t	\N
79	\N	77	7	2023-09-22 18:17:44.295772	2023-09-22 18:17:58.410881	7	t	\N
75	\N	77	3	2023-09-22 18:17:44.18314	2023-09-22 18:17:58.448042	3	t	\N
80	\N	77	8	2023-09-22 18:17:44.321481	2023-09-22 18:17:44.324718	8	t	\N
82	\N	78	2	2023-09-22 18:17:44.372574	2023-09-22 18:17:58.143994	2	t	\N
86	\N	78	6	2023-09-22 18:17:44.467259	2023-09-22 18:17:58.170822	6	t	\N
73	\N	77	1	2023-09-22 18:17:44.133503	2023-09-22 18:17:58.328821	1	t	\N
84	\N	78	4	2023-09-22 18:17:44.420913	2023-09-22 18:17:44.424124	4	t	\N
85	\N	78	5	2023-09-22 18:17:44.444581	2023-09-22 18:17:44.448653	5	t	\N
87	\N	78	7	2023-09-22 18:17:44.496783	2023-09-22 18:17:58.197228	7	t	\N
83	\N	78	3	2023-09-22 18:17:44.396814	2023-09-22 18:17:58.233472	3	t	\N
88	\N	78	8	2023-09-22 18:17:44.524182	2023-09-22 18:17:44.528361	8	t	\N
90	\N	79	2	2023-09-22 18:17:44.580724	2023-09-22 18:17:57.943548	2	t	\N
91	\N	79	3	2023-09-22 18:17:44.608819	2023-09-22 18:17:58.028999	3	t	\N
81	\N	78	1	2023-09-22 18:17:44.345399	2023-09-22 18:17:58.117765	1	t	\N
34	\N	16	2	2023-09-22 18:17:43.106569	2023-09-22 18:17:47.48645	2	t	\N
92	\N	79	4	2023-09-22 18:17:44.635928	2023-09-22 18:17:44.639389	4	t	\N
93	\N	79	5	2023-09-22 18:17:44.662754	2023-09-22 18:17:44.666	5	t	\N
95	\N	79	7	2023-09-22 18:17:44.716307	2023-09-22 18:17:44.719366	7	t	\N
96	\N	79	8	2023-09-22 18:17:44.74947	2023-09-22 18:17:44.75363	8	t	\N
102	\N	80	6	2023-09-22 18:17:44.899132	2023-09-22 18:17:57.771996	6	t	\N
94	\N	79	6	2023-09-22 18:17:44.688252	2023-09-22 18:17:57.973046	6	t	\N
100	\N	80	4	2023-09-22 18:17:44.855209	2023-09-22 18:17:44.858342	4	t	\N
101	\N	80	5	2023-09-22 18:17:44.877752	2023-09-22 18:17:44.881062	5	t	\N
99	\N	80	3	2023-09-22 18:17:44.832631	2023-09-22 18:17:57.823754	3	t	\N
103	\N	80	7	2023-09-22 18:17:44.920096	2023-09-22 18:17:44.923421	7	t	\N
104	\N	80	8	2023-09-22 18:17:44.942601	2023-09-22 18:17:44.945867	8	t	\N
98	\N	80	2	2023-09-22 18:17:44.809284	2023-09-22 18:17:57.740441	2	t	\N
110	\N	81	6	2023-09-22 18:17:45.099509	2023-09-22 18:17:57.588129	6	t	\N
97	\N	80	1	2023-09-22 18:17:44.780882	2023-09-22 18:17:57.711066	1	t	\N
108	\N	81	4	2023-09-22 18:17:45.045206	2023-09-22 18:17:45.049508	4	t	\N
109	\N	81	5	2023-09-22 18:17:45.073886	2023-09-22 18:17:45.077866	5	t	\N
107	\N	81	3	2023-09-22 18:17:45.016498	2023-09-22 18:17:57.634188	3	t	\N
111	\N	81	7	2023-09-22 18:17:45.124278	2023-09-22 18:17:45.127905	7	t	\N
112	\N	81	8	2023-09-22 18:17:45.148218	2023-09-22 18:17:45.151616	8	t	\N
106	\N	81	2	2023-09-22 18:17:44.987558	2023-09-22 18:17:57.561536	2	t	\N
118	\N	82	6	2023-09-22 18:17:45.296814	2023-09-22 18:17:57.383519	6	t	\N
105	\N	81	1	2023-09-22 18:17:44.964448	2023-09-22 18:17:57.531856	1	t	\N
116	\N	82	4	2023-09-22 18:17:45.242159	2023-09-22 18:17:45.245711	4	t	\N
117	\N	82	5	2023-09-22 18:17:45.268451	2023-09-22 18:17:45.272766	5	t	\N
119	\N	82	7	2023-09-22 18:17:45.328236	2023-09-22 18:17:57.410248	7	t	\N
115	\N	82	3	2023-09-22 18:17:45.218013	2023-09-22 18:17:57.446524	3	t	\N
120	\N	82	8	2023-09-22 18:17:45.352698	2023-09-22 18:17:45.355877	8	t	\N
114	\N	82	2	2023-09-22 18:17:45.194691	2023-09-22 18:17:57.357172	2	t	\N
126	\N	83	6	2023-09-22 18:17:45.511241	2023-09-22 18:17:57.192652	6	t	\N
113	\N	82	1	2023-09-22 18:17:45.170333	2023-09-22 18:17:57.330747	1	t	\N
124	\N	83	4	2023-09-22 18:17:45.456845	2023-09-22 18:17:45.46057	4	t	\N
125	\N	83	5	2023-09-22 18:17:45.484157	2023-09-22 18:17:45.487983	5	t	\N
123	\N	83	3	2023-09-22 18:17:45.429732	2023-09-22 18:17:57.241058	3	t	\N
127	\N	83	7	2023-09-22 18:17:45.544343	2023-09-22 18:17:45.548655	7	t	\N
128	\N	83	8	2023-09-22 18:17:45.576992	2023-09-22 18:17:45.581354	8	t	\N
122	\N	83	2	2023-09-22 18:17:45.404713	2023-09-22 18:17:57.164461	2	t	\N
134	\N	84	6	2023-09-22 18:17:45.735724	2023-09-22 18:17:57.002267	6	t	\N
121	\N	83	1	2023-09-22 18:17:45.376988	2023-09-22 18:17:57.135885	1	t	\N
132	\N	84	4	2023-09-22 18:17:45.686689	2023-09-22 18:17:45.690497	4	t	\N
133	\N	84	5	2023-09-22 18:17:45.711306	2023-09-22 18:17:45.714862	5	t	\N
131	\N	84	3	2023-09-22 18:17:45.66178	2023-09-22 18:17:57.052773	3	t	\N
135	\N	84	7	2023-09-22 18:17:45.760199	2023-09-22 18:17:45.763866	7	t	\N
136	\N	84	8	2023-09-22 18:17:45.783489	2023-09-22 18:17:45.786518	8	t	\N
137	\N	32	9	2023-09-22 18:17:45.818444	2023-09-22 18:17:45.821853	1	t	\N
138	\N	32	10	2023-09-22 18:17:45.853636	2023-09-22 18:17:45.857994	2	t	\N
139	\N	32	1	2023-09-22 18:17:45.883366	2023-09-22 18:17:45.887295	3	t	\N
140	\N	32	2	2023-09-22 18:17:45.908773	2023-09-22 18:17:45.912673	4	t	\N
141	\N	32	6	2023-09-22 18:17:45.935027	2023-09-22 18:17:45.938955	5	t	\N
142	\N	32	7	2023-09-22 18:17:45.958886	2023-09-22 18:17:45.962618	6	t	\N
143	\N	32	8	2023-09-22 18:17:45.985204	2023-09-22 18:17:45.988843	7	t	\N
144	\N	32	3	2023-09-22 18:17:46.011329	2023-09-22 18:17:46.014668	8	t	\N
145	\N	37	9	2023-09-22 18:17:46.037932	2023-09-22 18:17:46.041148	1	t	\N
146	\N	37	10	2023-09-22 18:17:46.063496	2023-09-22 18:17:46.066502	2	t	\N
147	\N	37	1	2023-09-22 18:17:46.088744	2023-09-22 18:17:46.093249	3	t	\N
148	\N	37	2	2023-09-22 18:17:46.118765	2023-09-22 18:17:46.122493	4	t	\N
149	\N	37	6	2023-09-22 18:17:46.149212	2023-09-22 18:17:46.153006	5	t	\N
150	\N	37	7	2023-09-22 18:17:46.177493	2023-09-22 18:17:46.181309	6	t	\N
151	\N	37	8	2023-09-22 18:17:46.204947	2023-09-22 18:17:46.208582	7	t	\N
152	\N	37	3	2023-09-22 18:17:46.231965	2023-09-22 18:17:46.235921	8	t	\N
153	\N	58	9	2023-09-22 18:17:46.261199	2023-09-22 18:17:46.264725	1	t	\N
154	\N	58	10	2023-09-22 18:17:46.287224	2023-09-22 18:17:46.291126	2	t	\N
155	\N	58	1	2023-09-22 18:17:46.310846	2023-09-22 18:17:46.314355	3	t	\N
156	\N	58	2	2023-09-22 18:17:46.334372	2023-09-22 18:17:46.338211	4	t	\N
157	\N	58	6	2023-09-22 18:17:46.356853	2023-09-22 18:17:46.360186	5	t	\N
158	\N	58	7	2023-09-22 18:17:46.385393	2023-09-22 18:17:46.389931	6	t	\N
159	\N	58	8	2023-09-22 18:17:46.415707	2023-09-22 18:17:46.419886	7	t	\N
160	\N	58	3	2023-09-22 18:17:46.44615	2023-09-22 18:17:46.450431	8	t	\N
161	\N	36	9	2023-09-22 18:17:46.475267	2023-09-22 18:17:46.479035	1	t	\N
162	\N	36	10	2023-09-22 18:17:46.511973	2023-09-22 18:17:46.515999	2	t	\N
163	\N	36	1	2023-09-22 18:17:46.542575	2023-09-22 18:17:46.546069	3	t	\N
164	\N	36	2	2023-09-22 18:17:46.568476	2023-09-22 18:17:46.571925	4	t	\N
165	\N	36	6	2023-09-22 18:17:46.597959	2023-09-22 18:17:46.601727	5	t	\N
166	\N	36	7	2023-09-22 18:17:46.627593	2023-09-22 18:17:46.630971	6	t	\N
167	\N	36	8	2023-09-22 18:17:46.657004	2023-09-22 18:17:46.661451	7	t	\N
168	\N	36	3	2023-09-22 18:17:46.692469	2023-09-22 18:17:46.697151	8	t	\N
169	\N	63	9	2023-09-22 18:17:46.731336	2023-09-22 18:17:46.735853	1	t	\N
170	\N	63	10	2023-09-22 18:17:46.761622	2023-09-22 18:17:46.765099	2	t	\N
171	\N	63	1	2023-09-22 18:17:46.787574	2023-09-22 18:17:46.791502	3	t	\N
172	\N	63	2	2023-09-22 18:17:46.813082	2023-09-22 18:17:46.816624	4	t	\N
173	\N	63	6	2023-09-22 18:17:46.838447	2023-09-22 18:17:46.842034	5	t	\N
174	\N	63	7	2023-09-22 18:17:46.863373	2023-09-22 18:17:46.866853	6	t	\N
175	\N	63	8	2023-09-22 18:17:46.890784	2023-09-22 18:17:46.894681	7	t	\N
176	\N	63	3	2023-09-22 18:17:46.917607	2023-09-22 18:17:46.920671	8	t	\N
177	\N	38	9	2023-09-22 18:17:46.946726	2023-09-22 18:17:46.950868	1	t	\N
178	\N	38	10	2023-09-22 18:17:46.979912	2023-09-22 18:17:46.984865	2	t	\N
179	\N	38	1	2023-09-22 18:17:47.011546	2023-09-22 18:17:47.015853	3	t	\N
180	\N	38	2	2023-09-22 18:17:47.040368	2023-09-22 18:17:47.044363	4	t	\N
181	\N	38	6	2023-09-22 18:17:47.067492	2023-09-22 18:17:47.071284	5	t	\N
182	\N	38	7	2023-09-22 18:17:47.094425	2023-09-22 18:17:47.098323	6	t	\N
130	\N	84	2	2023-09-22 18:17:45.636135	2023-09-22 18:17:56.973123	2	t	\N
183	\N	38	8	2023-09-22 18:17:47.120972	2023-09-22 18:17:47.12444	7	t	\N
184	\N	38	3	2023-09-22 18:17:47.148998	2023-09-22 18:17:47.152661	8	t	\N
185	\N	40	9	2023-09-22 18:17:47.178019	2023-09-22 18:17:47.181597	1	t	\N
186	\N	40	10	2023-09-22 18:17:47.204828	2023-09-22 18:17:47.208201	2	t	\N
187	\N	40	1	2023-09-22 18:17:47.233793	2023-09-22 18:17:47.23822	3	t	\N
188	\N	40	2	2023-09-22 18:17:47.265034	2023-09-22 18:17:47.269274	4	t	\N
189	\N	40	6	2023-09-22 18:17:47.2966	2023-09-22 18:17:47.300893	5	t	\N
190	\N	40	7	2023-09-22 18:17:47.323909	2023-09-22 18:17:47.327936	6	t	\N
191	\N	40	8	2023-09-22 18:17:47.352214	2023-09-22 18:17:47.356245	7	t	\N
192	\N	40	3	2023-09-22 18:17:47.379445	2023-09-22 18:17:47.382958	8	t	\N
193	\N	16	9	2023-09-22 18:17:47.406177	2023-09-22 18:17:47.40944	9	t	\N
194	\N	16	10	2023-09-22 18:17:47.431801	2023-09-22 18:17:47.434901	10	t	\N
33	\N	16	1	2023-09-22 18:17:43.081384	2023-09-22 18:17:47.461415	1	t	\N
195	\N	53	9	2023-09-22 18:17:47.628656	2023-09-22 18:17:47.632174	1	t	\N
196	\N	53	10	2023-09-22 18:17:47.657759	2023-09-22 18:17:47.661286	2	t	\N
197	\N	53	1	2023-09-22 18:17:47.684623	2023-09-22 18:17:47.687908	3	t	\N
198	\N	53	2	2023-09-22 18:17:47.712314	2023-09-22 18:17:47.715711	4	t	\N
199	\N	53	6	2023-09-22 18:17:47.741499	2023-09-22 18:17:47.744718	5	t	\N
200	\N	53	7	2023-09-22 18:17:47.765888	2023-09-22 18:17:47.771962	6	t	\N
201	\N	53	8	2023-09-22 18:17:47.802371	2023-09-22 18:17:47.806995	7	t	\N
202	\N	53	3	2023-09-22 18:17:47.837062	2023-09-22 18:17:47.8415	8	t	\N
203	\N	43	9	2023-09-22 18:17:47.870322	2023-09-22 18:17:47.874072	1	t	\N
204	\N	43	10	2023-09-22 18:17:47.903706	2023-09-22 18:17:47.907563	2	t	\N
205	\N	43	1	2023-09-22 18:17:47.93334	2023-09-22 18:17:47.936898	3	t	\N
206	\N	43	2	2023-09-22 18:17:47.961268	2023-09-22 18:17:47.964636	4	t	\N
207	\N	43	6	2023-09-22 18:17:47.989267	2023-09-22 18:17:47.992754	5	t	\N
208	\N	43	7	2023-09-22 18:17:48.018698	2023-09-22 18:17:48.022033	6	t	\N
209	\N	43	8	2023-09-22 18:17:48.047263	2023-09-22 18:17:48.052218	7	t	\N
210	\N	43	3	2023-09-22 18:17:48.084257	2023-09-22 18:17:48.088665	8	t	\N
211	\N	24	9	2023-09-22 18:17:48.120228	2023-09-22 18:17:48.125088	1	t	\N
212	\N	24	10	2023-09-22 18:17:48.15042	2023-09-22 18:17:48.154608	2	t	\N
213	\N	24	1	2023-09-22 18:17:48.17721	2023-09-22 18:17:48.180706	3	t	\N
214	\N	24	2	2023-09-22 18:17:48.202452	2023-09-22 18:17:48.206074	4	t	\N
215	\N	24	6	2023-09-22 18:17:48.22879	2023-09-22 18:17:48.232356	5	t	\N
216	\N	24	7	2023-09-22 18:17:48.254028	2023-09-22 18:17:48.257645	6	t	\N
217	\N	24	8	2023-09-22 18:17:48.280509	2023-09-22 18:17:48.283972	7	t	\N
218	\N	24	3	2023-09-22 18:17:48.304884	2023-09-22 18:17:48.308064	8	t	\N
219	\N	25	9	2023-09-22 18:17:48.336515	2023-09-22 18:17:48.340539	1	t	\N
220	\N	25	10	2023-09-22 18:17:48.370874	2023-09-22 18:17:48.375258	2	t	\N
221	\N	25	1	2023-09-22 18:17:48.401633	2023-09-22 18:17:48.405517	3	t	\N
222	\N	25	2	2023-09-22 18:17:48.429673	2023-09-22 18:17:48.43343	4	t	\N
223	\N	25	6	2023-09-22 18:17:48.455657	2023-09-22 18:17:48.459202	5	t	\N
224	\N	25	7	2023-09-22 18:17:48.483835	2023-09-22 18:17:48.487833	6	t	\N
225	\N	25	8	2023-09-22 18:17:48.513007	2023-09-22 18:17:48.51672	7	t	\N
226	\N	25	3	2023-09-22 18:17:48.5399	2023-09-22 18:17:48.543479	8	t	\N
227	\N	17	9	2023-09-22 18:17:48.567933	2023-09-22 18:17:48.571717	9	t	\N
228	\N	17	10	2023-09-22 18:17:48.592988	2023-09-22 18:17:48.596135	10	t	\N
229	\N	11	9	2023-09-22 18:17:48.795764	2023-09-22 18:17:48.799073	1	t	\N
230	\N	11	10	2023-09-22 18:17:48.821091	2023-09-22 18:17:48.824514	2	t	\N
231	\N	11	1	2023-09-22 18:17:48.844953	2023-09-22 18:17:48.847972	3	t	\N
232	\N	11	2	2023-09-22 18:17:48.870716	2023-09-22 18:17:48.874769	4	t	\N
233	\N	11	6	2023-09-22 18:17:48.898524	2023-09-22 18:17:48.902492	5	t	\N
234	\N	11	7	2023-09-22 18:17:48.928349	2023-09-22 18:17:48.934093	6	t	\N
235	\N	11	8	2023-09-22 18:17:48.959344	2023-09-22 18:17:48.9632	7	t	\N
236	\N	11	3	2023-09-22 18:17:48.987572	2023-09-22 18:17:48.99182	8	t	\N
237	\N	69	9	2023-09-22 18:17:49.017441	2023-09-22 18:17:49.020929	1	t	\N
238	\N	69	10	2023-09-22 18:17:49.044294	2023-09-22 18:17:49.047999	2	t	\N
239	\N	69	1	2023-09-22 18:17:49.068242	2023-09-22 18:17:49.0714	3	t	\N
240	\N	69	2	2023-09-22 18:17:49.090611	2023-09-22 18:17:49.093821	4	t	\N
241	\N	69	6	2023-09-22 18:17:49.114061	2023-09-22 18:17:49.117037	5	t	\N
242	\N	69	7	2023-09-22 18:17:49.133769	2023-09-22 18:17:49.136675	6	t	\N
243	\N	69	8	2023-09-22 18:17:49.163624	2023-09-22 18:17:49.168046	7	t	\N
244	\N	69	3	2023-09-22 18:17:49.194432	2023-09-22 18:17:49.198941	8	t	\N
245	\N	45	9	2023-09-22 18:17:49.224996	2023-09-22 18:17:49.229245	1	t	\N
246	\N	45	10	2023-09-22 18:17:49.255421	2023-09-22 18:17:49.259476	2	t	\N
247	\N	45	1	2023-09-22 18:17:49.283417	2023-09-22 18:17:49.287276	3	t	\N
248	\N	45	2	2023-09-22 18:17:49.310899	2023-09-22 18:17:49.314773	4	t	\N
249	\N	45	6	2023-09-22 18:17:49.338622	2023-09-22 18:17:49.34258	5	t	\N
250	\N	45	7	2023-09-22 18:17:49.364004	2023-09-22 18:17:49.367653	6	t	\N
251	\N	45	8	2023-09-22 18:17:49.391497	2023-09-22 18:17:49.394773	7	t	\N
252	\N	45	3	2023-09-22 18:17:49.415771	2023-09-22 18:17:49.422168	8	t	\N
253	\N	71	9	2023-09-22 18:17:49.452233	2023-09-22 18:17:49.456319	1	t	\N
254	\N	71	10	2023-09-22 18:17:49.482996	2023-09-22 18:17:49.487926	2	t	\N
255	\N	71	1	2023-09-22 18:17:49.512234	2023-09-22 18:17:49.51562	3	t	\N
256	\N	71	2	2023-09-22 18:17:49.53897	2023-09-22 18:17:49.54305	4	t	\N
257	\N	71	6	2023-09-22 18:17:49.564941	2023-09-22 18:17:49.568683	5	t	\N
258	\N	71	7	2023-09-22 18:17:49.591015	2023-09-22 18:17:49.594667	6	t	\N
259	\N	71	8	2023-09-22 18:17:49.619511	2023-09-22 18:17:49.623159	7	t	\N
260	\N	71	3	2023-09-22 18:17:49.645296	2023-09-22 18:17:49.648948	8	t	\N
261	\N	60	9	2023-09-22 18:17:49.672823	2023-09-22 18:17:49.676277	1	t	\N
262	\N	60	10	2023-09-22 18:17:49.702911	2023-09-22 18:17:49.707261	2	t	\N
263	\N	60	1	2023-09-22 18:17:49.736023	2023-09-22 18:17:49.740717	3	t	\N
264	\N	60	2	2023-09-22 18:17:49.769108	2023-09-22 18:17:49.773542	4	t	\N
265	\N	60	6	2023-09-22 18:17:49.801635	2023-09-22 18:17:49.805272	5	t	\N
266	\N	60	7	2023-09-22 18:17:49.829993	2023-09-22 18:17:49.833665	6	t	\N
267	\N	60	8	2023-09-22 18:17:49.858121	2023-09-22 18:17:49.861666	7	t	\N
268	\N	60	3	2023-09-22 18:17:49.887549	2023-09-22 18:17:49.891308	8	t	\N
269	\N	41	9	2023-09-22 18:17:49.916407	2023-09-22 18:17:49.919929	1	t	\N
270	\N	41	10	2023-09-22 18:17:49.941742	2023-09-22 18:17:49.944874	2	t	\N
271	\N	41	1	2023-09-22 18:17:49.963219	2023-09-22 18:17:49.966459	3	t	\N
272	\N	41	2	2023-09-22 18:17:49.992347	2023-09-22 18:17:49.997097	4	t	\N
273	\N	41	6	2023-09-22 18:17:50.020099	2023-09-22 18:17:50.024316	5	t	\N
274	\N	41	7	2023-09-22 18:17:50.0475	2023-09-22 18:17:50.051542	6	t	\N
275	\N	41	8	2023-09-22 18:17:50.072502	2023-09-22 18:17:50.076007	7	t	\N
276	\N	41	3	2023-09-22 18:17:50.097355	2023-09-22 18:17:50.10076	8	t	\N
277	\N	116	9	2023-09-22 18:17:50.122531	2023-09-22 18:17:50.12605	1	t	\N
278	\N	116	10	2023-09-22 18:17:50.151661	2023-09-22 18:17:50.155486	2	t	\N
279	\N	116	1	2023-09-22 18:17:50.177982	2023-09-22 18:17:50.181811	3	t	\N
280	\N	116	2	2023-09-22 18:17:50.203385	2023-09-22 18:17:50.206951	4	t	\N
281	\N	116	6	2023-09-22 18:17:50.22688	2023-09-22 18:17:50.230306	5	t	\N
282	\N	116	7	2023-09-22 18:17:50.255147	2023-09-22 18:17:50.259359	6	t	\N
283	\N	116	8	2023-09-22 18:17:50.286722	2023-09-22 18:17:50.291254	7	t	\N
284	\N	116	3	2023-09-22 18:17:50.318865	2023-09-22 18:17:50.323132	8	t	\N
285	\N	115	9	2023-09-22 18:17:50.349516	2023-09-22 18:17:50.353362	1	t	\N
286	\N	115	10	2023-09-22 18:17:50.37583	2023-09-22 18:17:50.379582	2	t	\N
287	\N	115	1	2023-09-22 18:17:50.399754	2023-09-22 18:17:50.403344	3	t	\N
288	\N	115	2	2023-09-22 18:17:50.423416	2023-09-22 18:17:50.427596	4	t	\N
289	\N	115	6	2023-09-22 18:17:50.447683	2023-09-22 18:17:50.451524	5	t	\N
290	\N	115	7	2023-09-22 18:17:50.471391	2023-09-22 18:17:50.474902	6	t	\N
291	\N	115	8	2023-09-22 18:17:50.495619	2023-09-22 18:17:50.49899	7	t	\N
292	\N	115	3	2023-09-22 18:17:50.518484	2023-09-22 18:17:50.521951	8	t	\N
293	\N	114	9	2023-09-22 18:17:50.548679	2023-09-22 18:17:50.552982	1	t	\N
294	\N	114	10	2023-09-22 18:17:50.580076	2023-09-22 18:17:50.584444	2	t	\N
295	\N	114	1	2023-09-22 18:17:50.610024	2023-09-22 18:17:50.614182	3	t	\N
296	\N	114	2	2023-09-22 18:17:50.6356	2023-09-22 18:17:50.639322	4	t	\N
297	\N	114	6	2023-09-22 18:17:50.661174	2023-09-22 18:17:50.664917	5	t	\N
298	\N	114	7	2023-09-22 18:17:50.686782	2023-09-22 18:17:50.69101	6	t	\N
299	\N	114	8	2023-09-22 18:17:50.714727	2023-09-22 18:17:50.718486	7	t	\N
300	\N	114	3	2023-09-22 18:17:50.743339	2023-09-22 18:17:50.746924	8	t	\N
301	\N	113	9	2023-09-22 18:17:50.769653	2023-09-22 18:17:50.772832	1	t	\N
302	\N	113	10	2023-09-22 18:17:50.794897	2023-09-22 18:17:50.797919	2	t	\N
303	\N	113	1	2023-09-22 18:17:50.820686	2023-09-22 18:17:50.824692	3	t	\N
304	\N	113	2	2023-09-22 18:17:50.84964	2023-09-22 18:17:50.853764	4	t	\N
305	\N	113	6	2023-09-22 18:17:50.88048	2023-09-22 18:17:50.884987	5	t	\N
306	\N	113	7	2023-09-22 18:17:50.911126	2023-09-22 18:17:50.914669	6	t	\N
307	\N	113	8	2023-09-22 18:17:50.938722	2023-09-22 18:17:50.942421	7	t	\N
308	\N	113	3	2023-09-22 18:17:50.966192	2023-09-22 18:17:50.969985	8	t	\N
309	\N	112	9	2023-09-22 18:17:50.99474	2023-09-22 18:17:50.998489	1	t	\N
310	\N	112	10	2023-09-22 18:17:51.023217	2023-09-22 18:17:51.026853	2	t	\N
311	\N	112	1	2023-09-22 18:17:51.04859	2023-09-22 18:17:51.052267	3	t	\N
312	\N	112	2	2023-09-22 18:17:51.073178	2023-09-22 18:17:51.076158	4	t	\N
313	\N	112	6	2023-09-22 18:17:51.10226	2023-09-22 18:17:51.106252	5	t	\N
314	\N	112	7	2023-09-22 18:17:51.130556	2023-09-22 18:17:51.13503	6	t	\N
315	\N	112	8	2023-09-22 18:17:51.161009	2023-09-22 18:17:51.165204	7	t	\N
316	\N	112	3	2023-09-22 18:17:51.187416	2023-09-22 18:17:51.191272	8	t	\N
317	\N	111	9	2023-09-22 18:17:51.214774	2023-09-22 18:17:51.218397	1	t	\N
318	\N	111	10	2023-09-22 18:17:51.242211	2023-09-22 18:17:51.246037	2	t	\N
319	\N	111	1	2023-09-22 18:17:51.266924	2023-09-22 18:17:51.270341	3	t	\N
320	\N	111	2	2023-09-22 18:17:51.290212	2023-09-22 18:17:51.293497	4	t	\N
321	\N	111	6	2023-09-22 18:17:51.313211	2023-09-22 18:17:51.316409	5	t	\N
322	\N	111	7	2023-09-22 18:17:51.349709	2023-09-22 18:17:51.353167	6	t	\N
323	\N	111	8	2023-09-22 18:17:51.377294	2023-09-22 18:17:51.381265	7	t	\N
324	\N	111	3	2023-09-22 18:17:51.405479	2023-09-22 18:17:51.409823	8	t	\N
325	\N	110	9	2023-09-22 18:17:51.435116	2023-09-22 18:17:51.438807	1	t	\N
326	\N	110	10	2023-09-22 18:17:51.45956	2023-09-22 18:17:51.462982	2	t	\N
327	\N	110	1	2023-09-22 18:17:51.480782	2023-09-22 18:17:51.484071	3	t	\N
328	\N	110	2	2023-09-22 18:17:51.502305	2023-09-22 18:17:51.50594	4	t	\N
329	\N	110	6	2023-09-22 18:17:51.525243	2023-09-22 18:17:51.528458	5	t	\N
330	\N	110	7	2023-09-22 18:17:51.546392	2023-09-22 18:17:51.549803	6	t	\N
331	\N	110	8	2023-09-22 18:17:51.568291	2023-09-22 18:17:51.571561	7	t	\N
332	\N	110	3	2023-09-22 18:17:51.590122	2023-09-22 18:17:51.5933	8	t	\N
333	\N	109	9	2023-09-22 18:17:51.611196	2023-09-22 18:17:51.614051	1	t	\N
334	\N	109	10	2023-09-22 18:17:51.641888	2023-09-22 18:17:51.645771	2	t	\N
335	\N	109	1	2023-09-22 18:17:51.670453	2023-09-22 18:17:51.674369	3	t	\N
336	\N	109	2	2023-09-22 18:17:51.698164	2023-09-22 18:17:51.70167	4	t	\N
337	\N	109	6	2023-09-22 18:17:51.723498	2023-09-22 18:17:51.726898	5	t	\N
338	\N	109	7	2023-09-22 18:17:51.747543	2023-09-22 18:17:51.751064	6	t	\N
339	\N	109	8	2023-09-22 18:17:51.774051	2023-09-22 18:17:51.777338	7	t	\N
340	\N	109	3	2023-09-22 18:17:51.799684	2023-09-22 18:17:51.802874	8	t	\N
341	\N	108	9	2023-09-22 18:17:51.826103	2023-09-22 18:17:51.829417	1	t	\N
342	\N	108	10	2023-09-22 18:17:51.84917	2023-09-22 18:17:51.852058	2	t	\N
343	\N	108	1	2023-09-22 18:17:51.871512	2023-09-22 18:17:51.875988	3	t	\N
344	\N	108	2	2023-09-22 18:17:51.897267	2023-09-22 18:17:51.901432	4	t	\N
345	\N	108	6	2023-09-22 18:17:51.924078	2023-09-22 18:17:51.928807	5	t	\N
346	\N	108	7	2023-09-22 18:17:51.952522	2023-09-22 18:17:51.955993	6	t	\N
347	\N	108	8	2023-09-22 18:17:51.976841	2023-09-22 18:17:51.980169	7	t	\N
348	\N	108	3	2023-09-22 18:17:52.000505	2023-09-22 18:17:52.003912	8	t	\N
349	\N	107	9	2023-09-22 18:17:52.026651	2023-09-22 18:17:52.03003	1	t	\N
350	\N	107	10	2023-09-22 18:17:52.051775	2023-09-22 18:17:52.055287	2	t	\N
351	\N	107	1	2023-09-22 18:17:52.075101	2023-09-22 18:17:52.078292	3	t	\N
352	\N	107	2	2023-09-22 18:17:52.112758	2023-09-22 18:17:52.183198	4	t	\N
353	\N	107	6	2023-09-22 18:17:52.213085	2023-09-22 18:17:52.217202	5	t	\N
354	\N	107	7	2023-09-22 18:17:52.241028	2023-09-22 18:17:52.245114	6	t	\N
355	\N	107	8	2023-09-22 18:17:52.270533	2023-09-22 18:17:52.274766	7	t	\N
356	\N	107	3	2023-09-22 18:17:52.298561	2023-09-22 18:17:52.302095	8	t	\N
357	\N	106	9	2023-09-22 18:17:52.326264	2023-09-22 18:17:52.33	1	t	\N
358	\N	106	10	2023-09-22 18:17:52.353301	2023-09-22 18:17:52.356602	2	t	\N
359	\N	106	1	2023-09-22 18:17:52.375976	2023-09-22 18:17:52.379224	3	t	\N
360	\N	106	2	2023-09-22 18:17:52.398619	2023-09-22 18:17:52.402076	4	t	\N
361	\N	106	6	2023-09-22 18:17:52.421697	2023-09-22 18:17:52.425135	5	t	\N
362	\N	106	7	2023-09-22 18:17:52.443121	2023-09-22 18:17:52.446119	6	t	\N
363	\N	106	8	2023-09-22 18:17:52.471628	2023-09-22 18:17:52.47547	7	t	\N
364	\N	106	3	2023-09-22 18:17:52.500875	2023-09-22 18:17:52.504804	8	t	\N
365	\N	105	9	2023-09-22 18:17:52.531497	2023-09-22 18:17:52.535321	1	t	\N
366	\N	105	10	2023-09-22 18:17:52.560407	2023-09-22 18:17:52.563632	2	t	\N
367	\N	105	1	2023-09-22 18:17:52.584298	2023-09-22 18:17:52.587739	3	t	\N
368	\N	105	2	2023-09-22 18:17:52.60851	2023-09-22 18:17:52.611834	4	t	\N
369	\N	105	6	2023-09-22 18:17:52.632673	2023-09-22 18:17:52.635911	5	t	\N
370	\N	105	7	2023-09-22 18:17:52.657154	2023-09-22 18:17:52.660381	6	t	\N
371	\N	105	8	2023-09-22 18:17:52.68234	2023-09-22 18:17:52.685723	7	t	\N
372	\N	105	3	2023-09-22 18:17:52.70572	2023-09-22 18:17:52.708665	8	t	\N
373	\N	104	9	2023-09-22 18:17:52.736902	2023-09-22 18:17:52.740619	1	t	\N
374	\N	104	10	2023-09-22 18:17:52.765569	2023-09-22 18:17:52.769308	2	t	\N
375	\N	104	1	2023-09-22 18:17:52.7907	2023-09-22 18:17:52.794637	3	t	\N
376	\N	104	2	2023-09-22 18:17:52.813234	2023-09-22 18:17:52.816661	4	t	\N
377	\N	104	6	2023-09-22 18:17:52.834948	2023-09-22 18:17:52.838207	5	t	\N
378	\N	104	7	2023-09-22 18:17:52.857366	2023-09-22 18:17:52.860726	6	t	\N
379	\N	104	8	2023-09-22 18:17:52.880288	2023-09-22 18:17:52.883501	7	t	\N
380	\N	104	3	2023-09-22 18:17:52.902457	2023-09-22 18:17:52.905938	8	t	\N
381	\N	103	9	2023-09-22 18:17:52.926474	2023-09-22 18:17:52.929797	1	t	\N
382	\N	103	10	2023-09-22 18:17:52.952424	2023-09-22 18:17:52.955395	2	t	\N
383	\N	103	1	2023-09-22 18:17:52.973378	2023-09-22 18:17:52.979177	3	t	\N
384	\N	103	2	2023-09-22 18:17:53.003624	2023-09-22 18:17:53.007464	4	t	\N
385	\N	103	6	2023-09-22 18:17:53.032905	2023-09-22 18:17:53.03689	5	t	\N
386	\N	103	7	2023-09-22 18:17:53.060707	2023-09-22 18:17:53.06411	6	t	\N
387	\N	103	8	2023-09-22 18:17:53.086243	2023-09-22 18:17:53.090267	7	t	\N
388	\N	103	3	2023-09-22 18:17:53.112358	2023-09-22 18:17:53.115709	8	t	\N
389	\N	102	9	2023-09-22 18:17:53.138727	2023-09-22 18:17:53.14198	1	t	\N
390	\N	102	10	2023-09-22 18:17:53.163292	2023-09-22 18:17:53.166745	2	t	\N
391	\N	102	1	2023-09-22 18:17:53.185441	2023-09-22 18:17:53.188833	3	t	\N
392	\N	102	2	2023-09-22 18:17:53.208003	2023-09-22 18:17:53.210944	4	t	\N
393	\N	102	6	2023-09-22 18:17:53.227319	2023-09-22 18:17:53.23021	5	t	\N
394	\N	102	7	2023-09-22 18:17:53.254817	2023-09-22 18:17:53.258613	6	t	\N
395	\N	102	8	2023-09-22 18:17:53.282251	2023-09-22 18:17:53.286188	7	t	\N
396	\N	102	3	2023-09-22 18:17:53.310641	2023-09-22 18:17:53.31456	8	t	\N
397	\N	101	9	2023-09-22 18:17:53.335896	2023-09-22 18:17:53.339415	1	t	\N
398	\N	101	10	2023-09-22 18:17:53.360914	2023-09-22 18:17:53.364196	2	t	\N
399	\N	101	1	2023-09-22 18:17:53.383093	2023-09-22 18:17:53.386402	3	t	\N
400	\N	101	2	2023-09-22 18:17:53.405132	2023-09-22 18:17:53.408267	4	t	\N
401	\N	101	6	2023-09-22 18:17:53.426622	2023-09-22 18:17:53.429991	5	t	\N
402	\N	101	7	2023-09-22 18:17:53.448864	2023-09-22 18:17:53.452234	6	t	\N
403	\N	101	8	2023-09-22 18:17:53.472914	2023-09-22 18:17:53.476139	7	t	\N
404	\N	101	3	2023-09-22 18:17:53.498177	2023-09-22 18:17:53.503037	8	t	\N
405	\N	100	9	2023-09-22 18:17:53.530711	2023-09-22 18:17:53.534923	1	t	\N
406	\N	100	10	2023-09-22 18:17:53.567276	2023-09-22 18:17:53.571796	2	t	\N
407	\N	100	1	2023-09-22 18:17:53.598075	2023-09-22 18:17:53.601773	3	t	\N
408	\N	100	2	2023-09-22 18:17:53.627457	2023-09-22 18:17:53.63135	4	t	\N
409	\N	100	6	2023-09-22 18:17:53.656498	2023-09-22 18:17:53.660537	5	t	\N
410	\N	100	7	2023-09-22 18:17:53.686529	2023-09-22 18:17:53.689942	6	t	\N
411	\N	100	8	2023-09-22 18:17:53.715256	2023-09-22 18:17:53.718759	7	t	\N
412	\N	100	3	2023-09-22 18:17:53.746606	2023-09-22 18:17:53.749765	8	t	\N
413	\N	99	9	2023-09-22 18:17:53.775615	2023-09-22 18:17:53.779702	1	t	\N
414	\N	99	10	2023-09-22 18:17:53.803065	2023-09-22 18:17:53.807011	2	t	\N
415	\N	99	1	2023-09-22 18:17:53.828111	2023-09-22 18:17:53.832038	3	t	\N
416	\N	99	2	2023-09-22 18:17:53.853096	2023-09-22 18:17:53.856289	4	t	\N
417	\N	99	6	2023-09-22 18:17:53.875129	2023-09-22 18:17:53.87859	5	t	\N
418	\N	99	7	2023-09-22 18:17:53.896567	2023-09-22 18:17:53.89989	6	t	\N
419	\N	99	8	2023-09-22 18:17:53.919191	2023-09-22 18:17:53.922615	7	t	\N
420	\N	99	3	2023-09-22 18:17:53.941693	2023-09-22 18:17:53.944996	8	t	\N
421	\N	98	9	2023-09-22 18:17:53.964648	2023-09-22 18:17:53.967904	1	t	\N
422	\N	98	10	2023-09-22 18:17:53.988157	2023-09-22 18:17:53.991568	2	t	\N
423	\N	98	1	2023-09-22 18:17:54.010547	2023-09-22 18:17:54.01628	3	t	\N
424	\N	98	2	2023-09-22 18:17:54.034429	2023-09-22 18:17:54.040096	4	t	\N
425	\N	98	6	2023-09-22 18:17:54.06269	2023-09-22 18:17:54.066565	5	t	\N
426	\N	98	7	2023-09-22 18:17:54.089107	2023-09-22 18:17:54.093697	6	t	\N
427	\N	98	8	2023-09-22 18:17:54.117943	2023-09-22 18:17:54.121745	7	t	\N
428	\N	98	3	2023-09-22 18:17:54.142435	2023-09-22 18:17:54.145817	8	t	\N
429	\N	97	9	2023-09-22 18:17:54.168325	2023-09-22 18:17:54.171619	1	t	\N
430	\N	97	10	2023-09-22 18:17:54.193472	2023-09-22 18:17:54.196752	2	t	\N
431	\N	97	1	2023-09-22 18:17:54.216325	2023-09-22 18:17:54.219753	3	t	\N
432	\N	97	2	2023-09-22 18:17:54.239484	2023-09-22 18:17:54.242727	4	t	\N
433	\N	97	6	2023-09-22 18:17:54.262665	2023-09-22 18:17:54.266589	5	t	\N
434	\N	97	7	2023-09-22 18:17:54.284889	2023-09-22 18:17:54.287769	6	t	\N
435	\N	97	8	2023-09-22 18:17:54.312882	2023-09-22 18:17:54.317433	7	t	\N
436	\N	97	3	2023-09-22 18:17:54.342039	2023-09-22 18:17:54.346046	8	t	\N
437	\N	96	9	2023-09-22 18:17:54.371759	2023-09-22 18:17:54.375543	1	t	\N
438	\N	96	10	2023-09-22 18:17:54.39938	2023-09-22 18:17:54.402782	2	t	\N
439	\N	96	1	2023-09-22 18:17:54.424723	2023-09-22 18:17:54.428076	3	t	\N
440	\N	96	2	2023-09-22 18:17:54.449299	2023-09-22 18:17:54.452468	4	t	\N
441	\N	96	6	2023-09-22 18:17:54.475877	2023-09-22 18:17:54.479456	5	t	\N
442	\N	96	7	2023-09-22 18:17:54.501262	2023-09-22 18:17:54.504514	6	t	\N
443	\N	96	8	2023-09-22 18:17:54.527829	2023-09-22 18:17:54.531046	7	t	\N
444	\N	96	3	2023-09-22 18:17:54.555237	2023-09-22 18:17:54.559486	8	t	\N
445	\N	95	9	2023-09-22 18:17:54.588797	2023-09-22 18:17:54.592803	1	t	\N
446	\N	95	10	2023-09-22 18:17:54.619819	2023-09-22 18:17:54.624174	2	t	\N
447	\N	95	1	2023-09-22 18:17:54.646989	2023-09-22 18:17:54.650813	3	t	\N
448	\N	95	2	2023-09-22 18:17:54.672073	2023-09-22 18:17:54.675445	4	t	\N
449	\N	95	6	2023-09-22 18:17:54.696059	2023-09-22 18:17:54.699685	5	t	\N
450	\N	95	7	2023-09-22 18:17:54.720404	2023-09-22 18:17:54.723951	6	t	\N
451	\N	95	8	2023-09-22 18:17:54.745335	2023-09-22 18:17:54.749089	7	t	\N
452	\N	95	3	2023-09-22 18:17:54.771927	2023-09-22 18:17:54.776082	8	t	\N
453	\N	94	9	2023-09-22 18:17:54.797368	2023-09-22 18:17:54.800337	1	t	\N
454	\N	94	10	2023-09-22 18:17:54.824477	2023-09-22 18:17:54.828781	2	t	\N
455	\N	94	1	2023-09-22 18:17:54.853621	2023-09-22 18:17:54.857594	3	t	\N
456	\N	94	2	2023-09-22 18:17:54.882948	2023-09-22 18:17:54.886934	4	t	\N
457	\N	94	6	2023-09-22 18:17:54.910588	2023-09-22 18:17:54.914184	5	t	\N
458	\N	94	7	2023-09-22 18:17:54.935505	2023-09-22 18:17:54.939265	6	t	\N
459	\N	94	8	2023-09-22 18:17:54.961027	2023-09-22 18:17:54.96465	7	t	\N
460	\N	94	3	2023-09-22 18:17:54.986539	2023-09-22 18:17:54.990022	8	t	\N
461	\N	93	9	2023-09-22 18:17:55.013051	2023-09-22 18:17:55.016691	1	t	\N
462	\N	93	10	2023-09-22 18:17:55.039397	2023-09-22 18:17:55.04284	2	t	\N
463	\N	93	1	2023-09-22 18:17:55.062232	2023-09-22 18:17:55.065342	3	t	\N
464	\N	93	2	2023-09-22 18:17:55.082822	2023-09-22 18:17:55.088837	4	t	\N
465	\N	93	6	2023-09-22 18:17:55.112645	2023-09-22 18:17:55.116636	5	t	\N
466	\N	93	7	2023-09-22 18:17:55.13994	2023-09-22 18:17:55.144138	6	t	\N
467	\N	93	8	2023-09-22 18:17:55.168848	2023-09-22 18:17:55.173008	7	t	\N
468	\N	93	3	2023-09-22 18:17:55.195105	2023-09-22 18:17:55.198696	8	t	\N
469	\N	92	9	2023-09-22 18:17:55.221785	2023-09-22 18:17:55.225361	1	t	\N
470	\N	92	10	2023-09-22 18:17:55.246627	2023-09-22 18:17:55.250524	2	t	\N
471	\N	92	1	2023-09-22 18:17:55.269666	2023-09-22 18:17:55.273507	3	t	\N
472	\N	92	2	2023-09-22 18:17:55.293665	2023-09-22 18:17:55.297205	4	t	\N
473	\N	92	6	2023-09-22 18:17:55.316533	2023-09-22 18:17:55.320181	5	t	\N
474	\N	92	7	2023-09-22 18:17:55.339661	2023-09-22 18:17:55.34301	6	t	\N
475	\N	92	8	2023-09-22 18:17:55.361633	2023-09-22 18:17:55.367576	7	t	\N
476	\N	92	3	2023-09-22 18:17:55.393204	2023-09-22 18:17:55.397414	8	t	\N
477	\N	91	9	2023-09-22 18:17:55.423397	2023-09-22 18:17:55.427482	1	t	\N
478	\N	91	10	2023-09-22 18:17:55.455468	2023-09-22 18:17:55.459278	2	t	\N
479	\N	91	1	2023-09-22 18:17:55.480797	2023-09-22 18:17:55.484649	3	t	\N
480	\N	91	2	2023-09-22 18:17:55.507534	2023-09-22 18:17:55.5113	4	t	\N
481	\N	91	6	2023-09-22 18:17:55.534013	2023-09-22 18:17:55.537723	5	t	\N
482	\N	91	7	2023-09-22 18:17:55.559053	2023-09-22 18:17:55.56254	6	t	\N
483	\N	91	8	2023-09-22 18:17:55.58459	2023-09-22 18:17:55.587926	7	t	\N
484	\N	91	3	2023-09-22 18:17:55.609505	2023-09-22 18:17:55.612509	8	t	\N
485	\N	90	9	2023-09-22 18:17:55.636544	2023-09-22 18:17:55.641834	1	t	\N
486	\N	90	10	2023-09-22 18:17:55.669978	2023-09-22 18:17:55.67401	2	t	\N
487	\N	90	1	2023-09-22 18:17:55.699623	2023-09-22 18:17:55.703632	3	t	\N
488	\N	90	2	2023-09-22 18:17:55.727505	2023-09-22 18:17:55.731221	4	t	\N
489	\N	90	6	2023-09-22 18:17:55.752855	2023-09-22 18:17:55.756273	5	t	\N
490	\N	90	7	2023-09-22 18:17:55.777847	2023-09-22 18:17:55.781436	6	t	\N
491	\N	90	8	2023-09-22 18:17:55.80504	2023-09-22 18:17:55.808666	7	t	\N
492	\N	90	3	2023-09-22 18:17:55.830904	2023-09-22 18:17:55.834311	8	t	\N
493	\N	89	9	2023-09-22 18:17:55.857679	2023-09-22 18:17:55.860925	1	t	\N
494	\N	89	10	2023-09-22 18:17:55.882312	2023-09-22 18:17:55.885477	2	t	\N
495	\N	89	1	2023-09-22 18:17:55.909661	2023-09-22 18:17:55.914464	3	t	\N
496	\N	89	2	2023-09-22 18:17:55.940347	2023-09-22 18:17:55.944895	4	t	\N
497	\N	89	6	2023-09-22 18:17:55.969778	2023-09-22 18:17:55.97384	5	t	\N
498	\N	89	7	2023-09-22 18:17:55.996624	2023-09-22 18:17:56.000204	6	t	\N
499	\N	89	8	2023-09-22 18:17:56.023448	2023-09-22 18:17:56.027294	7	t	\N
500	\N	89	3	2023-09-22 18:17:56.049978	2023-09-22 18:17:56.053592	8	t	\N
501	\N	88	9	2023-09-22 18:17:56.077225	2023-09-22 18:17:56.080953	1	t	\N
502	\N	88	10	2023-09-22 18:17:56.104827	2023-09-22 18:17:56.108458	2	t	\N
503	\N	88	1	2023-09-22 18:17:56.129307	2023-09-22 18:17:56.132906	3	t	\N
504	\N	88	2	2023-09-22 18:17:56.15116	2023-09-22 18:17:56.154289	4	t	\N
505	\N	88	6	2023-09-22 18:17:56.17524	2023-09-22 18:17:56.179428	5	t	\N
506	\N	88	7	2023-09-22 18:17:56.205156	2023-09-22 18:17:56.20984	6	t	\N
507	\N	88	8	2023-09-22 18:17:56.235378	2023-09-22 18:17:56.239311	7	t	\N
508	\N	88	3	2023-09-22 18:17:56.264112	2023-09-22 18:17:56.268038	8	t	\N
509	\N	87	9	2023-09-22 18:17:56.292728	2023-09-22 18:17:56.296015	1	t	\N
510	\N	87	10	2023-09-22 18:17:56.320386	2023-09-22 18:17:56.324763	2	t	\N
511	\N	87	1	2023-09-22 18:17:56.345888	2023-09-22 18:17:56.349415	3	t	\N
512	\N	87	2	2023-09-22 18:17:56.371395	2023-09-22 18:17:56.37504	4	t	\N
513	\N	87	6	2023-09-22 18:17:56.395437	2023-09-22 18:17:56.398891	5	t	\N
514	\N	87	7	2023-09-22 18:17:56.419522	2023-09-22 18:17:56.422571	6	t	\N
515	\N	87	8	2023-09-22 18:17:56.441157	2023-09-22 18:17:56.446667	7	t	\N
516	\N	87	3	2023-09-22 18:17:56.473837	2023-09-22 18:17:56.478132	8	t	\N
517	\N	86	9	2023-09-22 18:17:56.506365	2023-09-22 18:17:56.510219	1	t	\N
518	\N	86	10	2023-09-22 18:17:56.536938	2023-09-22 18:17:56.540987	2	t	\N
519	\N	86	1	2023-09-22 18:17:56.561308	2023-09-22 18:17:56.565119	3	t	\N
520	\N	86	2	2023-09-22 18:17:56.585553	2023-09-22 18:17:56.589069	4	t	\N
521	\N	86	6	2023-09-22 18:17:56.60894	2023-09-22 18:17:56.61256	5	t	\N
522	\N	86	7	2023-09-22 18:17:56.63199	2023-09-22 18:17:56.635817	6	t	\N
523	\N	86	8	2023-09-22 18:17:56.656989	2023-09-22 18:17:56.660517	7	t	\N
524	\N	86	3	2023-09-22 18:17:56.681132	2023-09-22 18:17:56.684875	8	t	\N
525	\N	85	9	2023-09-22 18:17:56.705911	2023-09-22 18:17:56.708975	1	t	\N
526	\N	85	10	2023-09-22 18:17:56.730069	2023-09-22 18:17:56.734302	2	t	\N
527	\N	85	1	2023-09-22 18:17:56.754985	2023-09-22 18:17:56.758888	3	t	\N
528	\N	85	2	2023-09-22 18:17:56.780196	2023-09-22 18:17:56.783874	4	t	\N
529	\N	85	6	2023-09-22 18:17:56.805153	2023-09-22 18:17:56.808806	5	t	\N
530	\N	85	7	2023-09-22 18:17:56.827487	2023-09-22 18:17:56.830916	6	t	\N
531	\N	85	8	2023-09-22 18:17:56.85088	2023-09-22 18:17:56.854452	7	t	\N
532	\N	85	3	2023-09-22 18:17:56.873238	2023-09-22 18:17:56.876863	8	t	\N
533	\N	84	9	2023-09-22 18:17:56.897327	2023-09-22 18:17:56.900941	9	t	\N
534	\N	84	10	2023-09-22 18:17:56.922341	2023-09-22 18:17:56.925937	10	t	\N
129	\N	84	1	2023-09-22 18:17:45.609152	2023-09-22 18:17:56.949349	1	t	\N
535	\N	83	9	2023-09-22 18:17:57.078416	2023-09-22 18:17:57.081801	9	t	\N
536	\N	83	10	2023-09-22 18:17:57.106861	2023-09-22 18:17:57.110591	10	t	\N
537	\N	82	9	2023-09-22 18:17:57.271813	2023-09-22 18:17:57.276283	9	t	\N
538	\N	82	10	2023-09-22 18:17:57.301882	2023-09-22 18:17:57.305878	10	t	\N
539	\N	81	9	2023-09-22 18:17:57.468598	2023-09-22 18:17:57.471511	9	t	\N
540	\N	81	10	2023-09-22 18:17:57.499291	2023-09-22 18:17:57.503493	10	t	\N
541	\N	80	9	2023-09-22 18:17:57.66174	2023-09-22 18:17:57.665621	9	t	\N
542	\N	80	10	2023-09-22 18:17:57.68713	2023-09-22 18:17:57.690562	10	t	\N
543	\N	79	9	2023-09-22 18:17:57.849324	2023-09-22 18:17:57.853014	9	t	\N
544	\N	79	10	2023-09-22 18:17:57.880245	2023-09-22 18:17:57.884045	10	t	\N
545	\N	78	9	2023-09-22 18:17:58.063022	2023-09-22 18:17:58.067083	9	t	\N
546	\N	78	10	2023-09-22 18:17:58.08891	2023-09-22 18:17:58.092543	10	t	\N
547	\N	77	9	2023-09-22 18:17:58.263232	2023-09-22 18:17:58.267962	9	t	\N
548	\N	77	10	2023-09-22 18:17:58.296432	2023-09-22 18:17:58.300843	10	t	\N
549	\N	76	9	2023-09-22 18:17:58.474745	2023-09-22 18:17:58.478003	9	t	\N
550	\N	76	10	2023-09-22 18:17:58.496072	2023-09-22 18:17:58.501351	10	t	\N
551	\N	75	9	2023-09-22 18:17:58.666327	2023-09-22 18:17:58.670186	1	t	\N
552	\N	75	10	2023-09-22 18:17:58.692298	2023-09-22 18:17:58.695873	2	t	\N
553	\N	75	1	2023-09-22 18:17:58.71511	2023-09-22 18:17:58.71878	3	t	\N
554	\N	75	2	2023-09-22 18:17:58.738746	2023-09-22 18:17:58.742415	4	t	\N
555	\N	75	6	2023-09-22 18:17:58.760171	2023-09-22 18:17:58.763173	5	t	\N
556	\N	75	7	2023-09-22 18:17:58.787171	2023-09-22 18:17:58.791779	6	t	\N
557	\N	75	8	2023-09-22 18:17:58.816575	2023-09-22 18:17:58.820865	7	t	\N
558	\N	75	3	2023-09-22 18:17:58.847278	2023-09-22 18:17:58.851871	8	t	\N
559	\N	74	9	2023-09-22 18:17:58.877192	2023-09-22 18:17:58.881248	1	t	\N
560	\N	74	10	2023-09-22 18:17:58.905583	2023-09-22 18:17:58.909076	2	t	\N
561	\N	74	1	2023-09-22 18:17:58.93037	2023-09-22 18:17:58.934324	3	t	\N
562	\N	74	2	2023-09-22 18:17:58.956171	2023-09-22 18:17:58.959689	4	t	\N
563	\N	74	6	2023-09-22 18:17:58.981702	2023-09-22 18:17:58.985343	5	t	\N
564	\N	74	7	2023-09-22 18:17:59.005666	2023-09-22 18:17:59.009388	6	t	\N
565	\N	74	8	2023-09-22 18:17:59.031337	2023-09-22 18:17:59.034867	7	t	\N
566	\N	74	3	2023-09-22 18:17:59.055643	2023-09-22 18:17:59.05916	8	t	\N
567	\N	73	9	2023-09-22 18:17:59.088412	2023-09-22 18:17:59.092745	1	t	\N
568	\N	73	10	2023-09-22 18:17:59.121992	2023-09-22 18:17:59.126536	2	t	\N
569	\N	73	1	2023-09-22 18:17:59.152938	2023-09-22 18:17:59.156571	3	t	\N
570	\N	73	2	2023-09-22 18:17:59.178218	2023-09-22 18:17:59.182131	4	t	\N
571	\N	73	6	2023-09-22 18:17:59.204678	2023-09-22 18:17:59.208499	5	t	\N
572	\N	73	7	2023-09-22 18:17:59.230232	2023-09-22 18:17:59.234302	6	t	\N
573	\N	73	8	2023-09-22 18:17:59.257707	2023-09-22 18:17:59.261346	7	t	\N
574	\N	73	3	2023-09-22 18:17:59.285822	2023-09-22 18:17:59.289766	8	t	\N
575	\N	72	9	2023-09-22 18:17:59.313814	2023-09-22 18:17:59.316885	1	t	\N
576	\N	72	10	2023-09-22 18:17:59.338722	2023-09-22 18:17:59.344636	2	t	\N
577	\N	72	1	2023-09-22 18:17:59.371099	2023-09-22 18:17:59.37536	3	t	\N
578	\N	72	2	2023-09-22 18:17:59.402907	2023-09-22 18:17:59.40732	4	t	\N
579	\N	72	6	2023-09-22 18:17:59.432709	2023-09-22 18:17:59.436581	5	t	\N
580	\N	72	7	2023-09-22 18:17:59.459046	2023-09-22 18:17:59.46266	6	t	\N
581	\N	72	8	2023-09-22 18:17:59.486571	2023-09-22 18:17:59.491566	7	t	\N
582	\N	72	3	2023-09-22 18:17:59.517405	2023-09-22 18:17:59.521276	8	t	\N
583	\N	70	9	2023-09-22 18:17:59.547359	2023-09-22 18:17:59.551218	1	t	\N
584	\N	70	10	2023-09-22 18:17:59.573697	2023-09-22 18:17:59.577684	2	t	\N
585	\N	70	1	2023-09-22 18:17:59.59764	2023-09-22 18:17:59.600967	3	t	\N
586	\N	70	2	2023-09-22 18:17:59.618133	2023-09-22 18:17:59.621302	4	t	\N
587	\N	70	6	2023-09-22 18:17:59.644817	2023-09-22 18:17:59.649875	5	t	\N
588	\N	70	7	2023-09-22 18:17:59.673465	2023-09-22 18:17:59.67764	6	t	\N
589	\N	70	8	2023-09-22 18:17:59.702783	2023-09-22 18:17:59.7072	7	t	\N
590	\N	70	3	2023-09-22 18:17:59.729594	2023-09-22 18:17:59.733658	8	t	\N
591	\N	68	9	2023-09-22 18:17:59.757012	2023-09-22 18:17:59.760767	1	t	\N
592	\N	68	10	2023-09-22 18:17:59.783245	2023-09-22 18:17:59.786842	2	t	\N
593	\N	68	1	2023-09-22 18:17:59.808571	2023-09-22 18:17:59.811933	3	t	\N
594	\N	68	2	2023-09-22 18:17:59.831861	2023-09-22 18:17:59.835843	4	t	\N
595	\N	68	6	2023-09-22 18:17:59.85746	2023-09-22 18:17:59.860959	5	t	\N
596	\N	68	7	2023-09-22 18:17:59.879901	2023-09-22 18:17:59.883327	6	t	\N
597	\N	68	8	2023-09-22 18:17:59.903694	2023-09-22 18:17:59.906883	7	t	\N
598	\N	68	3	2023-09-22 18:17:59.935258	2023-09-22 18:17:59.939513	8	t	\N
599	\N	67	9	2023-09-22 18:17:59.967131	2023-09-22 18:17:59.9714	1	t	\N
600	\N	67	10	2023-09-22 18:17:59.997991	2023-09-22 18:18:00.00228	2	t	\N
601	\N	67	1	2023-09-22 18:18:00.022982	2023-09-22 18:18:00.026349	3	t	\N
602	\N	67	2	2023-09-22 18:18:00.047711	2023-09-22 18:18:00.051761	4	t	\N
603	\N	67	6	2023-09-22 18:18:00.074911	2023-09-22 18:18:00.07879	5	t	\N
604	\N	67	7	2023-09-22 18:18:00.100718	2023-09-22 18:18:00.10438	6	t	\N
605	\N	67	8	2023-09-22 18:18:00.125267	2023-09-22 18:18:00.12856	7	t	\N
606	\N	67	3	2023-09-22 18:18:00.149217	2023-09-22 18:18:00.152481	8	t	\N
607	\N	66	9	2023-09-22 18:18:00.171344	2023-09-22 18:18:00.174127	1	t	\N
608	\N	66	10	2023-09-22 18:18:00.200544	2023-09-22 18:18:00.204422	2	t	\N
609	\N	66	1	2023-09-22 18:18:00.227522	2023-09-22 18:18:00.231968	3	t	\N
610	\N	66	2	2023-09-22 18:18:00.25519	2023-09-22 18:18:00.259007	4	t	\N
611	\N	66	6	2023-09-22 18:18:00.279373	2023-09-22 18:18:00.282898	5	t	\N
612	\N	66	7	2023-09-22 18:18:00.304244	2023-09-22 18:18:00.307731	6	t	\N
613	\N	66	8	2023-09-22 18:18:00.329438	2023-09-22 18:18:00.332908	7	t	\N
614	\N	66	3	2023-09-22 18:18:00.354379	2023-09-22 18:18:00.357753	8	t	\N
615	\N	65	9	2023-09-22 18:18:00.379995	2023-09-22 18:18:00.383441	1	t	\N
616	\N	65	10	2023-09-22 18:18:00.405158	2023-09-22 18:18:00.408312	2	t	\N
617	\N	65	1	2023-09-22 18:18:00.426175	2023-09-22 18:18:00.429046	3	t	\N
618	\N	65	2	2023-09-22 18:18:00.453756	2023-09-22 18:18:00.457535	4	t	\N
619	\N	65	6	2023-09-22 18:18:00.482368	2023-09-22 18:18:00.486472	5	t	\N
620	\N	65	7	2023-09-22 18:18:00.510832	2023-09-22 18:18:00.514553	6	t	\N
621	\N	65	8	2023-09-22 18:18:00.536624	2023-09-22 18:18:00.540162	7	t	\N
622	\N	65	3	2023-09-22 18:18:00.562152	2023-09-22 18:18:00.565544	8	t	\N
623	\N	64	9	2023-09-22 18:18:00.588538	2023-09-22 18:18:00.591927	1	t	\N
624	\N	64	10	2023-09-22 18:18:00.612513	2023-09-22 18:18:00.615742	2	t	\N
625	\N	64	1	2023-09-22 18:18:00.635121	2023-09-22 18:18:00.638624	3	t	\N
626	\N	64	2	2023-09-22 18:18:00.656965	2023-09-22 18:18:00.660076	4	t	\N
627	\N	64	6	2023-09-22 18:18:00.67685	2023-09-22 18:18:00.679747	5	t	\N
628	\N	64	7	2023-09-22 18:18:00.699679	2023-09-22 18:18:00.703582	6	t	\N
629	\N	64	8	2023-09-22 18:18:00.725146	2023-09-22 18:18:00.729276	7	t	\N
630	\N	64	3	2023-09-22 18:18:00.752316	2023-09-22 18:18:00.756116	8	t	\N
631	\N	62	9	2023-09-22 18:18:00.77906	2023-09-22 18:18:00.782437	1	t	\N
632	\N	62	10	2023-09-22 18:18:00.810464	2023-09-22 18:18:00.814289	2	t	\N
633	\N	62	1	2023-09-22 18:18:00.840205	2023-09-22 18:18:00.844439	3	t	\N
634	\N	62	2	2023-09-22 18:18:00.869541	2023-09-22 18:18:00.873248	4	t	\N
635	\N	62	6	2023-09-22 18:18:00.897587	2023-09-22 18:18:00.901117	5	t	\N
636	\N	62	7	2023-09-22 18:18:00.925709	2023-09-22 18:18:00.929299	6	t	\N
637	\N	62	8	2023-09-22 18:18:00.952685	2023-09-22 18:18:00.955948	7	t	\N
638	\N	62	3	2023-09-22 18:18:00.986818	2023-09-22 18:18:00.991099	8	t	\N
639	\N	61	9	2023-09-22 18:18:01.021744	2023-09-22 18:18:01.025946	1	t	\N
640	\N	61	10	2023-09-22 18:18:01.055057	2023-09-22 18:18:01.059456	2	t	\N
641	\N	61	1	2023-09-22 18:18:01.083045	2023-09-22 18:18:01.086735	3	t	\N
642	\N	61	2	2023-09-22 18:18:01.110304	2023-09-22 18:18:01.114544	4	t	\N
643	\N	61	6	2023-09-22 18:18:01.13752	2023-09-22 18:18:01.14144	5	t	\N
644	\N	61	7	2023-09-22 18:18:01.164026	2023-09-22 18:18:01.168023	6	t	\N
645	\N	61	8	2023-09-22 18:18:01.192613	2023-09-22 18:18:01.196286	7	t	\N
646	\N	61	3	2023-09-22 18:18:01.218806	2023-09-22 18:18:01.222094	8	t	\N
647	\N	59	9	2023-09-22 18:18:01.246447	2023-09-22 18:18:01.250858	1	t	\N
648	\N	59	10	2023-09-22 18:18:01.276399	2023-09-22 18:18:01.280742	2	t	\N
649	\N	59	1	2023-09-22 18:18:01.305285	2023-09-22 18:18:01.30946	3	t	\N
650	\N	59	2	2023-09-22 18:18:01.336255	2023-09-22 18:18:01.340311	4	t	\N
651	\N	59	6	2023-09-22 18:18:01.36113	2023-09-22 18:18:01.364844	5	t	\N
652	\N	59	7	2023-09-22 18:18:01.38644	2023-09-22 18:18:01.390377	6	t	\N
653	\N	59	8	2023-09-22 18:18:01.412284	2023-09-22 18:18:01.416389	7	t	\N
654	\N	59	3	2023-09-22 18:18:01.43902	2023-09-22 18:18:01.443072	8	t	\N
655	\N	57	9	2023-09-22 18:18:01.466199	2023-09-22 18:18:01.47003	1	t	\N
656	\N	57	10	2023-09-22 18:18:01.494133	2023-09-22 18:18:01.497589	2	t	\N
657	\N	57	1	2023-09-22 18:18:01.516642	2023-09-22 18:18:01.520058	3	t	\N
658	\N	57	2	2023-09-22 18:18:01.543982	2023-09-22 18:18:01.548319	4	t	\N
659	\N	57	6	2023-09-22 18:18:01.573779	2023-09-22 18:18:01.578355	5	t	\N
660	\N	57	7	2023-09-22 18:18:01.601951	2023-09-22 18:18:01.606086	6	t	\N
661	\N	57	8	2023-09-22 18:18:01.63039	2023-09-22 18:18:01.633956	7	t	\N
662	\N	57	3	2023-09-22 18:18:01.655921	2023-09-22 18:18:01.660196	8	t	\N
663	\N	56	9	2023-09-22 18:18:01.685007	2023-09-22 18:18:01.689094	1	t	\N
664	\N	56	10	2023-09-22 18:18:01.712826	2023-09-22 18:18:01.716428	2	t	\N
665	\N	56	1	2023-09-22 18:18:01.738671	2023-09-22 18:18:01.742486	3	t	\N
666	\N	56	2	2023-09-22 18:18:01.764202	2023-09-22 18:18:01.767931	4	t	\N
667	\N	56	6	2023-09-22 18:18:01.787333	2023-09-22 18:18:01.790642	5	t	\N
668	\N	56	7	2023-09-22 18:18:01.808939	2023-09-22 18:18:01.815171	6	t	\N
669	\N	56	8	2023-09-22 18:18:01.842214	2023-09-22 18:18:01.846199	7	t	\N
670	\N	56	3	2023-09-22 18:18:01.873933	2023-09-22 18:18:01.87842	8	t	\N
671	\N	55	9	2023-09-22 18:18:01.905451	2023-09-22 18:18:01.908933	1	t	\N
672	\N	55	10	2023-09-22 18:18:01.933235	2023-09-22 18:18:01.937255	2	t	\N
673	\N	55	1	2023-09-22 18:18:01.960091	2023-09-22 18:18:01.963781	3	t	\N
674	\N	55	2	2023-09-22 18:18:01.987005	2023-09-22 18:18:01.990656	4	t	\N
675	\N	55	6	2023-09-22 18:18:02.01255	2023-09-22 18:18:02.016393	5	t	\N
676	\N	55	7	2023-09-22 18:18:02.039542	2023-09-22 18:18:02.043335	6	t	\N
677	\N	55	8	2023-09-22 18:18:02.06638	2023-09-22 18:18:02.069812	7	t	\N
678	\N	55	3	2023-09-22 18:18:02.091016	2023-09-22 18:18:02.097542	8	t	\N
679	\N	54	9	2023-09-22 18:18:02.126958	2023-09-22 18:18:02.131349	1	t	\N
680	\N	54	10	2023-09-22 18:18:02.159814	2023-09-22 18:18:02.163706	2	t	\N
681	\N	54	1	2023-09-22 18:18:02.189523	2023-09-22 18:18:02.193203	3	t	\N
682	\N	54	2	2023-09-22 18:18:02.216542	2023-09-22 18:18:02.220088	4	t	\N
683	\N	54	6	2023-09-22 18:18:02.243127	2023-09-22 18:18:02.246966	5	t	\N
684	\N	54	7	2023-09-22 18:18:02.269404	2023-09-22 18:18:02.273051	6	t	\N
685	\N	54	8	2023-09-22 18:18:02.298142	2023-09-22 18:18:02.30223	7	t	\N
686	\N	54	3	2023-09-22 18:18:02.325282	2023-09-22 18:18:02.328906	8	t	\N
687	\N	52	9	2023-09-22 18:18:02.351736	2023-09-22 18:18:02.354703	1	t	\N
688	\N	52	10	2023-09-22 18:18:02.376741	2023-09-22 18:18:02.381143	2	t	\N
689	\N	52	1	2023-09-22 18:18:02.405296	2023-09-22 18:18:02.409677	3	t	\N
690	\N	52	2	2023-09-22 18:18:02.433782	2023-09-22 18:18:02.438186	4	t	\N
691	\N	52	6	2023-09-22 18:18:02.461311	2023-09-22 18:18:02.466645	5	t	\N
692	\N	52	7	2023-09-22 18:18:02.498317	2023-09-22 18:18:02.502093	6	t	\N
693	\N	52	8	2023-09-22 18:18:02.522899	2023-09-22 18:18:02.527034	7	t	\N
694	\N	52	3	2023-09-22 18:18:02.548772	2023-09-22 18:18:02.552975	8	t	\N
695	\N	51	9	2023-09-22 18:18:02.576268	2023-09-22 18:18:02.579771	1	t	\N
696	\N	51	10	2023-09-22 18:18:02.605301	2023-09-22 18:18:02.609066	2	t	\N
697	\N	51	1	2023-09-22 18:18:02.629819	2023-09-22 18:18:02.63313	3	t	\N
698	\N	51	2	2023-09-22 18:18:02.652195	2023-09-22 18:18:02.65628	4	t	\N
699	\N	51	6	2023-09-22 18:18:02.680908	2023-09-22 18:18:02.684903	5	t	\N
700	\N	51	7	2023-09-22 18:18:02.709112	2023-09-22 18:18:02.712802	6	t	\N
701	\N	51	8	2023-09-22 18:18:02.738988	2023-09-22 18:18:02.743094	7	t	\N
702	\N	51	3	2023-09-22 18:18:02.767127	2023-09-22 18:18:02.770732	8	t	\N
703	\N	50	9	2023-09-22 18:18:02.792784	2023-09-22 18:18:02.796452	1	t	\N
704	\N	50	10	2023-09-22 18:18:02.821395	2023-09-22 18:18:02.825259	2	t	\N
705	\N	50	1	2023-09-22 18:18:02.847752	2023-09-22 18:18:02.851442	3	t	\N
706	\N	50	2	2023-09-22 18:18:02.874446	2023-09-22 18:18:02.878138	4	t	\N
707	\N	50	6	2023-09-22 18:18:02.900218	2023-09-22 18:18:02.903264	5	t	\N
708	\N	50	7	2023-09-22 18:18:02.922414	2023-09-22 18:18:02.925617	6	t	\N
709	\N	50	8	2023-09-22 18:18:02.9512	2023-09-22 18:18:02.955494	7	t	\N
710	\N	50	3	2023-09-22 18:18:02.982742	2023-09-22 18:18:02.986966	8	t	\N
711	\N	49	9	2023-09-22 18:18:03.015886	2023-09-22 18:18:03.020184	1	t	\N
712	\N	49	10	2023-09-22 18:18:03.044146	2023-09-22 18:18:03.04782	2	t	\N
713	\N	49	1	2023-09-22 18:18:03.070218	2023-09-22 18:18:03.073747	3	t	\N
714	\N	49	2	2023-09-22 18:18:03.095983	2023-09-22 18:18:03.10028	4	t	\N
715	\N	49	6	2023-09-22 18:18:03.122419	2023-09-22 18:18:03.126106	5	t	\N
716	\N	49	7	2023-09-22 18:18:03.146861	2023-09-22 18:18:03.150689	6	t	\N
717	\N	49	8	2023-09-22 18:18:03.172378	2023-09-22 18:18:03.175765	7	t	\N
718	\N	49	3	2023-09-22 18:18:03.194861	2023-09-22 18:18:03.198469	8	t	\N
719	\N	48	9	2023-09-22 18:18:03.222481	2023-09-22 18:18:03.226514	1	t	\N
720	\N	48	10	2023-09-22 18:18:03.254468	2023-09-22 18:18:03.258346	2	t	\N
721	\N	48	1	2023-09-22 18:18:03.284183	2023-09-22 18:18:03.289689	3	t	\N
722	\N	48	2	2023-09-22 18:18:03.34253	2023-09-22 18:18:03.346337	4	t	\N
723	\N	48	6	2023-09-22 18:18:03.370429	2023-09-22 18:18:03.374252	5	t	\N
724	\N	48	7	2023-09-22 18:18:03.399742	2023-09-22 18:18:03.40329	6	t	\N
725	\N	48	8	2023-09-22 18:18:03.42719	2023-09-22 18:18:03.430767	7	t	\N
726	\N	48	3	2023-09-22 18:18:03.453316	2023-09-22 18:18:03.456795	8	t	\N
727	\N	47	9	2023-09-22 18:18:03.480639	2023-09-22 18:18:03.483775	1	t	\N
728	\N	47	10	2023-09-22 18:18:03.505904	2023-09-22 18:18:03.512072	2	t	\N
729	\N	47	1	2023-09-22 18:18:03.538049	2023-09-22 18:18:03.543285	3	t	\N
730	\N	47	2	2023-09-22 18:18:03.568607	2023-09-22 18:18:03.572992	4	t	\N
731	\N	47	6	2023-09-22 18:18:03.597963	2023-09-22 18:18:03.601699	5	t	\N
732	\N	47	7	2023-09-22 18:18:03.624852	2023-09-22 18:18:03.628753	6	t	\N
733	\N	47	8	2023-09-22 18:18:03.653092	2023-09-22 18:18:03.656758	7	t	\N
734	\N	47	3	2023-09-22 18:18:03.680399	2023-09-22 18:18:03.683817	8	t	\N
735	\N	46	9	2023-09-22 18:18:03.707992	2023-09-22 18:18:03.711563	1	t	\N
736	\N	46	10	2023-09-22 18:18:03.734535	2023-09-22 18:18:03.737825	2	t	\N
737	\N	46	1	2023-09-22 18:18:03.756186	2023-09-22 18:18:03.759441	3	t	\N
738	\N	46	2	2023-09-22 18:18:03.783066	2023-09-22 18:18:03.787694	4	t	\N
739	\N	46	6	2023-09-22 18:18:03.813647	2023-09-22 18:18:03.817903	5	t	\N
740	\N	46	7	2023-09-22 18:18:03.843081	2023-09-22 18:18:03.847465	6	t	\N
741	\N	46	8	2023-09-22 18:18:03.871565	2023-09-22 18:18:03.875445	7	t	\N
742	\N	46	3	2023-09-22 18:18:03.898309	2023-09-22 18:18:03.902064	8	t	\N
743	\N	44	9	2023-09-22 18:18:03.926097	2023-09-22 18:18:03.929644	1	t	\N
744	\N	44	10	2023-09-22 18:18:03.953362	2023-09-22 18:18:03.956799	2	t	\N
745	\N	44	1	2023-09-22 18:18:03.978912	2023-09-22 18:18:03.982641	3	t	\N
746	\N	44	2	2023-09-22 18:18:04.003255	2023-09-22 18:18:04.006949	4	t	\N
747	\N	44	6	2023-09-22 18:18:04.02698	2023-09-22 18:18:04.030292	5	t	\N
748	\N	44	7	2023-09-22 18:18:04.055438	2023-09-22 18:18:04.059975	6	t	\N
749	\N	44	8	2023-09-22 18:18:04.08649	2023-09-22 18:18:04.090853	7	t	\N
750	\N	44	3	2023-09-22 18:18:04.118029	2023-09-22 18:18:04.122506	8	t	\N
751	\N	42	9	2023-09-22 18:18:04.149616	2023-09-22 18:18:04.153247	1	t	\N
752	\N	42	10	2023-09-22 18:18:04.176108	2023-09-22 18:18:04.180313	2	t	\N
753	\N	42	1	2023-09-22 18:18:04.200583	2023-09-22 18:18:04.203959	3	t	\N
754	\N	42	2	2023-09-22 18:18:04.224689	2023-09-22 18:18:04.228288	4	t	\N
755	\N	42	6	2023-09-22 18:18:04.248317	2023-09-22 18:18:04.251877	5	t	\N
756	\N	42	7	2023-09-22 18:18:04.271228	2023-09-22 18:18:04.274232	6	t	\N
757	\N	42	8	2023-09-22 18:18:04.291753	2023-09-22 18:18:04.295396	7	t	\N
758	\N	42	3	2023-09-22 18:18:04.319095	2023-09-22 18:18:04.3235	8	t	\N
759	\N	39	9	2023-09-22 18:18:04.349614	2023-09-22 18:18:04.353663	1	t	\N
760	\N	39	10	2023-09-22 18:18:04.380665	2023-09-22 18:18:04.384837	2	t	\N
761	\N	39	1	2023-09-22 18:18:04.406893	2023-09-22 18:18:04.410378	3	t	\N
762	\N	39	2	2023-09-22 18:18:04.432105	2023-09-22 18:18:04.436025	4	t	\N
763	\N	39	6	2023-09-22 18:18:04.457968	2023-09-22 18:18:04.461929	5	t	\N
764	\N	39	7	2023-09-22 18:18:04.484306	2023-09-22 18:18:04.487696	6	t	\N
765	\N	39	8	2023-09-22 18:18:04.511385	2023-09-22 18:18:04.515336	7	t	\N
766	\N	39	3	2023-09-22 18:18:04.539276	2023-09-22 18:18:04.542517	8	t	\N
767	\N	35	9	2023-09-22 18:18:04.563036	2023-09-22 18:18:04.566107	1	t	\N
768	\N	35	10	2023-09-22 18:18:04.596281	2023-09-22 18:18:04.600451	2	t	\N
769	\N	35	1	2023-09-22 18:18:04.628425	2023-09-22 18:18:04.632782	3	t	\N
770	\N	35	2	2023-09-22 18:18:04.660902	2023-09-22 18:18:04.665337	4	t	\N
771	\N	35	6	2023-09-22 18:18:04.691256	2023-09-22 18:18:04.695286	5	t	\N
772	\N	35	7	2023-09-22 18:18:04.720735	2023-09-22 18:18:04.725033	6	t	\N
773	\N	35	8	2023-09-22 18:18:04.750689	2023-09-22 18:18:04.754607	7	t	\N
774	\N	35	3	2023-09-22 18:18:04.781406	2023-09-22 18:18:04.784992	8	t	\N
775	\N	34	9	2023-09-22 18:18:04.81025	2023-09-22 18:18:04.813741	1	t	\N
776	\N	34	10	2023-09-22 18:18:04.836032	2023-09-22 18:18:04.839457	2	t	\N
777	\N	34	1	2023-09-22 18:18:04.868917	2023-09-22 18:18:04.87325	3	t	\N
778	\N	34	2	2023-09-22 18:18:04.900899	2023-09-22 18:18:04.905536	4	t	\N
779	\N	34	6	2023-09-22 18:18:04.934192	2023-09-22 18:18:04.938216	5	t	\N
780	\N	34	7	2023-09-22 18:18:04.961347	2023-09-22 18:18:04.965132	6	t	\N
781	\N	34	8	2023-09-22 18:18:04.990169	2023-09-22 18:18:04.993881	7	t	\N
782	\N	34	3	2023-09-22 18:18:05.019546	2023-09-22 18:18:05.023457	8	t	\N
783	\N	33	9	2023-09-22 18:18:05.049872	2023-09-22 18:18:05.053725	1	t	\N
784	\N	33	10	2023-09-22 18:18:05.077407	2023-09-22 18:18:05.08089	2	t	\N
785	\N	33	1	2023-09-22 18:18:05.100744	2023-09-22 18:18:05.104728	3	t	\N
786	\N	33	2	2023-09-22 18:18:05.128131	2023-09-22 18:18:05.132427	4	t	\N
787	\N	33	6	2023-09-22 18:18:05.156353	2023-09-22 18:18:05.160636	5	t	\N
788	\N	33	7	2023-09-22 18:18:05.18512	2023-09-22 18:18:05.189331	6	t	\N
789	\N	33	8	2023-09-22 18:18:05.214122	2023-09-22 18:18:05.217894	7	t	\N
790	\N	33	3	2023-09-22 18:18:05.240001	2023-09-22 18:18:05.24408	8	t	\N
791	\N	31	9	2023-09-22 18:18:05.269481	2023-09-22 18:18:05.273424	1	t	\N
792	\N	31	10	2023-09-22 18:18:05.297373	2023-09-22 18:18:05.30121	2	t	\N
793	\N	31	1	2023-09-22 18:18:05.32347	2023-09-22 18:18:05.327361	3	t	\N
794	\N	31	2	2023-09-22 18:18:05.34949	2023-09-22 18:18:05.352797	4	t	\N
795	\N	31	6	2023-09-22 18:18:05.372274	2023-09-22 18:18:05.37562	5	t	\N
796	\N	31	7	2023-09-22 18:18:05.395427	2023-09-22 18:18:05.401601	6	t	\N
797	\N	31	8	2023-09-22 18:18:05.427271	2023-09-22 18:18:05.432218	7	t	\N
798	\N	31	3	2023-09-22 18:18:05.458058	2023-09-22 18:18:05.462377	8	t	\N
799	\N	30	9	2023-09-22 18:18:05.490187	2023-09-22 18:18:05.493862	1	t	\N
800	\N	30	10	2023-09-22 18:18:05.522953	2023-09-22 18:18:05.526949	2	t	\N
801	\N	30	1	2023-09-22 18:18:05.554254	2023-09-22 18:18:05.557879	3	t	\N
802	\N	30	2	2023-09-22 18:18:05.582674	2023-09-22 18:18:05.586403	4	t	\N
803	\N	30	6	2023-09-22 18:18:05.612143	2023-09-22 18:18:05.615709	5	t	\N
804	\N	30	7	2023-09-22 18:18:05.639103	2023-09-22 18:18:05.642416	6	t	\N
805	\N	30	8	2023-09-22 18:18:05.664095	2023-09-22 18:18:05.671036	7	t	\N
806	\N	30	3	2023-09-22 18:18:05.70322	2023-09-22 18:18:05.707399	8	t	\N
807	\N	29	9	2023-09-22 18:18:05.741656	2023-09-22 18:18:05.745766	1	t	\N
808	\N	29	10	2023-09-22 18:18:05.773772	2023-09-22 18:18:05.777874	2	t	\N
809	\N	29	1	2023-09-22 18:18:05.802238	2023-09-22 18:18:05.806506	3	t	\N
810	\N	29	2	2023-09-22 18:18:05.828974	2023-09-22 18:18:05.833071	4	t	\N
811	\N	29	6	2023-09-22 18:18:05.85687	2023-09-22 18:18:05.860782	5	t	\N
812	\N	29	7	2023-09-22 18:18:05.883983	2023-09-22 18:18:05.888017	6	t	\N
813	\N	29	8	2023-09-22 18:18:05.911508	2023-09-22 18:18:05.914655	7	t	\N
814	\N	29	3	2023-09-22 18:18:05.935706	2023-09-22 18:18:05.942331	8	t	\N
815	\N	28	9	2023-09-22 18:18:05.972932	2023-09-22 18:18:05.977361	1	t	\N
816	\N	28	10	2023-09-22 18:18:06.006698	2023-09-22 18:18:06.010982	2	t	\N
817	\N	28	1	2023-09-22 18:18:06.035881	2023-09-22 18:18:06.040612	3	t	\N
818	\N	28	2	2023-09-22 18:18:06.064469	2023-09-22 18:18:06.068937	4	t	\N
819	\N	28	6	2023-09-22 18:18:06.093712	2023-09-22 18:18:06.097683	5	t	\N
820	\N	28	7	2023-09-22 18:18:06.120637	2023-09-22 18:18:06.124697	6	t	\N
821	\N	28	8	2023-09-22 18:18:06.149612	2023-09-22 18:18:06.153943	7	t	\N
822	\N	28	3	2023-09-22 18:18:06.177754	2023-09-22 18:18:06.180897	8	t	\N
823	\N	27	9	2023-09-22 18:18:06.203936	2023-09-22 18:18:06.207212	1	t	\N
824	\N	27	10	2023-09-22 18:18:06.235132	2023-09-22 18:18:06.239239	2	t	\N
825	\N	27	1	2023-09-22 18:18:06.265435	2023-09-22 18:18:06.26979	3	t	\N
826	\N	27	2	2023-09-22 18:18:06.295516	2023-09-22 18:18:06.299989	4	t	\N
827	\N	27	6	2023-09-22 18:18:06.324926	2023-09-22 18:18:06.328898	5	t	\N
828	\N	27	7	2023-09-22 18:18:06.351229	2023-09-22 18:18:06.355568	6	t	\N
829	\N	27	8	2023-09-22 18:18:06.379232	2023-09-22 18:18:06.38283	7	t	\N
830	\N	27	3	2023-09-22 18:18:06.40631	2023-09-22 18:18:06.410201	8	t	\N
831	\N	26	9	2023-09-22 18:18:06.43562	2023-09-22 18:18:06.439438	1	t	\N
832	\N	26	10	2023-09-22 18:18:06.462727	2023-09-22 18:18:06.470492	2	t	\N
833	\N	26	1	2023-09-22 18:18:06.492557	2023-09-22 18:18:06.495757	3	t	\N
834	\N	26	2	2023-09-22 18:18:06.521899	2023-09-22 18:18:06.52645	4	t	\N
835	\N	26	6	2023-09-22 18:18:06.551326	2023-09-22 18:18:06.555292	5	t	\N
836	\N	26	7	2023-09-22 18:18:06.584285	2023-09-22 18:18:06.591335	6	t	\N
837	\N	26	8	2023-09-22 18:18:06.616739	2023-09-22 18:18:06.620476	7	t	\N
838	\N	26	3	2023-09-22 18:18:06.642813	2023-09-22 18:18:06.646685	8	t	\N
839	\N	23	9	2023-09-22 18:18:06.67057	2023-09-22 18:18:06.674262	1	t	\N
840	\N	23	10	2023-09-22 18:18:06.697675	2023-09-22 18:18:06.702118	2	t	\N
841	\N	23	1	2023-09-22 18:18:06.725352	2023-09-22 18:18:06.72929	3	t	\N
842	\N	23	2	2023-09-22 18:18:06.755286	2023-09-22 18:18:06.758572	4	t	\N
843	\N	23	6	2023-09-22 18:18:06.780592	2023-09-22 18:18:06.784466	5	t	\N
844	\N	23	7	2023-09-22 18:18:06.812585	2023-09-22 18:18:06.816576	6	t	\N
845	\N	23	8	2023-09-22 18:18:06.844035	2023-09-22 18:18:06.848269	7	t	\N
846	\N	23	3	2023-09-22 18:18:06.876424	2023-09-22 18:18:06.879971	8	t	\N
847	\N	22	9	2023-09-22 18:18:06.905103	2023-09-22 18:18:06.90896	1	t	\N
848	\N	22	10	2023-09-22 18:18:06.933373	2023-09-22 18:18:06.937076	2	t	\N
849	\N	22	1	2023-09-22 18:18:06.958641	2023-09-22 18:18:06.962407	3	t	\N
850	\N	22	2	2023-09-22 18:18:06.984002	2023-09-22 18:18:06.987666	4	t	\N
851	\N	22	6	2023-09-22 18:18:07.008437	2023-09-22 18:18:07.012351	5	t	\N
852	\N	22	7	2023-09-22 18:18:07.030819	2023-09-22 18:18:07.033892	6	t	\N
853	\N	22	8	2023-09-22 18:18:07.055554	2023-09-22 18:18:07.058977	7	t	\N
854	\N	22	3	2023-09-22 18:18:07.086476	2023-09-22 18:18:07.090516	8	t	\N
855	\N	21	9	2023-09-22 18:18:07.116762	2023-09-22 18:18:07.120689	1	t	\N
856	\N	21	10	2023-09-22 18:18:07.147637	2023-09-22 18:18:07.151563	2	t	\N
857	\N	21	1	2023-09-22 18:18:07.173564	2023-09-22 18:18:07.177309	3	t	\N
858	\N	21	2	2023-09-22 18:18:07.198949	2023-09-22 18:18:07.202784	4	t	\N
859	\N	21	6	2023-09-22 18:18:07.224159	2023-09-22 18:18:07.227561	5	t	\N
860	\N	21	7	2023-09-22 18:18:07.247837	2023-09-22 18:18:07.25142	6	t	\N
861	\N	21	8	2023-09-22 18:18:07.272998	2023-09-22 18:18:07.276558	7	t	\N
862	\N	21	3	2023-09-22 18:18:07.296617	2023-09-22 18:18:07.299699	8	t	\N
863	\N	20	9	2023-09-22 18:18:07.32122	2023-09-22 18:18:07.324758	1	t	\N
864	\N	20	10	2023-09-22 18:18:07.353669	2023-09-22 18:18:07.358043	2	t	\N
865	\N	20	1	2023-09-22 18:18:07.383226	2023-09-22 18:18:07.387523	3	t	\N
866	\N	20	2	2023-09-22 18:18:07.410201	2023-09-22 18:18:07.414997	4	t	\N
867	\N	20	6	2023-09-22 18:18:07.436527	2023-09-22 18:18:07.440224	5	t	\N
868	\N	20	7	2023-09-22 18:18:07.461458	2023-09-22 18:18:07.466041	6	t	\N
869	\N	20	8	2023-09-22 18:18:07.488974	2023-09-22 18:18:07.492576	7	t	\N
870	\N	20	3	2023-09-22 18:18:07.513707	2023-09-22 18:18:07.517497	8	t	\N
871	\N	19	9	2023-09-22 18:18:07.540579	2023-09-22 18:18:07.544384	9	t	\N
872	\N	19	10	2023-09-22 18:18:07.567421	2023-09-22 18:18:07.570811	10	t	\N
873	\N	18	9	2023-09-22 18:18:07.761168	2023-09-22 18:18:07.764488	9	t	\N
874	\N	18	10	2023-09-22 18:18:07.789721	2023-09-22 18:18:07.7937	10	t	\N
875	\N	15	9	2023-09-22 18:18:07.97525	2023-09-22 18:18:07.97929	9	t	\N
876	\N	15	10	2023-09-22 18:18:08.005389	2023-09-22 18:18:08.008815	10	t	\N
877	\N	14	9	2023-09-22 18:18:08.189238	2023-09-22 18:18:08.193449	9	t	\N
878	\N	14	10	2023-09-22 18:18:08.218082	2023-09-22 18:18:08.221809	10	t	\N
879	\N	13	9	2023-09-22 18:18:08.400132	2023-09-22 18:18:08.404971	9	t	\N
880	\N	13	10	2023-09-22 18:18:08.433809	2023-09-22 18:18:08.438368	10	t	\N
881	\N	12	9	2023-09-22 18:18:08.632644	2023-09-22 18:18:08.635869	9	t	\N
882	\N	12	10	2023-09-22 18:18:08.661906	2023-09-22 18:18:08.666584	10	t	\N
883	\N	10	9	2023-09-22 18:18:08.858413	2023-09-22 18:18:08.862196	1	t	\N
884	\N	10	10	2023-09-22 18:18:08.884234	2023-09-22 18:18:08.887775	2	t	\N
885	\N	10	1	2023-09-22 18:18:08.907261	2023-09-22 18:18:08.910572	3	t	\N
886	\N	10	2	2023-09-22 18:18:08.937072	2023-09-22 18:18:08.941251	4	t	\N
887	\N	10	6	2023-09-22 18:18:08.967222	2023-09-22 18:18:08.971097	5	t	\N
888	\N	10	7	2023-09-22 18:18:08.995656	2023-09-22 18:18:08.999687	6	t	\N
889	\N	10	8	2023-09-22 18:18:09.022395	2023-09-22 18:18:09.025904	7	t	\N
890	\N	10	3	2023-09-22 18:18:09.048622	2023-09-22 18:18:09.052609	8	t	\N
891	\N	9	9	2023-09-22 18:18:09.076022	2023-09-22 18:18:09.080227	1	t	\N
892	\N	9	10	2023-09-22 18:18:09.106136	2023-09-22 18:18:09.110324	2	t	\N
893	\N	9	1	2023-09-22 18:18:09.132335	2023-09-22 18:18:09.135887	3	t	\N
894	\N	9	2	2023-09-22 18:18:09.155038	2023-09-22 18:18:09.158252	4	t	\N
895	\N	9	6	2023-09-22 18:18:09.176427	2023-09-22 18:18:09.17966	5	t	\N
896	\N	9	7	2023-09-22 18:18:09.205761	2023-09-22 18:18:09.209987	6	t	\N
897	\N	9	8	2023-09-22 18:18:09.234859	2023-09-22 18:18:09.238738	7	t	\N
898	\N	9	3	2023-09-22 18:18:09.26443	2023-09-22 18:18:09.268599	8	t	\N
899	\N	8	9	2023-09-22 18:18:09.291889	2023-09-22 18:18:09.295919	1	t	\N
900	\N	8	10	2023-09-22 18:18:09.319254	2023-09-22 18:18:09.323302	2	t	\N
901	\N	8	1	2023-09-22 18:18:09.343901	2023-09-22 18:18:09.348374	3	t	\N
902	\N	8	2	2023-09-22 18:18:09.370344	2023-09-22 18:18:09.374057	4	t	\N
903	\N	8	6	2023-09-22 18:18:09.395547	2023-09-22 18:18:09.399289	5	t	\N
904	\N	8	7	2023-09-22 18:18:09.418441	2023-09-22 18:18:09.421674	6	t	\N
905	\N	8	8	2023-09-22 18:18:09.440326	2023-09-22 18:18:09.443395	7	t	\N
906	\N	8	3	2023-09-22 18:18:09.468922	2023-09-22 18:18:09.473056	8	t	\N
907	\N	7	9	2023-09-22 18:18:09.499774	2023-09-22 18:18:09.504084	1	t	\N
908	\N	7	10	2023-09-22 18:18:09.530367	2023-09-22 18:18:09.534802	2	t	\N
909	\N	7	1	2023-09-22 18:18:09.558311	2023-09-22 18:18:09.56235	3	t	\N
910	\N	7	2	2023-09-22 18:18:09.583962	2023-09-22 18:18:09.587932	4	t	\N
911	\N	7	6	2023-09-22 18:18:09.611201	2023-09-22 18:18:09.615378	5	t	\N
912	\N	7	7	2023-09-22 18:18:09.637053	2023-09-22 18:18:09.641076	6	t	\N
913	\N	7	8	2023-09-22 18:18:09.664561	2023-09-22 18:18:09.668292	7	t	\N
914	\N	7	3	2023-09-22 18:18:09.692129	2023-09-22 18:18:09.702539	8	t	\N
915	\N	6	9	2023-09-22 18:18:09.815987	2023-09-22 18:18:09.820757	1	t	\N
916	\N	6	10	2023-09-22 18:18:09.851246	2023-09-22 18:18:09.855769	2	t	\N
917	\N	6	1	2023-09-22 18:18:09.882142	2023-09-22 18:18:09.886787	3	t	\N
918	\N	6	2	2023-09-22 18:18:09.910538	2023-09-22 18:18:09.914193	4	t	\N
919	\N	6	6	2023-09-22 18:18:09.936461	2023-09-22 18:18:09.94036	5	t	\N
920	\N	6	7	2023-09-22 18:18:09.962304	2023-09-22 18:18:09.966005	6	t	\N
921	\N	6	8	2023-09-22 18:18:09.989675	2023-09-22 18:18:09.993671	7	t	\N
922	\N	6	3	2023-09-22 18:18:10.016964	2023-09-22 18:18:10.020252	8	t	\N
923	\N	5	9	2023-09-22 18:18:10.042982	2023-09-22 18:18:10.046809	1	t	\N
924	\N	5	10	2023-09-22 18:18:10.071751	2023-09-22 18:18:10.074951	2	t	\N
925	\N	5	1	2023-09-22 18:18:10.093586	2023-09-22 18:18:10.099816	3	t	\N
926	\N	5	2	2023-09-22 18:18:10.125305	2023-09-22 18:18:10.129409	4	t	\N
927	\N	5	6	2023-09-22 18:18:10.156594	2023-09-22 18:18:10.1611	5	t	\N
928	\N	5	7	2023-09-22 18:18:10.185407	2023-09-22 18:18:10.189561	6	t	\N
929	\N	5	8	2023-09-22 18:18:10.211314	2023-09-22 18:18:10.215008	7	t	\N
930	\N	5	3	2023-09-22 18:18:10.23685	2023-09-22 18:18:10.240646	8	t	\N
931	\N	4	9	2023-09-22 18:18:10.264976	2023-09-22 18:18:10.268786	1	t	\N
932	\N	4	10	2023-09-22 18:18:10.294039	2023-09-22 18:18:10.297663	2	t	\N
933	\N	4	1	2023-09-22 18:18:10.320536	2023-09-22 18:18:10.324311	3	t	\N
934	\N	4	2	2023-09-22 18:18:10.348105	2023-09-22 18:18:10.352855	4	t	\N
935	\N	4	6	2023-09-22 18:18:10.374089	2023-09-22 18:18:10.377507	5	t	\N
936	\N	4	7	2023-09-22 18:18:10.406182	2023-09-22 18:18:10.410531	6	t	\N
937	\N	4	8	2023-09-22 18:18:10.440146	2023-09-22 18:18:10.444408	7	t	\N
938	\N	4	3	2023-09-22 18:18:10.472984	2023-09-22 18:18:10.476672	8	t	\N
939	\N	3	9	2023-09-22 18:18:10.505853	2023-09-22 18:18:10.509413	1	t	\N
940	\N	3	10	2023-09-22 18:18:10.534407	2023-09-22 18:18:10.537968	2	t	\N
941	\N	3	1	2023-09-22 18:18:10.559062	2023-09-22 18:18:10.562901	3	t	\N
942	\N	3	2	2023-09-22 18:18:10.584139	2023-09-22 18:18:10.588021	4	t	\N
943	\N	3	6	2023-09-22 18:18:10.611145	2023-09-22 18:18:10.615083	5	t	\N
944	\N	3	7	2023-09-22 18:18:10.638562	2023-09-22 18:18:10.642108	6	t	\N
945	\N	3	8	2023-09-22 18:18:10.664648	2023-09-22 18:18:10.671097	7	t	\N
946	\N	3	3	2023-09-22 18:18:10.699281	2023-09-22 18:18:10.703893	8	t	\N
947	\N	2	9	2023-09-22 18:18:10.734148	2023-09-22 18:18:10.738013	1	t	\N
948	\N	2	10	2023-09-22 18:18:10.765909	2023-09-22 18:18:10.769679	2	t	\N
949	\N	2	1	2023-09-22 18:18:10.791124	2023-09-22 18:18:10.794768	3	t	\N
950	\N	2	2	2023-09-22 18:18:10.817323	2023-09-22 18:18:10.820994	4	t	\N
951	\N	2	6	2023-09-22 18:18:10.843491	2023-09-22 18:18:10.847254	5	t	\N
952	\N	2	7	2023-09-22 18:18:10.86978	2023-09-22 18:18:10.873404	6	t	\N
953	\N	2	8	2023-09-22 18:18:10.896389	2023-09-22 18:18:10.89981	7	t	\N
954	\N	2	3	2023-09-22 18:18:10.922507	2023-09-22 18:18:10.925558	8	t	\N
955	\N	1	9	2023-09-22 18:18:10.945834	2023-09-22 18:18:10.951545	1	t	\N
956	\N	1	10	2023-09-22 18:18:10.978894	2023-09-22 18:18:10.983058	2	t	\N
957	\N	1	1	2023-09-22 18:18:11.007469	2023-09-22 18:18:11.01173	3	t	\N
958	\N	1	2	2023-09-22 18:18:11.034667	2023-09-22 18:18:11.038253	4	t	\N
959	\N	1	6	2023-09-22 18:18:11.059811	2023-09-22 18:18:11.063611	5	t	\N
960	\N	1	7	2023-09-22 18:18:11.085344	2023-09-22 18:18:11.088786	6	t	\N
961	\N	1	8	2023-09-22 18:18:11.110825	2023-09-22 18:18:11.114519	7	t	\N
962	\N	1	3	2023-09-22 18:18:11.13517	2023-09-22 18:18:11.138625	8	t	\N
\.


--
-- Name: spree_product_properties_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_product_properties_id_seq', 962, true);


--
-- Data for Name: spree_product_property_translations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_product_property_translations (id, value, filter_param, locale, spree_product_property_id, created_at, updated_at) FROM stdin;
4	Ringer T	ringer-t	en	4	2023-09-22 18:17:42.23854	2023-09-22 18:17:42.23854
5	Short	short	en	5	2023-09-22 18:17:42.354467	2023-09-22 18:17:42.354467
8	Men's	men-s	en	8	2023-09-22 18:17:42.438644	2023-09-22 18:17:42.438644
12	Baseball Jersey	baseball-jersey	en	12	2023-09-22 18:17:42.531224	2023-09-22 18:17:42.531224
13	Long	long	en	13	2023-09-22 18:17:42.553818	2023-09-22 18:17:42.553818
16	Men's	men-s	en	16	2023-09-22 18:17:42.640952	2023-09-22 18:17:42.640952
20	Ringer T	ringer-t	en	20	2023-09-22 18:17:42.742937	2023-09-22 18:17:42.742937
21	Short	short	en	21	2023-09-22 18:17:42.766304	2023-09-22 18:17:42.766304
24	Men's	men-s	en	24	2023-09-22 18:17:42.83599	2023-09-22 18:17:42.83599
25	Wilson	wilson	en	25	2023-09-22 18:17:42.860641	2023-09-22 18:17:42.860641
28	Baseball Jersey	baseball-jersey	en	28	2023-09-22 18:17:42.956484	2023-09-22 18:17:42.956484
29	Long	long	en	29	2023-09-22 18:17:42.98201	2023-09-22 18:17:42.98201
32	Men's	men-s	en	32	2023-09-22 18:17:43.057386	2023-09-22 18:17:43.057386
36	Baseball Jersey	baseball-jersey	en	36	2023-09-22 18:17:43.16365	2023-09-22 18:17:43.16365
37	Long	long	en	37	2023-09-22 18:17:43.192787	2023-09-22 18:17:43.192787
40	Men's	men-s	en	40	2023-09-22 18:17:43.271774	2023-09-22 18:17:43.271774
44	Ringer T	ringer-t	en	44	2023-09-22 18:17:43.369722	2023-09-22 18:17:43.369722
45	Short	short	en	45	2023-09-22 18:17:43.395948	2023-09-22 18:17:43.395948
48	Men's	men-s	en	48	2023-09-22 18:17:43.486092	2023-09-22 18:17:43.486092
49	Wilson	wilson	en	49	2023-09-22 18:17:43.512103	2023-09-22 18:17:43.512103
52	Baseball Jersey	baseball-jersey	en	52	2023-09-22 18:17:43.591524	2023-09-22 18:17:43.591524
53	Long	long	en	53	2023-09-22 18:17:43.617343	2023-09-22 18:17:43.617343
56	Men's	men-s	en	56	2023-09-22 18:17:43.699086	2023-09-22 18:17:43.699086
60	Ringer T	ringer-t	en	60	2023-09-22 18:17:43.805908	2023-09-22 18:17:43.805908
61	Short	short	en	61	2023-09-22 18:17:43.828286	2023-09-22 18:17:43.828286
64	Men's	men-s	en	64	2023-09-22 18:17:43.903968	2023-09-22 18:17:43.903968
65	Jerseys	jerseys	en	65	2023-09-22 18:17:43.936714	2023-09-22 18:17:43.936714
68	Jr. Spaghetti T	jr-spaghetti-t	en	68	2023-09-22 18:17:44.016544	2023-09-22 18:17:44.016544
69	None	none	en	69	2023-09-22 18:17:44.040353	2023-09-22 18:17:44.040353
72	Women's	women-s	en	72	2023-09-22 18:17:44.111619	2023-09-22 18:17:44.111619
76	Jr. Spaghetti T	jr-spaghetti-t	en	76	2023-09-22 18:17:44.213496	2023-09-22 18:17:44.213496
77	None	none	en	77	2023-09-22 18:17:44.242756	2023-09-22 18:17:44.242756
80	Women's	women-s	en	80	2023-09-22 18:17:44.323598	2023-09-22 18:17:44.323598
84	Jr. Spaghetti T	jr-spaghetti-t	en	84	2023-09-22 18:17:44.423174	2023-09-22 18:17:44.423174
85	None	none	en	85	2023-09-22 18:17:44.447594	2023-09-22 18:17:44.447594
88	Women's	women-s	en	88	2023-09-22 18:17:44.527344	2023-09-22 18:17:44.527344
92	Jr. Spaghetti T	jr-spaghetti-t	en	92	2023-09-22 18:17:44.638369	2023-09-22 18:17:44.638369
93	None	none	en	93	2023-09-22 18:17:44.665013	2023-09-22 18:17:44.665013
95	Form	form	en	95	2023-09-22 18:17:44.718444	2023-09-22 18:17:44.718444
34	Gamma	gamma	en	34	2023-09-22 18:17:43.108446	2023-09-22 18:17:47.485455
38	10% Cotton 90% Elastan	10-cotton-90-elastan	en	38	2023-09-22 18:17:43.221505	2023-09-22 18:17:47.520759
39	Form	form	en	39	2023-09-22 18:17:43.24758	2023-09-22 18:17:47.555857
35	T-shirts_raw-edget-shirt_48.99	t-shirts_raw-edget-shirt_48-99	en	35	2023-09-22 18:17:43.133397	2023-09-22 18:17:47.598596
42	Zeta	zeta	en	42	2023-09-22 18:17:43.319373	2023-09-22 18:17:48.662211
46	50% Cotton 50% Elastan	50-cotton-50-elastan	en	46	2023-09-22 18:17:43.425211	2023-09-22 18:17:48.694893
47	Form	form	en	47	2023-09-22 18:17:43.455233	2023-09-22 18:17:48.724541
43	T-shirts_v-neckt-shirt_45.99	t-shirts_v-neckt-shirt_45-99	en	43	2023-09-22 18:17:43.343543	2023-09-22 18:17:48.766747
89	Resiliance	resiliance	en	89	2023-09-22 18:17:44.55462	2023-09-22 18:17:57.91092
90	Gamma	gamma	en	90	2023-09-22 18:17:44.583142	2023-09-22 18:17:57.942315
94	10% Cotton 90% Elastan	10-cotton-90-elastan	en	94	2023-09-22 18:17:44.690652	2023-09-22 18:17:57.972046
81	Wannabe	wannabe	en	81	2023-09-22 18:17:44.347566	2023-09-22 18:17:58.116714
82	Gamma	gamma	en	82	2023-09-22 18:17:44.375415	2023-09-22 18:17:58.143057
86	10% Cotton 90% Elastan	10-cotton-90-elastan	en	86	2023-09-22 18:17:44.469503	2023-09-22 18:17:58.169804
87	Lose	lose	en	87	2023-09-22 18:17:44.499467	2023-09-22 18:17:58.196285
83	TopsandT-shirts_scrappytop_22.99	topsandt-shirts_scrappytop_22-99	en	83	2023-09-22 18:17:44.39935	2023-09-22 18:17:58.232487
73	Resiliance	resiliance	en	73	2023-09-22 18:17:44.135637	2023-09-22 18:17:58.327735
74	Beta	beta	en	74	2023-09-22 18:17:44.161674	2023-09-22 18:17:58.355651
78	90% Cotton 10% Elastan	90-cotton-10-elastan	en	78	2023-09-22 18:17:44.271582	2023-09-22 18:17:58.383261
79	Lose	lose	en	79	2023-09-22 18:17:44.298304	2023-09-22 18:17:58.409818
66	Delta	delta	en	66	2023-09-22 18:17:43.9651	2023-09-22 18:17:58.537707
70	90% Cotton 10% Elastan	90-cotton-10-elastan	en	70	2023-09-22 18:17:44.065151	2023-09-22 18:17:58.567721
71	Lose	lose	en	71	2023-09-22 18:17:44.087949	2023-09-22 18:17:58.599862
67	TopsandT-shirts_croptopwithtie_21.99	topsandt-shirts_croptopwithtie_21-99	en	67	2023-09-22 18:17:43.991313	2023-09-22 18:17:58.639123
57	Wannabe	wannabe	en	57	2023-09-22 18:17:43.728786	2023-09-22 18:18:07.592624
58	Delta	delta	en	58	2023-09-22 18:17:43.756424	2023-09-22 18:18:07.62397
62	90% Cotton 10% Elastan	90-cotton-10-elastan	en	62	2023-09-22 18:17:43.852579	2023-09-22 18:18:07.658074
63	Lose	lose	en	63	2023-09-22 18:17:43.878706	2023-09-22 18:18:07.691906
50	Alpha	alpha	en	50	2023-09-22 18:17:43.540452	2023-09-22 18:18:07.828817
54	10% Cotton 90% Elastan	10-cotton-90-elastan	en	54	2023-09-22 18:17:43.642242	2023-09-22 18:18:07.856814
55	Form	form	en	55	2023-09-22 18:17:43.669968	2023-09-22 18:18:07.894707
51	T-shirts_tanktop_50.99	t-shirts_tanktop_50-99	en	51	2023-09-22 18:17:43.566561	2023-09-22 18:18:07.943638
26	Delta	delta	en	26	2023-09-22 18:17:42.89505	2023-09-22 18:18:08.044329
30	90% Cotton 10% Elastan	90-cotton-10-elastan	en	30	2023-09-22 18:17:43.006538	2023-09-22 18:18:08.075908
31	Form	form	en	31	2023-09-22 18:17:43.031552	2023-09-22 18:18:08.10532
27	T-shirts_t-shirtwithholes_64.99	t-shirts_t-shirtwithholes_64-99	en	27	2023-09-22 18:17:42.927135	2023-09-22 18:18:08.152979
17	Wilson	wilson	en	17	2023-09-22 18:17:42.667345	2023-09-22 18:18:08.247119
18	Beta	beta	en	18	2023-09-22 18:17:42.692934	2023-09-22 18:18:08.274248
23	Lose	lose	en	23	2023-09-22 18:17:42.812832	2023-09-22 18:18:08.331845
19	T-shirts_3_4sleevet-shirt_24.99	t-shirts_3_4sleevet-shirt_24-99	en	19	2023-09-22 18:17:42.717728	2023-09-22 18:18:08.369221
9	Wannabe	wannabe	en	9	2023-09-22 18:17:42.461353	2023-09-22 18:18:08.467444
10	Zeta	zeta	en	10	2023-09-22 18:17:42.486429	2023-09-22 18:18:08.499718
14	10% Cotton 90% Elastan	10-cotton-90-elastan	en	14	2023-09-22 18:17:42.577802	2023-09-22 18:18:08.531577
15	Form	form	en	15	2023-09-22 18:17:42.610691	2023-09-22 18:18:08.562199
1	Wilson	wilson	en	1	2023-09-22 18:17:42.127853	2023-09-22 18:18:08.697029
2	Delta	delta	en	2	2023-09-22 18:17:42.167494	2023-09-22 18:18:08.728889
6	90% Cotton 10% Elastan	90-cotton-10-elastan	en	6	2023-09-22 18:17:42.383462	2023-09-22 18:18:08.758496
7	Form	form	en	7	2023-09-22 18:17:42.410606	2023-09-22 18:18:08.78619
3	T-shirts_polot-shirt_49.99	t-shirts_polot-shirt_49-99	en	3	2023-09-22 18:17:42.195282	2023-09-22 18:18:08.827769
96	Women's	women-s	en	96	2023-09-22 18:17:44.752222	2023-09-22 18:17:44.752222
100	Jr. Spaghetti T	jr-spaghetti-t	en	100	2023-09-22 18:17:44.857445	2023-09-22 18:17:44.857445
101	None	none	en	101	2023-09-22 18:17:44.879941	2023-09-22 18:17:44.879941
103	Form	form	en	103	2023-09-22 18:17:44.922289	2023-09-22 18:17:44.922289
104	Women's	women-s	en	104	2023-09-22 18:17:44.944751	2023-09-22 18:17:44.944751
108	Jr. Spaghetti T	jr-spaghetti-t	en	108	2023-09-22 18:17:45.04842	2023-09-22 18:17:45.04842
109	None	none	en	109	2023-09-22 18:17:45.07667	2023-09-22 18:17:45.07667
111	Form	form	en	111	2023-09-22 18:17:45.126704	2023-09-22 18:17:45.126704
112	Women's	women-s	en	112	2023-09-22 18:17:45.150536	2023-09-22 18:17:45.150536
116	Jr. Spaghetti T	jr-spaghetti-t	en	116	2023-09-22 18:17:45.244597	2023-09-22 18:17:45.244597
117	None	none	en	117	2023-09-22 18:17:45.27173	2023-09-22 18:17:45.27173
120	Women's	women-s	en	120	2023-09-22 18:17:45.355002	2023-09-22 18:17:45.355002
124	Jr. Spaghetti T	jr-spaghetti-t	en	124	2023-09-22 18:17:45.459478	2023-09-22 18:17:45.459478
125	None	none	en	125	2023-09-22 18:17:45.486932	2023-09-22 18:17:45.486932
127	Form	form	en	127	2023-09-22 18:17:45.546836	2023-09-22 18:17:45.546836
128	Women's	women-s	en	128	2023-09-22 18:17:45.579822	2023-09-22 18:17:45.579822
132	Jr. Spaghetti T	jr-spaghetti-t	en	132	2023-09-22 18:17:45.689447	2023-09-22 18:17:45.689447
133	None	none	en	133	2023-09-22 18:17:45.71384	2023-09-22 18:17:45.71384
135	Form	form	en	135	2023-09-22 18:17:45.762601	2023-09-22 18:17:45.762601
136	Women's	women-s	en	136	2023-09-22 18:17:45.785587	2023-09-22 18:17:45.785587
137	Men	men	en	137	2023-09-22 18:17:45.820842	2023-09-22 18:17:45.820842
138	Jackets and Coats	jackets-and-coats	en	138	2023-09-22 18:17:45.856533	2023-09-22 18:17:45.856533
139	Conditioned	conditioned	en	139	2023-09-22 18:17:45.886254	2023-09-22 18:17:45.886254
140	Beta	beta	en	140	2023-09-22 18:17:45.911411	2023-09-22 18:17:45.911411
141	50% Cotton 50% Elastan	50-cotton-50-elastan	en	141	2023-09-22 18:17:45.937831	2023-09-22 18:17:45.937831
142	Lose	lose	en	142	2023-09-22 18:17:45.961435	2023-09-22 18:17:45.961435
143	Men's	men-s	en	143	2023-09-22 18:17:45.98779	2023-09-22 18:17:45.98779
144	JacketsandCoats_wool-blendshortcoat_84.99	jacketsandcoats_wool-blendshortcoat_84-99	en	144	2023-09-22 18:17:46.0136	2023-09-22 18:17:46.0136
145	Women	women	en	145	2023-09-22 18:17:46.040239	2023-09-22 18:17:46.040239
146	Skirts	skirts	en	146	2023-09-22 18:17:46.065583	2023-09-22 18:17:46.065583
147	Wilson	wilson	en	147	2023-09-22 18:17:46.09156	2023-09-22 18:17:46.09156
148	Epsilon	epsilon	en	148	2023-09-22 18:17:46.121513	2023-09-22 18:17:46.121513
149	90% Cotton 10% Elastan	90-cotton-10-elastan	en	149	2023-09-22 18:17:46.152011	2023-09-22 18:17:46.152011
150	Lose	lose	en	150	2023-09-22 18:17:46.180147	2023-09-22 18:17:46.180147
151	Women's	women-s	en	151	2023-09-22 18:17:46.207374	2023-09-22 18:17:46.207374
152	Skirts_midiskirtwithbottoms_76.99	skirts_midiskirtwithbottoms_76-99	en	152	2023-09-22 18:17:46.234482	2023-09-22 18:17:46.234482
153	Women	women	en	153	2023-09-22 18:17:46.263611	2023-09-22 18:17:46.263611
154	Shirts and Blouses	shirts-and-blouses	en	154	2023-09-22 18:17:46.289658	2023-09-22 18:17:46.289658
155	Conditioned	conditioned	en	155	2023-09-22 18:17:46.313248	2023-09-22 18:17:46.313248
156	Zeta	zeta	en	156	2023-09-22 18:17:46.336994	2023-09-22 18:17:46.336994
157	10% Cotton 90% Elastan	10-cotton-90-elastan	en	157	2023-09-22 18:17:46.359183	2023-09-22 18:17:46.359183
158	Form	form	en	158	2023-09-22 18:17:46.388795	2023-09-22 18:17:46.388795
159	Women's	women-s	en	159	2023-09-22 18:17:46.41884	2023-09-22 18:17:46.41884
160	ShirtsandBlouses_semi-sheershirtwithfloralcuffs_90.99	shirtsandblouses_semi-sheershirtwithfloralcuffs_90-99	en	160	2023-09-22 18:17:46.449402	2023-09-22 18:17:46.449402
161	Women	women	en	161	2023-09-22 18:17:46.477971	2023-09-22 18:17:46.477971
162	Streetstyle	streetstyle	en	162	2023-09-22 18:17:46.514833	2023-09-22 18:17:46.514833
163	Jerseys	jerseys	en	163	2023-09-22 18:17:46.544938	2023-09-22 18:17:46.544938
164	Zeta	zeta	en	164	2023-09-22 18:17:46.570977	2023-09-22 18:17:46.570977
165	90% Cotton 10% Elastan	90-cotton-10-elastan	en	165	2023-09-22 18:17:46.600613	2023-09-22 18:17:46.600613
166	Lose	lose	en	166	2023-09-22 18:17:46.629928	2023-09-22 18:17:46.629928
167	Women's	women-s	en	167	2023-09-22 18:17:46.66032	2023-09-22 18:17:46.66032
168	Skirts_flaredmidiskirt_94.99	skirts_flaredmidiskirt_94-99	en	168	2023-09-22 18:17:46.695946	2023-09-22 18:17:46.695946
169	Women	women	en	169	2023-09-22 18:17:46.734495	2023-09-22 18:17:46.734495
170	Shirts and Blouses	shirts-and-blouses	en	170	2023-09-22 18:17:46.764097	2023-09-22 18:17:46.764097
171	Jerseys	jerseys	en	171	2023-09-22 18:17:46.790376	2023-09-22 18:17:46.790376
172	Zeta	zeta	en	172	2023-09-22 18:17:46.815582	2023-09-22 18:17:46.815582
173	50% Cotton 50% Elastan	50-cotton-50-elastan	en	173	2023-09-22 18:17:46.840945	2023-09-22 18:17:46.840945
174	Lose	lose	en	174	2023-09-22 18:17:46.865798	2023-09-22 18:17:46.865798
175	Women's	women-s	en	175	2023-09-22 18:17:46.893294	2023-09-22 18:17:46.893294
176	ShirtsandBlouses_cottonshirt_64.99	shirtsandblouses_cottonshirt_64-99	en	176	2023-09-22 18:17:46.919756	2023-09-22 18:17:46.919756
177	Women	women	en	177	2023-09-22 18:17:46.949298	2023-09-22 18:17:46.949298
178	Skirts	skirts	en	178	2023-09-22 18:17:46.982683	2023-09-22 18:17:46.982683
179	Jerseys	jerseys	en	179	2023-09-22 18:17:47.014485	2023-09-22 18:17:47.014485
180	Alpha	alpha	en	180	2023-09-22 18:17:47.04325	2023-09-22 18:17:47.04325
181	10% Cotton 90% Elastan	10-cotton-90-elastan	en	181	2023-09-22 18:17:47.070235	2023-09-22 18:17:47.070235
182	Lose	lose	en	182	2023-09-22 18:17:47.097095	2023-09-22 18:17:47.097095
183	Women's	women-s	en	183	2023-09-22 18:17:47.123508	2023-09-22 18:17:47.123508
184	Skirts_fittedskirt_19.99	skirts_fittedskirt_19-99	en	184	2023-09-22 18:17:47.151629	2023-09-22 18:17:47.151629
185	Women	women	en	185	2023-09-22 18:17:47.180278	2023-09-22 18:17:47.180278
130	Theta	theta	en	130	2023-09-22 18:17:45.63879	2023-09-22 18:17:56.972146
134	50% Cotton 50% Elastan	50-cotton-50-elastan	en	134	2023-09-22 18:17:45.738181	2023-09-22 18:17:57.000885
131	TopsandT-shirts_basiclooset-shirt_45.99	topsandt-shirts_basiclooset-shirt_45-99	en	131	2023-09-22 18:17:45.664464	2023-09-22 18:17:57.051834
121	Resiliance	resiliance	en	121	2023-09-22 18:17:45.379499	2023-09-22 18:17:57.134957
126	90% Cotton 10% Elastan	90-cotton-10-elastan	en	126	2023-09-22 18:17:45.513519	2023-09-22 18:17:57.191568
123	TopsandT-shirts_sleevelessloosetop_49.99	topsandt-shirts_sleevelessloosetop_49-99	en	123	2023-09-22 18:17:45.432078	2023-09-22 18:17:57.240027
113	Wilson	wilson	en	113	2023-09-22 18:17:45.172581	2023-09-22 18:17:57.329688
114	Epsilon	epsilon	en	114	2023-09-22 18:17:45.196845	2023-09-22 18:17:57.356127
119	Lose	lose	en	119	2023-09-22 18:17:45.331369	2023-09-22 18:17:57.40921
115	TopsandT-shirts_looset-shirtwithpocketimitation_86.99	topsandt-shirts_looset-shirtwithpocketimitation_86-99	en	115	2023-09-22 18:17:45.220447	2023-09-22 18:17:57.445634
105	Wilson	wilson	en	105	2023-09-22 18:17:44.966588	2023-09-22 18:17:57.530434
106	Beta	beta	en	106	2023-09-22 18:17:44.989589	2023-09-22 18:17:57.560585
107	TopsandT-shirts_croptop_16.99	topsandt-shirts_croptop_16-99	en	107	2023-09-22 18:17:45.019377	2023-09-22 18:17:57.633211
97	Wilson	wilson	en	97	2023-09-22 18:17:44.78391	2023-09-22 18:17:57.709889
98	Gamma	gamma	en	98	2023-09-22 18:17:44.812222	2023-09-22 18:17:57.739305
102	10% Cotton 90% Elastan	10-cotton-90-elastan	en	102	2023-09-22 18:17:44.90143	2023-09-22 18:17:57.770885
186	Skirts	skirts	en	186	2023-09-22 18:17:47.207136	2023-09-22 18:17:47.207136
187	Conditioned	conditioned	en	187	2023-09-22 18:17:47.236627	2023-09-22 18:17:47.236627
188	Epsilon	epsilon	en	188	2023-09-22 18:17:47.267771	2023-09-22 18:17:47.267771
189	90% Cotton 10% Elastan	90-cotton-10-elastan	en	189	2023-09-22 18:17:47.298946	2023-09-22 18:17:47.298946
190	Form	form	en	190	2023-09-22 18:17:47.326838	2023-09-22 18:17:47.326838
191	Women's	women-s	en	191	2023-09-22 18:17:47.355152	2023-09-22 18:17:47.355152
192	Skirts_leatherskirtwithlacing_51.99	skirts_leatherskirtwithlacing_51-99	en	192	2023-09-22 18:17:47.381831	2023-09-22 18:17:47.381831
193	Men	men	en	193	2023-09-22 18:17:47.408441	2023-09-22 18:17:47.408441
194	T-shirts	t-shirts	en	194	2023-09-22 18:17:47.433946	2023-09-22 18:17:47.433946
33	Jerseys	jerseys	en	33	2023-09-22 18:17:43.08336	2023-09-22 18:17:47.460376
195	Women	women	en	195	2023-09-22 18:17:47.631157	2023-09-22 18:17:47.631157
196	Dresses	dresses	en	196	2023-09-22 18:17:47.660267	2023-09-22 18:17:47.660267
197	Conditioned	conditioned	en	197	2023-09-22 18:17:47.686994	2023-09-22 18:17:47.686994
198	Theta	theta	en	198	2023-09-22 18:17:47.71471	2023-09-22 18:17:47.71471
199	50% Cotton 50% Elastan	50-cotton-50-elastan	en	199	2023-09-22 18:17:47.743764	2023-09-22 18:17:47.743764
200	Lose	lose	en	200	2023-09-22 18:17:47.770839	2023-09-22 18:17:47.770839
201	Women's	women-s	en	201	2023-09-22 18:17:47.805877	2023-09-22 18:17:47.805877
202	Dresses_printedslit-sleevesdress_62.99	dresses_printedslit-sleevesdress_62-99	en	202	2023-09-22 18:17:47.839947	2023-09-22 18:17:47.839947
203	Women	women	en	203	2023-09-22 18:17:47.872726	2023-09-22 18:17:47.872726
204	Streetstyle	streetstyle	en	204	2023-09-22 18:17:47.906323	2023-09-22 18:17:47.906323
205	Conditioned	conditioned	en	205	2023-09-22 18:17:47.935768	2023-09-22 18:17:47.935768
206	Alpha	alpha	en	206	2023-09-22 18:17:47.963645	2023-09-22 18:17:47.963645
207	10% Cotton 90% Elastan	10-cotton-90-elastan	en	207	2023-09-22 18:17:47.991503	2023-09-22 18:17:47.991503
208	Form	form	en	208	2023-09-22 18:17:48.020935	2023-09-22 18:17:48.020935
209	Women's	women-s	en	209	2023-09-22 18:17:48.051056	2023-09-22 18:17:48.051056
210	Skirts_skatershortskirt_85.99	skirts_skatershortskirt_85-99	en	210	2023-09-22 18:17:48.087563	2023-09-22 18:17:48.087563
211	Men	men	en	211	2023-09-22 18:17:48.123946	2023-09-22 18:17:48.123946
212	Sweaters	sweaters	en	212	2023-09-22 18:17:48.153245	2023-09-22 18:17:48.153245
213	Wannabe	wannabe	en	213	2023-09-22 18:17:48.179682	2023-09-22 18:17:48.179682
214	Epsilon	epsilon	en	214	2023-09-22 18:17:48.204848	2023-09-22 18:17:48.204848
215	10% Cotton 90% Elastan	10-cotton-90-elastan	en	215	2023-09-22 18:17:48.2311	2023-09-22 18:17:48.2311
216	Form	form	en	216	2023-09-22 18:17:48.256585	2023-09-22 18:17:48.256585
217	Men's	men-s	en	217	2023-09-22 18:17:48.283015	2023-09-22 18:17:48.283015
218	Sweaters_longsleevesweatshirt_77.99	sweaters_longsleevesweatshirt_77-99	en	218	2023-09-22 18:17:48.307112	2023-09-22 18:17:48.307112
219	Men	men	en	219	2023-09-22 18:17:48.339529	2023-09-22 18:17:48.339529
220	Sweaters	sweaters	en	220	2023-09-22 18:17:48.373809	2023-09-22 18:17:48.373809
221	Jerseys	jerseys	en	221	2023-09-22 18:17:48.403945	2023-09-22 18:17:48.403945
222	Zeta	zeta	en	222	2023-09-22 18:17:48.432145	2023-09-22 18:17:48.432145
223	10% Cotton 90% Elastan	10-cotton-90-elastan	en	223	2023-09-22 18:17:48.458008	2023-09-22 18:17:48.458008
224	Lose	lose	en	224	2023-09-22 18:17:48.486534	2023-09-22 18:17:48.486534
225	Men's	men-s	en	225	2023-09-22 18:17:48.51558	2023-09-22 18:17:48.51558
226	Sweaters_hoodie_50.99	sweaters_hoodie_50-99	en	226	2023-09-22 18:17:48.542315	2023-09-22 18:17:48.542315
227	Men	men	en	227	2023-09-22 18:17:48.570378	2023-09-22 18:17:48.570378
228	T-shirts	t-shirts	en	228	2023-09-22 18:17:48.595169	2023-09-22 18:17:48.595169
41	Resiliance	resiliance	en	41	2023-09-22 18:17:43.295196	2023-09-22 18:17:48.627285
229	Men	men	en	229	2023-09-22 18:17:48.797955	2023-09-22 18:17:48.797955
230	Streetstyle	streetstyle	en	230	2023-09-22 18:17:48.823327	2023-09-22 18:17:48.823327
231	Jerseys	jerseys	en	231	2023-09-22 18:17:48.847047	2023-09-22 18:17:48.847047
232	Beta	beta	en	232	2023-09-22 18:17:48.873814	2023-09-22 18:17:48.873814
233	90% Cotton 10% Elastan	90-cotton-10-elastan	en	233	2023-09-22 18:17:48.901199	2023-09-22 18:17:48.901199
234	Lose	lose	en	234	2023-09-22 18:17:48.932161	2023-09-22 18:17:48.932161
235	Men's	men-s	en	235	2023-09-22 18:17:48.961865	2023-09-22 18:17:48.961865
236	Shirts_regularshirtwithrolledupsleeves_11.99	shirts_regularshirtwithrolledupsleeves_11-99	en	236	2023-09-22 18:17:48.990205	2023-09-22 18:17:48.990205
237	Women	women	en	237	2023-09-22 18:17:49.019719	2023-09-22 18:17:49.019719
238	Shirts and Blouses	shirts-and-blouses	en	238	2023-09-22 18:17:49.047025	2023-09-22 18:17:49.047025
239	Jerseys	jerseys	en	239	2023-09-22 18:17:49.070529	2023-09-22 18:17:49.070529
240	Zeta	zeta	en	240	2023-09-22 18:17:49.092674	2023-09-22 18:17:49.092674
241	90% Cotton 10% Elastan	90-cotton-10-elastan	en	241	2023-09-22 18:17:49.116041	2023-09-22 18:17:49.116041
242	Form	form	en	242	2023-09-22 18:17:49.135762	2023-09-22 18:17:49.135762
243	Women's	women-s	en	243	2023-09-22 18:17:49.166495	2023-09-22 18:17:49.166495
244	ShirtsandBlouses_printedshirt_65.99	shirtsandblouses_printedshirt_65-99	en	244	2023-09-22 18:17:49.197837	2023-09-22 18:17:49.197837
245	Women	women	en	245	2023-09-22 18:17:49.227975	2023-09-22 18:17:49.227975
246	Skirts	skirts	en	246	2023-09-22 18:17:49.25837	2023-09-22 18:17:49.25837
247	Conditioned	conditioned	en	247	2023-09-22 18:17:49.286222	2023-09-22 18:17:49.286222
248	Zeta	zeta	en	248	2023-09-22 18:17:49.313543	2023-09-22 18:17:49.313543
249	90% Cotton 10% Elastan	90-cotton-10-elastan	en	249	2023-09-22 18:17:49.341481	2023-09-22 18:17:49.341481
250	Lose	lose	en	250	2023-09-22 18:17:49.366415	2023-09-22 18:17:49.366415
251	Women's	women-s	en	251	2023-09-22 18:17:49.393725	2023-09-22 18:17:49.393725
252	Skirts_pleatedskirt2_81.99	skirts_pleatedskirt2_81-99	en	252	2023-09-22 18:17:49.420289	2023-09-22 18:17:49.420289
253	Women	women	en	253	2023-09-22 18:17:49.455276	2023-09-22 18:17:49.455276
254	Sweaters	sweaters	en	254	2023-09-22 18:17:49.48663	2023-09-22 18:17:49.48663
255	Resiliance	resiliance	en	255	2023-09-22 18:17:49.514469	2023-09-22 18:17:49.514469
256	Delta	delta	en	256	2023-09-22 18:17:49.541521	2023-09-22 18:17:49.541521
257	10% Cotton 90% Elastan	10-cotton-90-elastan	en	257	2023-09-22 18:17:49.567439	2023-09-22 18:17:49.567439
258	Lose	lose	en	258	2023-09-22 18:17:49.593508	2023-09-22 18:17:49.593508
259	Women's	women-s	en	259	2023-09-22 18:17:49.622053	2023-09-22 18:17:49.622053
260	Sweaters_oversizedknittedsweater_94.99	sweaters_oversizedknittedsweater_94-99	en	260	2023-09-22 18:17:49.647954	2023-09-22 18:17:49.647954
261	Women	women	en	261	2023-09-22 18:17:49.675133	2023-09-22 18:17:49.675133
262	Streetstyle	streetstyle	en	262	2023-09-22 18:17:49.705964	2023-09-22 18:17:49.705964
263	Wannabe	wannabe	en	263	2023-09-22 18:17:49.739195	2023-09-22 18:17:49.739195
264	Epsilon	epsilon	en	264	2023-09-22 18:17:49.772405	2023-09-22 18:17:49.772405
265	90% Cotton 10% Elastan	90-cotton-10-elastan	en	265	2023-09-22 18:17:49.804144	2023-09-22 18:17:49.804144
266	Lose	lose	en	266	2023-09-22 18:17:49.832608	2023-09-22 18:17:49.832608
267	Women's	women-s	en	267	2023-09-22 18:17:49.860558	2023-09-22 18:17:49.860558
268	ShirtsandBlouses_v-neckwideshirt_24.99	shirtsandblouses_v-neckwideshirt_24-99	en	268	2023-09-22 18:17:49.89028	2023-09-22 18:17:49.89028
269	Women	women	en	269	2023-09-22 18:17:49.918906	2023-09-22 18:17:49.918906
270	Skirts	skirts	en	270	2023-09-22 18:17:49.94389	2023-09-22 18:17:49.94389
271	Wannabe	wannabe	en	271	2023-09-22 18:17:49.965559	2023-09-22 18:17:49.965559
272	Theta	theta	en	272	2023-09-22 18:17:49.995162	2023-09-22 18:17:49.995162
273	10% Cotton 90% Elastan	10-cotton-90-elastan	en	273	2023-09-22 18:17:50.023278	2023-09-22 18:17:50.023278
274	Lose	lose	en	274	2023-09-22 18:17:50.049791	2023-09-22 18:17:50.049791
275	Women's	women-s	en	275	2023-09-22 18:17:50.074814	2023-09-22 18:17:50.074814
276	Skirts_flaredskirt_70.99	skirts_flaredskirt_70-99	en	276	2023-09-22 18:17:50.099701	2023-09-22 18:17:50.099701
277	Sportswear	sportswear	en	277	2023-09-22 18:17:50.125099	2023-09-22 18:17:50.125099
278	Pants	pants	en	278	2023-09-22 18:17:50.154221	2023-09-22 18:17:50.154221
279	Jerseys	jerseys	en	279	2023-09-22 18:17:50.180749	2023-09-22 18:17:50.180749
280	Gamma	gamma	en	280	2023-09-22 18:17:50.205925	2023-09-22 18:17:50.205925
281	90% Cotton 10% Elastan	90-cotton-10-elastan	en	281	2023-09-22 18:17:50.229164	2023-09-22 18:17:50.229164
282	Form	form	en	282	2023-09-22 18:17:50.257895	2023-09-22 18:17:50.257895
283	Women's	women-s	en	283	2023-09-22 18:17:50.289629	2023-09-22 18:17:50.289629
284	Pants_highwaistpants_19.99	pants_highwaistpants_19-99	en	284	2023-09-22 18:17:50.321684	2023-09-22 18:17:50.321684
285	Sportswear	sportswear	en	285	2023-09-22 18:17:50.352152	2023-09-22 18:17:50.352152
286	Pants	pants	en	286	2023-09-22 18:17:50.378527	2023-09-22 18:17:50.378527
287	Wilson	wilson	en	287	2023-09-22 18:17:50.402215	2023-09-22 18:17:50.402215
288	Zeta	zeta	en	288	2023-09-22 18:17:50.426493	2023-09-22 18:17:50.426493
289	90% Cotton 10% Elastan	90-cotton-10-elastan	en	289	2023-09-22 18:17:50.450025	2023-09-22 18:17:50.450025
290	Form	form	en	290	2023-09-22 18:17:50.47361	2023-09-22 18:17:50.47361
291	Women's	women-s	en	291	2023-09-22 18:17:50.497886	2023-09-22 18:17:50.497886
292	Pants_highwaistpantswithpockets_67.99	pants_highwaistpantswithpockets_67-99	en	292	2023-09-22 18:17:50.520851	2023-09-22 18:17:50.520851
293	Sportswear	sportswear	en	293	2023-09-22 18:17:50.55194	2023-09-22 18:17:50.55194
294	Pants	pants	en	294	2023-09-22 18:17:50.583396	2023-09-22 18:17:50.583396
295	Conditioned	conditioned	en	295	2023-09-22 18:17:50.612782	2023-09-22 18:17:50.612782
296	Alpha	alpha	en	296	2023-09-22 18:17:50.638212	2023-09-22 18:17:50.638212
297	10% Cotton 90% Elastan	10-cotton-90-elastan	en	297	2023-09-22 18:17:50.663658	2023-09-22 18:17:50.663658
298	Form	form	en	298	2023-09-22 18:17:50.689447	2023-09-22 18:17:50.689447
299	Women's	women-s	en	299	2023-09-22 18:17:50.717057	2023-09-22 18:17:50.717057
300	Pants_printedpants_88.99	pants_printedpants_88-99	en	300	2023-09-22 18:17:50.745846	2023-09-22 18:17:50.745846
301	Sportswear	sportswear	en	301	2023-09-22 18:17:50.771571	2023-09-22 18:17:50.771571
302	Streetstyle	streetstyle	en	302	2023-09-22 18:17:50.796886	2023-09-22 18:17:50.796886
303	Wilson	wilson	en	303	2023-09-22 18:17:50.823737	2023-09-22 18:17:50.823737
304	Theta	theta	en	304	2023-09-22 18:17:50.852764	2023-09-22 18:17:50.852764
305	90% Cotton 10% Elastan	90-cotton-10-elastan	en	305	2023-09-22 18:17:50.884001	2023-09-22 18:17:50.884001
306	Lose	lose	en	306	2023-09-22 18:17:50.913708	2023-09-22 18:17:50.913708
307	Women's	women-s	en	307	2023-09-22 18:17:50.941331	2023-09-22 18:17:50.941331
308	Pants_pants_49.99	pants_pants_49-99	en	308	2023-09-22 18:17:50.968727	2023-09-22 18:17:50.968727
309	Sportswear	sportswear	en	309	2023-09-22 18:17:50.997083	2023-09-22 18:17:50.997083
310	Pants	pants	en	310	2023-09-22 18:17:51.025651	2023-09-22 18:17:51.025651
311	Jerseys	jerseys	en	311	2023-09-22 18:17:51.051197	2023-09-22 18:17:51.051197
312	Beta	beta	en	312	2023-09-22 18:17:51.075236	2023-09-22 18:17:51.075236
313	90% Cotton 10% Elastan	90-cotton-10-elastan	en	313	2023-09-22 18:17:51.105188	2023-09-22 18:17:51.105188
314	Lose	lose	en	314	2023-09-22 18:17:51.133443	2023-09-22 18:17:51.133443
315	Women's	women-s	en	315	2023-09-22 18:17:51.163787	2023-09-22 18:17:51.163787
316	Pants_printedpantswithholes_46.99	pants_printedpantswithholes_46-99	en	316	2023-09-22 18:17:51.189997	2023-09-22 18:17:51.189997
317	Sportswear	sportswear	en	317	2023-09-22 18:17:51.217359	2023-09-22 18:17:51.217359
318	Pants	pants	en	318	2023-09-22 18:17:51.245065	2023-09-22 18:17:51.245065
319	Jerseys	jerseys	en	319	2023-09-22 18:17:51.269421	2023-09-22 18:17:51.269421
320	Beta	beta	en	320	2023-09-22 18:17:51.292258	2023-09-22 18:17:51.292258
321	10% Cotton 90% Elastan	10-cotton-90-elastan	en	321	2023-09-22 18:17:51.315306	2023-09-22 18:17:51.315306
322	Form	form	en	322	2023-09-22 18:17:51.35216	2023-09-22 18:17:51.35216
323	Women's	women-s	en	323	2023-09-22 18:17:51.379736	2023-09-22 18:17:51.379736
324	Pants_shortpants_66.99	pants_shortpants_66-99	en	324	2023-09-22 18:17:51.408311	2023-09-22 18:17:51.408311
325	Sportswear	sportswear	en	325	2023-09-22 18:17:51.437868	2023-09-22 18:17:51.437868
326	Pants	pants	en	326	2023-09-22 18:17:51.461803	2023-09-22 18:17:51.461803
327	Wannabe	wannabe	en	327	2023-09-22 18:17:51.483139	2023-09-22 18:17:51.483139
328	Beta	beta	en	328	2023-09-22 18:17:51.505003	2023-09-22 18:17:51.505003
329	90% Cotton 10% Elastan	90-cotton-10-elastan	en	329	2023-09-22 18:17:51.527528	2023-09-22 18:17:51.527528
330	Lose	lose	en	330	2023-09-22 18:17:51.548453	2023-09-22 18:17:51.548453
331	Women's	women-s	en	331	2023-09-22 18:17:51.570643	2023-09-22 18:17:51.570643
332	Pants_shinedpants_64.99	pants_shinedpants_64-99	en	332	2023-09-22 18:17:51.592305	2023-09-22 18:17:51.592305
333	Sportswear	sportswear	en	333	2023-09-22 18:17:51.613153	2023-09-22 18:17:51.613153
334	Sportswear	sportswear	en	334	2023-09-22 18:17:51.644794	2023-09-22 18:17:51.644794
335	Jerseys	jerseys	en	335	2023-09-22 18:17:51.673395	2023-09-22 18:17:51.673395
336	Beta	beta	en	336	2023-09-22 18:17:51.700489	2023-09-22 18:17:51.700489
337	50% Cotton 50% Elastan	50-cotton-50-elastan	en	337	2023-09-22 18:17:51.725788	2023-09-22 18:17:51.725788
338	Lose	lose	en	338	2023-09-22 18:17:51.75014	2023-09-22 18:17:51.75014
339	Women's	women-s	en	339	2023-09-22 18:17:51.776378	2023-09-22 18:17:51.776378
340	Sweatshirts_sportwaistcoat_58.99	sweatshirts_sportwaistcoat_58-99	en	340	2023-09-22 18:17:51.801949	2023-09-22 18:17:51.801949
341	Sportswear	sportswear	en	341	2023-09-22 18:17:51.828451	2023-09-22 18:17:51.828451
342	Sportswear	sportswear	en	342	2023-09-22 18:17:51.85115	2023-09-22 18:17:51.85115
343	Resiliance	resiliance	en	343	2023-09-22 18:17:51.874672	2023-09-22 18:17:51.874672
344	Alpha	alpha	en	344	2023-09-22 18:17:51.900043	2023-09-22 18:17:51.900043
345	10% Cotton 90% Elastan	10-cotton-90-elastan	en	345	2023-09-22 18:17:51.927736	2023-09-22 18:17:51.927736
346	Lose	lose	en	346	2023-09-22 18:17:51.954854	2023-09-22 18:17:51.954854
347	Women's	women-s	en	347	2023-09-22 18:17:51.979088	2023-09-22 18:17:51.979088
348	Sweatshirts_sportwindproofjacket_89.99	sweatshirts_sportwindproofjacket_89-99	en	348	2023-09-22 18:17:52.002817	2023-09-22 18:17:52.002817
349	Sportswear	sportswear	en	349	2023-09-22 18:17:52.028883	2023-09-22 18:17:52.028883
350	Sportswear	sportswear	en	350	2023-09-22 18:17:52.054328	2023-09-22 18:17:52.054328
351	Resiliance	resiliance	en	351	2023-09-22 18:17:52.077101	2023-09-22 18:17:52.077101
352	Alpha	alpha	en	352	2023-09-22 18:17:52.158914	2023-09-22 18:17:52.158914
353	50% Cotton 50% Elastan	50-cotton-50-elastan	en	353	2023-09-22 18:17:52.215965	2023-09-22 18:17:52.215965
354	Lose	lose	en	354	2023-09-22 18:17:52.243731	2023-09-22 18:17:52.243731
355	Women's	women-s	en	355	2023-09-22 18:17:52.273526	2023-09-22 18:17:52.273526
356	Sweatshirts_oversizesweatshirt_94.99	sweatshirts_oversizesweatshirt_94-99	en	356	2023-09-22 18:17:52.300926	2023-09-22 18:17:52.300926
357	Sportswear	sportswear	en	357	2023-09-22 18:17:52.328963	2023-09-22 18:17:52.328963
358	Sportswear	sportswear	en	358	2023-09-22 18:17:52.355534	2023-09-22 18:17:52.355534
359	Resiliance	resiliance	en	359	2023-09-22 18:17:52.378087	2023-09-22 18:17:52.378087
360	Epsilon	epsilon	en	360	2023-09-22 18:17:52.40113	2023-09-22 18:17:52.40113
361	90% Cotton 10% Elastan	90-cotton-10-elastan	en	361	2023-09-22 18:17:52.42417	2023-09-22 18:17:52.42417
362	Lose	lose	en	362	2023-09-22 18:17:52.445142	2023-09-22 18:17:52.445142
363	Women's	women-s	en	363	2023-09-22 18:17:52.473895	2023-09-22 18:17:52.473895
364	Sweatshirts_lightweightrunningjacket_19.99	sweatshirts_lightweightrunningjacket_19-99	en	364	2023-09-22 18:17:52.503494	2023-09-22 18:17:52.503494
365	Sportswear	sportswear	en	365	2023-09-22 18:17:52.534006	2023-09-22 18:17:52.534006
366	Streetstyle	streetstyle	en	366	2023-09-22 18:17:52.562448	2023-09-22 18:17:52.562448
367	Resiliance	resiliance	en	367	2023-09-22 18:17:52.586815	2023-09-22 18:17:52.586815
368	Alpha	alpha	en	368	2023-09-22 18:17:52.6107	2023-09-22 18:17:52.6107
369	90% Cotton 10% Elastan	90-cotton-10-elastan	en	369	2023-09-22 18:17:52.634791	2023-09-22 18:17:52.634791
370	Form	form	en	370	2023-09-22 18:17:52.659447	2023-09-22 18:17:52.659447
371	Women's	women-s	en	371	2023-09-22 18:17:52.684442	2023-09-22 18:17:52.684442
372	Sweatshirts_runningsweatshirt_95.99	sweatshirts_runningsweatshirt_95-99	en	372	2023-09-22 18:17:52.707722	2023-09-22 18:17:52.707722
373	Sportswear	sportswear	en	373	2023-09-22 18:17:52.739695	2023-09-22 18:17:52.739695
374	Sportswear	sportswear	en	374	2023-09-22 18:17:52.768382	2023-09-22 18:17:52.768382
375	Jerseys	jerseys	en	375	2023-09-22 18:17:52.793242	2023-09-22 18:17:52.793242
376	Gamma	gamma	en	376	2023-09-22 18:17:52.81572	2023-09-22 18:17:52.81572
377	50% Cotton 50% Elastan	50-cotton-50-elastan	en	377	2023-09-22 18:17:52.837242	2023-09-22 18:17:52.837242
378	Lose	lose	en	378	2023-09-22 18:17:52.859633	2023-09-22 18:17:52.859633
379	Women's	women-s	en	379	2023-09-22 18:17:52.882599	2023-09-22 18:17:52.882599
380	Tops_sportcropptop_71.99	tops_sportcropptop_71-99	en	380	2023-09-22 18:17:52.904771	2023-09-22 18:17:52.904771
381	Sportswear	sportswear	en	381	2023-09-22 18:17:52.928869	2023-09-22 18:17:52.928869
382	Streetstyle	streetstyle	en	382	2023-09-22 18:17:52.954493	2023-09-22 18:17:52.954493
383	Conditioned	conditioned	en	383	2023-09-22 18:17:52.977851	2023-09-22 18:17:52.977851
384	Theta	theta	en	384	2023-09-22 18:17:53.006552	2023-09-22 18:17:53.006552
385	10% Cotton 90% Elastan	10-cotton-90-elastan	en	385	2023-09-22 18:17:53.035952	2023-09-22 18:17:53.035952
386	Lose	lose	en	386	2023-09-22 18:17:53.063189	2023-09-22 18:17:53.063189
387	Women's	women-s	en	387	2023-09-22 18:17:53.089017	2023-09-22 18:17:53.089017
388	Tops_sportsbra_76.99	tops_sportsbra_76-99	en	388	2023-09-22 18:17:53.114779	2023-09-22 18:17:53.114779
389	Sportswear	sportswear	en	389	2023-09-22 18:17:53.140944	2023-09-22 18:17:53.140944
390	Sportswear	sportswear	en	390	2023-09-22 18:17:53.165639	2023-09-22 18:17:53.165639
391	Conditioned	conditioned	en	391	2023-09-22 18:17:53.1879	2023-09-22 18:17:53.1879
392	Zeta	zeta	en	392	2023-09-22 18:17:53.210052	2023-09-22 18:17:53.210052
393	90% Cotton 10% Elastan	90-cotton-10-elastan	en	393	2023-09-22 18:17:53.229324	2023-09-22 18:17:53.229324
394	Lose	lose	en	394	2023-09-22 18:17:53.257155	2023-09-22 18:17:53.257155
395	Women's	women-s	en	395	2023-09-22 18:17:53.285257	2023-09-22 18:17:53.285257
396	Tops_sportsbramediumsupport_29.99	tops_sportsbramediumsupport_29-99	en	396	2023-09-22 18:17:53.313251	2023-09-22 18:17:53.313251
397	Sportswear	sportswear	en	397	2023-09-22 18:17:53.338248	2023-09-22 18:17:53.338248
398	Sportswear	sportswear	en	398	2023-09-22 18:17:53.363034	2023-09-22 18:17:53.363034
399	Jerseys	jerseys	en	399	2023-09-22 18:17:53.385347	2023-09-22 18:17:53.385347
400	Alpha	alpha	en	400	2023-09-22 18:17:53.407147	2023-09-22 18:17:53.407147
401	10% Cotton 90% Elastan	10-cotton-90-elastan	en	401	2023-09-22 18:17:53.429059	2023-09-22 18:17:53.429059
402	Form	form	en	402	2023-09-22 18:17:53.451095	2023-09-22 18:17:53.451095
403	Women's	women-s	en	403	2023-09-22 18:17:53.475162	2023-09-22 18:17:53.475162
404	Tops_lacedcroptop_95.99	tops_lacedcroptop_95-99	en	404	2023-09-22 18:17:53.500956	2023-09-22 18:17:53.500956
405	Sportswear	sportswear	en	405	2023-09-22 18:17:53.533829	2023-09-22 18:17:53.533829
406	Streetstyle	streetstyle	en	406	2023-09-22 18:17:53.570648	2023-09-22 18:17:53.570648
407	Resiliance	resiliance	en	407	2023-09-22 18:17:53.600462	2023-09-22 18:17:53.600462
408	Theta	theta	en	408	2023-09-22 18:17:53.630114	2023-09-22 18:17:53.630114
409	50% Cotton 50% Elastan	50-cotton-50-elastan	en	409	2023-09-22 18:17:53.659193	2023-09-22 18:17:53.659193
410	Lose	lose	en	410	2023-09-22 18:17:53.688655	2023-09-22 18:17:53.688655
411	Women's	women-s	en	411	2023-09-22 18:17:53.717739	2023-09-22 18:17:53.717739
412	Tops_longsleevescroptop_99.99	tops_longsleevescroptop_99-99	en	412	2023-09-22 18:17:53.748732	2023-09-22 18:17:53.748732
413	Sportswear	sportswear	en	413	2023-09-22 18:17:53.778709	2023-09-22 18:17:53.778709
414	Sportswear	sportswear	en	414	2023-09-22 18:17:53.806043	2023-09-22 18:17:53.806043
415	Resiliance	resiliance	en	415	2023-09-22 18:17:53.831045	2023-09-22 18:17:53.831045
416	Alpha	alpha	en	416	2023-09-22 18:17:53.855376	2023-09-22 18:17:53.855376
417	10% Cotton 90% Elastan	10-cotton-90-elastan	en	417	2023-09-22 18:17:53.877485	2023-09-22 18:17:53.877485
418	Lose	lose	en	418	2023-09-22 18:17:53.89894	2023-09-22 18:17:53.89894
419	Women's	women-s	en	419	2023-09-22 18:17:53.921664	2023-09-22 18:17:53.921664
420	Tops_oversizet-shirtwrappedonback_60.99	tops_oversizet-shirtwrappedonback_60-99	en	420	2023-09-22 18:17:53.944044	2023-09-22 18:17:53.944044
421	Sportswear	sportswear	en	421	2023-09-22 18:17:53.966979	2023-09-22 18:17:53.966979
422	Streetstyle	streetstyle	en	422	2023-09-22 18:17:53.990637	2023-09-22 18:17:53.990637
423	Wilson	wilson	en	423	2023-09-22 18:17:54.014866	2023-09-22 18:17:54.014866
424	Alpha	alpha	en	424	2023-09-22 18:17:54.039099	2023-09-22 18:17:54.039099
425	50% Cotton 50% Elastan	50-cotton-50-elastan	en	425	2023-09-22 18:17:54.065579	2023-09-22 18:17:54.065579
426	Form	form	en	426	2023-09-22 18:17:54.092667	2023-09-22 18:17:54.092667
427	Women's	women-s	en	427	2023-09-22 18:17:54.120395	2023-09-22 18:17:54.120395
428	Tops_longsleevesyogacroptop_85.99	tops_longsleevesyogacroptop_85-99	en	428	2023-09-22 18:17:54.144494	2023-09-22 18:17:54.144494
429	Sportswear	sportswear	en	429	2023-09-22 18:17:54.17058	2023-09-22 18:17:54.17058
430	Sportswear	sportswear	en	430	2023-09-22 18:17:54.195804	2023-09-22 18:17:54.195804
431	Wilson	wilson	en	431	2023-09-22 18:17:54.218812	2023-09-22 18:17:54.218812
432	Beta	beta	en	432	2023-09-22 18:17:54.241571	2023-09-22 18:17:54.241571
433	90% Cotton 10% Elastan	90-cotton-10-elastan	en	433	2023-09-22 18:17:54.265222	2023-09-22 18:17:54.265222
434	Form	form	en	434	2023-09-22 18:17:54.28687	2023-09-22 18:17:54.28687
435	Women's	women-s	en	435	2023-09-22 18:17:54.315555	2023-09-22 18:17:54.315555
436	Tops_sportsbralowsupport_19.99	tops_sportsbralowsupport_19-99	en	436	2023-09-22 18:17:54.344661	2023-09-22 18:17:54.344661
437	Women	women	en	437	2023-09-22 18:17:54.373818	2023-09-22 18:17:54.373818
438	Streetstyle	streetstyle	en	438	2023-09-22 18:17:54.401858	2023-09-22 18:17:54.401858
439	Wilson	wilson	en	439	2023-09-22 18:17:54.426961	2023-09-22 18:17:54.426961
440	Theta	theta	en	440	2023-09-22 18:17:54.451542	2023-09-22 18:17:54.451542
441	50% Cotton 50% Elastan	50-cotton-50-elastan	en	441	2023-09-22 18:17:54.478504	2023-09-22 18:17:54.478504
442	Form	form	en	442	2023-09-22 18:17:54.503517	2023-09-22 18:17:54.503517
443	Women's	women-s	en	443	2023-09-22 18:17:54.530097	2023-09-22 18:17:54.530097
444	JacketsandCoats_bomberjacket_26.99	jacketsandcoats_bomberjacket_26-99	en	444	2023-09-22 18:17:54.557899	2023-09-22 18:17:54.557899
445	Women	women	en	445	2023-09-22 18:17:54.591425	2023-09-22 18:17:54.591425
446	Jackets and Coats	jackets-and-coats	en	446	2023-09-22 18:17:54.622793	2023-09-22 18:17:54.622793
447	Conditioned	conditioned	en	447	2023-09-22 18:17:54.649749	2023-09-22 18:17:54.649749
448	Epsilon	epsilon	en	448	2023-09-22 18:17:54.674456	2023-09-22 18:17:54.674456
449	50% Cotton 50% Elastan	50-cotton-50-elastan	en	449	2023-09-22 18:17:54.698548	2023-09-22 18:17:54.698548
450	Form	form	en	450	2023-09-22 18:17:54.722979	2023-09-22 18:17:54.722979
451	Women's	women-s	en	451	2023-09-22 18:17:54.747907	2023-09-22 18:17:54.747907
452	JacketsandCoats_denimhoodedjacket_51.99	jacketsandcoats_denimhoodedjacket_51-99	en	452	2023-09-22 18:17:54.774851	2023-09-22 18:17:54.774851
453	Women	women	en	453	2023-09-22 18:17:54.799408	2023-09-22 18:17:54.799408
454	Jackets and Coats	jackets-and-coats	en	454	2023-09-22 18:17:54.827701	2023-09-22 18:17:54.827701
455	Conditioned	conditioned	en	455	2023-09-22 18:17:54.856607	2023-09-22 18:17:54.856607
456	Zeta	zeta	en	456	2023-09-22 18:17:54.885474	2023-09-22 18:17:54.885474
457	90% Cotton 10% Elastan	90-cotton-10-elastan	en	457	2023-09-22 18:17:54.913135	2023-09-22 18:17:54.913135
458	Form	form	en	458	2023-09-22 18:17:54.938223	2023-09-22 18:17:54.938223
459	Women's	women-s	en	459	2023-09-22 18:17:54.963366	2023-09-22 18:17:54.963366
460	JacketsandCoats_wool-blendcoatwithbelt_30.99	jacketsandcoats_wool-blendcoatwithbelt_30-99	en	460	2023-09-22 18:17:54.98883	2023-09-22 18:17:54.98883
461	Women	women	en	461	2023-09-22 18:17:55.015548	2023-09-22 18:17:55.015548
462	Jackets and Coats	jackets-and-coats	en	462	2023-09-22 18:17:55.041678	2023-09-22 18:17:55.041678
463	Wannabe	wannabe	en	463	2023-09-22 18:17:55.064335	2023-09-22 18:17:55.064335
464	Epsilon	epsilon	en	464	2023-09-22 18:17:55.087323	2023-09-22 18:17:55.087323
465	90% Cotton 10% Elastan	90-cotton-10-elastan	en	465	2023-09-22 18:17:55.115252	2023-09-22 18:17:55.115252
466	Form	form	en	466	2023-09-22 18:17:55.143087	2023-09-22 18:17:55.143087
467	Women's	women-s	en	467	2023-09-22 18:17:55.171815	2023-09-22 18:17:55.171815
468	JacketsandCoats_leatherbikerjacket_77.99	jacketsandcoats_leatherbikerjacket_77-99	en	468	2023-09-22 18:17:55.197479	2023-09-22 18:17:55.197479
469	Women	women	en	469	2023-09-22 18:17:55.224253	2023-09-22 18:17:55.224253
470	Jackets and Coats	jackets-and-coats	en	470	2023-09-22 18:17:55.249488	2023-09-22 18:17:55.249488
471	Wilson	wilson	en	471	2023-09-22 18:17:55.272248	2023-09-22 18:17:55.272248
472	Epsilon	epsilon	en	472	2023-09-22 18:17:55.296112	2023-09-22 18:17:55.296112
473	10% Cotton 90% Elastan	10-cotton-90-elastan	en	473	2023-09-22 18:17:55.319219	2023-09-22 18:17:55.319219
474	Form	form	en	474	2023-09-22 18:17:55.342078	2023-09-22 18:17:55.342078
475	Women's	women-s	en	475	2023-09-22 18:17:55.366178	2023-09-22 18:17:55.366178
476	JacketsandCoats_double-breastedjacket_70.99	jacketsandcoats_double-breastedjacket_70-99	en	476	2023-09-22 18:17:55.395947	2023-09-22 18:17:55.395947
477	Women	women	en	477	2023-09-22 18:17:55.426004	2023-09-22 18:17:55.426004
478	Streetstyle	streetstyle	en	478	2023-09-22 18:17:55.458011	2023-09-22 18:17:55.458011
479	Wilson	wilson	en	479	2023-09-22 18:17:55.483658	2023-09-22 18:17:55.483658
480	Zeta	zeta	en	480	2023-09-22 18:17:55.5101	2023-09-22 18:17:55.5101
481	50% Cotton 50% Elastan	50-cotton-50-elastan	en	481	2023-09-22 18:17:55.536537	2023-09-22 18:17:55.536537
482	Form	form	en	482	2023-09-22 18:17:55.561321	2023-09-22 18:17:55.561321
483	Women's	women-s	en	483	2023-09-22 18:17:55.586983	2023-09-22 18:17:55.586983
484	JacketsandCoats_loose-fittedjacket_10.99	jacketsandcoats_loose-fittedjacket_10-99	en	484	2023-09-22 18:17:55.611573	2023-09-22 18:17:55.611573
485	Women	women	en	485	2023-09-22 18:17:55.640106	2023-09-22 18:17:55.640106
486	Streetstyle	streetstyle	en	486	2023-09-22 18:17:55.672747	2023-09-22 18:17:55.672747
487	Conditioned	conditioned	en	487	2023-09-22 18:17:55.702278	2023-09-22 18:17:55.702278
488	Gamma	gamma	en	488	2023-09-22 18:17:55.729947	2023-09-22 18:17:55.729947
489	10% Cotton 90% Elastan	10-cotton-90-elastan	en	489	2023-09-22 18:17:55.755155	2023-09-22 18:17:55.755155
490	Lose	lose	en	490	2023-09-22 18:17:55.780169	2023-09-22 18:17:55.780169
491	Women's	women-s	en	491	2023-09-22 18:17:55.807479	2023-09-22 18:17:55.807479
492	JacketsandCoats_zippedjacket_42.99	jacketsandcoats_zippedjacket_42-99	en	492	2023-09-22 18:17:55.833338	2023-09-22 18:17:55.833338
493	Women	women	en	493	2023-09-22 18:17:55.860019	2023-09-22 18:17:55.860019
494	Streetstyle	streetstyle	en	494	2023-09-22 18:17:55.884432	2023-09-22 18:17:55.884432
495	Wilson	wilson	en	495	2023-09-22 18:17:55.91336	2023-09-22 18:17:55.91336
496	Beta	beta	en	496	2023-09-22 18:17:55.94291	2023-09-22 18:17:55.94291
497	10% Cotton 90% Elastan	10-cotton-90-elastan	en	497	2023-09-22 18:17:55.972852	2023-09-22 18:17:55.972852
498	Lose	lose	en	498	2023-09-22 18:17:55.998958	2023-09-22 18:17:55.998958
499	Women's	women-s	en	499	2023-09-22 18:17:56.026299	2023-09-22 18:17:56.026299
500	JacketsandCoats_downjacket_75.99	jacketsandcoats_downjacket_75-99	en	500	2023-09-22 18:17:56.052167	2023-09-22 18:17:56.052167
501	Women	women	en	501	2023-09-22 18:17:56.079898	2023-09-22 18:17:56.079898
502	Jackets and Coats	jackets-and-coats	en	502	2023-09-22 18:17:56.10731	2023-09-22 18:17:56.10731
503	Wannabe	wannabe	en	503	2023-09-22 18:17:56.131886	2023-09-22 18:17:56.131886
504	Epsilon	epsilon	en	504	2023-09-22 18:17:56.153328	2023-09-22 18:17:56.153328
505	10% Cotton 90% Elastan	10-cotton-90-elastan	en	505	2023-09-22 18:17:56.178059	2023-09-22 18:17:56.178059
506	Form	form	en	506	2023-09-22 18:17:56.208671	2023-09-22 18:17:56.208671
507	Women's	women-s	en	507	2023-09-22 18:17:56.23776	2023-09-22 18:17:56.23776
508	JacketsandCoats_longcoatwithbelt_40.99	jacketsandcoats_longcoatwithbelt_40-99	en	508	2023-09-22 18:17:56.267018	2023-09-22 18:17:56.267018
509	Women	women	en	509	2023-09-22 18:17:56.294957	2023-09-22 18:17:56.294957
510	Jackets and Coats	jackets-and-coats	en	510	2023-09-22 18:17:56.32357	2023-09-22 18:17:56.32357
511	Wannabe	wannabe	en	511	2023-09-22 18:17:56.348357	2023-09-22 18:17:56.348357
512	Gamma	gamma	en	512	2023-09-22 18:17:56.373982	2023-09-22 18:17:56.373982
513	90% Cotton 10% Elastan	90-cotton-10-elastan	en	513	2023-09-22 18:17:56.397941	2023-09-22 18:17:56.397941
514	Form	form	en	514	2023-09-22 18:17:56.421628	2023-09-22 18:17:56.421628
515	Women's	women-s	en	515	2023-09-22 18:17:56.443288	2023-09-22 18:17:56.443288
516	JacketsandCoats_asymmetriccoat_38.99	jacketsandcoats_asymmetriccoat_38-99	en	516	2023-09-22 18:17:56.4767	2023-09-22 18:17:56.4767
517	Women	women	en	517	2023-09-22 18:17:56.509168	2023-09-22 18:17:56.509168
518	Jackets and Coats	jackets-and-coats	en	518	2023-09-22 18:17:56.539484	2023-09-22 18:17:56.539484
519	Wilson	wilson	en	519	2023-09-22 18:17:56.563975	2023-09-22 18:17:56.563975
520	Zeta	zeta	en	520	2023-09-22 18:17:56.58786	2023-09-22 18:17:56.58786
521	10% Cotton 90% Elastan	10-cotton-90-elastan	en	521	2023-09-22 18:17:56.61137	2023-09-22 18:17:56.61137
522	Form	form	en	522	2023-09-22 18:17:56.634458	2023-09-22 18:17:56.634458
523	Women's	women-s	en	523	2023-09-22 18:17:56.659567	2023-09-22 18:17:56.659567
524	JacketsandCoats_longwool-blendcoatwithbelt_92.99	jacketsandcoats_longwool-blendcoatwithbelt_92-99	en	524	2023-09-22 18:17:56.683872	2023-09-22 18:17:56.683872
525	Women	women	en	525	2023-09-22 18:17:56.708027	2023-09-22 18:17:56.708027
526	Jackets and Coats	jackets-and-coats	en	526	2023-09-22 18:17:56.733313	2023-09-22 18:17:56.733313
527	Conditioned	conditioned	en	527	2023-09-22 18:17:56.757965	2023-09-22 18:17:56.757965
528	Theta	theta	en	528	2023-09-22 18:17:56.782974	2023-09-22 18:17:56.782974
529	50% Cotton 50% Elastan	50-cotton-50-elastan	en	529	2023-09-22 18:17:56.807837	2023-09-22 18:17:56.807837
530	Form	form	en	530	2023-09-22 18:17:56.829973	2023-09-22 18:17:56.829973
531	Women's	women-s	en	531	2023-09-22 18:17:56.853054	2023-09-22 18:17:56.853054
532	JacketsandCoats_coatwithpockets_15.99	jacketsandcoats_coatwithpockets_15-99	en	532	2023-09-22 18:17:56.875921	2023-09-22 18:17:56.875921
533	Women	women	en	533	2023-09-22 18:17:56.899783	2023-09-22 18:17:56.899783
534	Tops and T-shirts	tops-and-t-shirts	en	534	2023-09-22 18:17:56.92474	2023-09-22 18:17:56.92474
129	Wannabe	wannabe	en	129	2023-09-22 18:17:45.611722	2023-09-22 18:17:56.948208
535	Women	women	en	535	2023-09-22 18:17:57.080534	2023-09-22 18:17:57.080534
536	Streetstyle	streetstyle	en	536	2023-09-22 18:17:57.109439	2023-09-22 18:17:57.109439
122	Epsilon	epsilon	en	122	2023-09-22 18:17:45.407114	2023-09-22 18:17:57.163398
537	Women	women	en	537	2023-09-22 18:17:57.275191	2023-09-22 18:17:57.275191
538	Tops and T-shirts	tops-and-t-shirts	en	538	2023-09-22 18:17:57.304932	2023-09-22 18:17:57.304932
118	90% Cotton 10% Elastan	90-cotton-10-elastan	en	118	2023-09-22 18:17:45.299967	2023-09-22 18:17:57.38247
539	Women	women	en	539	2023-09-22 18:17:57.470598	2023-09-22 18:17:57.470598
540	Tops and T-shirts	tops-and-t-shirts	en	540	2023-09-22 18:17:57.501652	2023-09-22 18:17:57.501652
110	50% Cotton 50% Elastan	50-cotton-50-elastan	en	110	2023-09-22 18:17:45.101728	2023-09-22 18:17:57.587091
541	Women	women	en	541	2023-09-22 18:17:57.664502	2023-09-22 18:17:57.664502
542	Tops and T-shirts	tops-and-t-shirts	en	542	2023-09-22 18:17:57.689384	2023-09-22 18:17:57.689384
99	TopsandT-shirts_scrappycroptopwithtie_69.99	topsandt-shirts_scrappycroptopwithtie_69-99	en	99	2023-09-22 18:17:44.835563	2023-09-22 18:17:57.822606
543	Women	women	en	543	2023-09-22 18:17:57.851834	2023-09-22 18:17:57.851834
544	Streetstyle	streetstyle	en	544	2023-09-22 18:17:57.882635	2023-09-22 18:17:57.882635
91	TopsandT-shirts_pleatedsleevet-shirt_38.99	topsandt-shirts_pleatedsleevet-shirt_38-99	en	91	2023-09-22 18:17:44.611174	2023-09-22 18:17:58.027406
545	Women	women	en	545	2023-09-22 18:17:58.06573	2023-09-22 18:17:58.06573
546	Tops and T-shirts	tops-and-t-shirts	en	546	2023-09-22 18:17:58.091371	2023-09-22 18:17:58.091371
547	Women	women	en	547	2023-09-22 18:17:58.266766	2023-09-22 18:17:58.266766
548	Tops and T-shirts	tops-and-t-shirts	en	548	2023-09-22 18:17:58.299542	2023-09-22 18:17:58.299542
75	TopsandT-shirts_printedt-shirt_69.99	topsandt-shirts_printedt-shirt_69-99	en	75	2023-09-22 18:17:44.185266	2023-09-22 18:17:58.447173
549	Women	women	en	549	2023-09-22 18:17:58.476989	2023-09-22 18:17:58.476989
550	Tops and T-shirts	tops-and-t-shirts	en	550	2023-09-22 18:17:58.497947	2023-09-22 18:17:58.497947
551	Women	women	en	551	2023-09-22 18:17:58.668986	2023-09-22 18:17:58.668986
552	Sweaters	sweaters	en	552	2023-09-22 18:17:58.694886	2023-09-22 18:17:58.694886
553	Wilson	wilson	en	553	2023-09-22 18:17:58.717786	2023-09-22 18:17:58.717786
554	Beta	beta	en	554	2023-09-22 18:17:58.741388	2023-09-22 18:17:58.741388
555	90% Cotton 10% Elastan	90-cotton-10-elastan	en	555	2023-09-22 18:17:58.762231	2023-09-22 18:17:58.762231
556	Form	form	en	556	2023-09-22 18:17:58.789944	2023-09-22 18:17:58.789944
557	Women's	women-s	en	557	2023-09-22 18:17:58.819844	2023-09-22 18:17:58.819844
558	Sweaters_croppedfittedsweater_42.99	sweaters_croppedfittedsweater_42-99	en	558	2023-09-22 18:17:58.850021	2023-09-22 18:17:58.850021
559	Women	women	en	559	2023-09-22 18:17:58.880045	2023-09-22 18:17:58.880045
560	Sweaters	sweaters	en	560	2023-09-22 18:17:58.907972	2023-09-22 18:17:58.907972
561	Resiliance	resiliance	en	561	2023-09-22 18:17:58.933149	2023-09-22 18:17:58.933149
562	Zeta	zeta	en	562	2023-09-22 18:17:58.958537	2023-09-22 18:17:58.958537
563	50% Cotton 50% Elastan	50-cotton-50-elastan	en	563	2023-09-22 18:17:58.98426	2023-09-22 18:17:58.98426
564	Lose	lose	en	564	2023-09-22 18:17:59.008257	2023-09-22 18:17:59.008257
565	Women's	women-s	en	565	2023-09-22 18:17:59.033824	2023-09-22 18:17:59.033824
566	Sweaters_knittedv-necksweater_29.99	sweaters_knittedv-necksweater_29-99	en	566	2023-09-22 18:17:59.058072	2023-09-22 18:17:59.058072
567	Women	women	en	567	2023-09-22 18:17:59.091233	2023-09-22 18:17:59.091233
568	Sweaters	sweaters	en	568	2023-09-22 18:17:59.125417	2023-09-22 18:17:59.125417
569	Conditioned	conditioned	en	569	2023-09-22 18:17:59.155363	2023-09-22 18:17:59.155363
570	Zeta	zeta	en	570	2023-09-22 18:17:59.180947	2023-09-22 18:17:59.180947
571	50% Cotton 50% Elastan	50-cotton-50-elastan	en	571	2023-09-22 18:17:59.207355	2023-09-22 18:17:59.207355
572	Form	form	en	572	2023-09-22 18:17:59.232477	2023-09-22 18:17:59.232477
573	Women's	women-s	en	573	2023-09-22 18:17:59.260265	2023-09-22 18:17:59.260265
574	Sweaters_knittedhighnecksweater_82.99	sweaters_knittedhighnecksweater_82-99	en	574	2023-09-22 18:17:59.288698	2023-09-22 18:17:59.288698
575	Women	women	en	575	2023-09-22 18:17:59.315884	2023-09-22 18:17:59.315884
576	Streetstyle	streetstyle	en	576	2023-09-22 18:17:59.340925	2023-09-22 18:17:59.340925
577	Resiliance	resiliance	en	577	2023-09-22 18:17:59.373787	2023-09-22 18:17:59.373787
578	Beta	beta	en	578	2023-09-22 18:17:59.405613	2023-09-22 18:17:59.405613
579	90% Cotton 10% Elastan	90-cotton-10-elastan	en	579	2023-09-22 18:17:59.435442	2023-09-22 18:17:59.435442
580	Form	form	en	580	2023-09-22 18:17:59.461426	2023-09-22 18:17:59.461426
581	Women's	women-s	en	581	2023-09-22 18:17:59.490285	2023-09-22 18:17:59.490285
582	Sweaters_oversizedsweatshirt_19.99	sweaters_oversizedsweatshirt_19-99	en	582	2023-09-22 18:17:59.520018	2023-09-22 18:17:59.520018
583	Women	women	en	583	2023-09-22 18:17:59.54995	2023-09-22 18:17:59.54995
584	Sweaters	sweaters	en	584	2023-09-22 18:17:59.576349	2023-09-22 18:17:59.576349
585	Wannabe	wannabe	en	585	2023-09-22 18:17:59.599949	2023-09-22 18:17:59.599949
586	Delta	delta	en	586	2023-09-22 18:17:59.620294	2023-09-22 18:17:59.620294
587	50% Cotton 50% Elastan	50-cotton-50-elastan	en	587	2023-09-22 18:17:59.648753	2023-09-22 18:17:59.648753
588	Form	form	en	588	2023-09-22 18:17:59.676603	2023-09-22 18:17:59.676603
589	Women's	women-s	en	589	2023-09-22 18:17:59.705646	2023-09-22 18:17:59.705646
590	Sweaters_asymmetricsweaterwithwidesleeves_68.99	sweaters_asymmetricsweaterwithwidesleeves_68-99	en	590	2023-09-22 18:17:59.732202	2023-09-22 18:17:59.732202
591	Women	women	en	591	2023-09-22 18:17:59.759506	2023-09-22 18:17:59.759506
592	Shirts and Blouses	shirts-and-blouses	en	592	2023-09-22 18:17:59.785683	2023-09-22 18:17:59.785683
593	Resiliance	resiliance	en	593	2023-09-22 18:17:59.811015	2023-09-22 18:17:59.811015
594	Alpha	alpha	en	594	2023-09-22 18:17:59.83483	2023-09-22 18:17:59.83483
595	90% Cotton 10% Elastan	90-cotton-10-elastan	en	595	2023-09-22 18:17:59.859602	2023-09-22 18:17:59.859602
596	Lose	lose	en	596	2023-09-22 18:17:59.882127	2023-09-22 18:17:59.882127
597	Women's	women-s	en	597	2023-09-22 18:17:59.905864	2023-09-22 18:17:59.905864
598	ShirtsandBlouses_v-neckshirt_48.99	shirtsandblouses_v-neckshirt_48-99	en	598	2023-09-22 18:17:59.938446	2023-09-22 18:17:59.938446
599	Women	women	en	599	2023-09-22 18:17:59.969826	2023-09-22 18:17:59.969826
600	Shirts and Blouses	shirts-and-blouses	en	600	2023-09-22 18:18:00.00089	2023-09-22 18:18:00.00089
601	Jerseys	jerseys	en	601	2023-09-22 18:18:00.025419	2023-09-22 18:18:00.025419
602	Theta	theta	en	602	2023-09-22 18:18:00.050676	2023-09-22 18:18:00.050676
603	90% Cotton 10% Elastan	90-cotton-10-elastan	en	603	2023-09-22 18:18:00.077525	2023-09-22 18:18:00.077525
604	Lose	lose	en	604	2023-09-22 18:18:00.103248	2023-09-22 18:18:00.103248
605	Women's	women-s	en	605	2023-09-22 18:18:00.127608	2023-09-22 18:18:00.127608
606	ShirtsandBlouses_semi-sheershirtwithpockets_25.99	shirtsandblouses_semi-sheershirtwithpockets_25-99	en	606	2023-09-22 18:18:00.151521	2023-09-22 18:18:00.151521
607	Women	women	en	607	2023-09-22 18:18:00.173237	2023-09-22 18:18:00.173237
608	Streetstyle	streetstyle	en	608	2023-09-22 18:18:00.202751	2023-09-22 18:18:00.202751
609	Wilson	wilson	en	609	2023-09-22 18:18:00.230086	2023-09-22 18:18:00.230086
610	Beta	beta	en	610	2023-09-22 18:18:00.257783	2023-09-22 18:18:00.257783
611	10% Cotton 90% Elastan	10-cotton-90-elastan	en	611	2023-09-22 18:18:00.281812	2023-09-22 18:18:00.281812
612	Form	form	en	612	2023-09-22 18:18:00.306784	2023-09-22 18:18:00.306784
613	Women's	women-s	en	613	2023-09-22 18:18:00.331947	2023-09-22 18:18:00.331947
701	Women's	women-s	en	701	2023-09-22 18:18:02.741684	2023-09-22 18:18:02.741684
614	ShirtsandBlouses_floralshirt_14.99	shirtsandblouses_floralshirt_14-99	en	614	2023-09-22 18:18:00.356497	2023-09-22 18:18:00.356497
615	Women	women	en	615	2023-09-22 18:18:00.382482	2023-09-22 18:18:00.382482
616	Streetstyle	streetstyle	en	616	2023-09-22 18:18:00.40736	2023-09-22 18:18:00.40736
617	Wannabe	wannabe	en	617	2023-09-22 18:18:00.428123	2023-09-22 18:18:00.428123
618	Alpha	alpha	en	618	2023-09-22 18:18:00.456535	2023-09-22 18:18:00.456535
619	50% Cotton 50% Elastan	50-cotton-50-elastan	en	619	2023-09-22 18:18:00.485498	2023-09-22 18:18:00.485498
620	Form	form	en	620	2023-09-22 18:18:00.513332	2023-09-22 18:18:00.513332
621	Women's	women-s	en	621	2023-09-22 18:18:00.538934	2023-09-22 18:18:00.538934
622	ShirtsandBlouses_elegantblousewithchocker_23.99	shirtsandblouses_elegantblousewithchocker_23-99	en	622	2023-09-22 18:18:00.564546	2023-09-22 18:18:00.564546
623	Women	women	en	623	2023-09-22 18:18:00.590988	2023-09-22 18:18:00.590988
624	Shirts and Blouses	shirts-and-blouses	en	624	2023-09-22 18:18:00.614712	2023-09-22 18:18:00.614712
625	Resiliance	resiliance	en	625	2023-09-22 18:18:00.637518	2023-09-22 18:18:00.637518
626	Alpha	alpha	en	626	2023-09-22 18:18:00.659132	2023-09-22 18:18:00.659132
627	10% Cotton 90% Elastan	10-cotton-90-elastan	en	627	2023-09-22 18:18:00.67885	2023-09-22 18:18:00.67885
628	Form	form	en	628	2023-09-22 18:18:00.702436	2023-09-22 18:18:00.702436
629	Women's	women-s	en	629	2023-09-22 18:18:00.728287	2023-09-22 18:18:00.728287
630	ShirtsandBlouses_blousewithwideflouncedsleeve_27.99	shirtsandblouses_blousewithwideflouncedsleeve_27-99	en	630	2023-09-22 18:18:00.754878	2023-09-22 18:18:00.754878
631	Women	women	en	631	2023-09-22 18:18:00.781484	2023-09-22 18:18:00.781484
632	Shirts and Blouses	shirts-and-blouses	en	632	2023-09-22 18:18:00.813026	2023-09-22 18:18:00.813026
633	Conditioned	conditioned	en	633	2023-09-22 18:18:00.843377	2023-09-22 18:18:00.843377
634	Alpha	alpha	en	634	2023-09-22 18:18:00.87211	2023-09-22 18:18:00.87211
635	10% Cotton 90% Elastan	10-cotton-90-elastan	en	635	2023-09-22 18:18:00.900062	2023-09-22 18:18:00.900062
636	Form	form	en	636	2023-09-22 18:18:00.928024	2023-09-22 18:18:00.928024
637	Women's	women-s	en	637	2023-09-22 18:18:00.954975	2023-09-22 18:18:00.954975
638	ShirtsandBlouses_pleatedsleevev-neckshirt_60.99	shirtsandblouses_pleatedsleevev-neckshirt_60-99	en	638	2023-09-22 18:18:00.989599	2023-09-22 18:18:00.989599
639	Women	women	en	639	2023-09-22 18:18:01.024437	2023-09-22 18:18:01.024437
640	Streetstyle	streetstyle	en	640	2023-09-22 18:18:01.057555	2023-09-22 18:18:01.057555
641	Resiliance	resiliance	en	641	2023-09-22 18:18:01.08569	2023-09-22 18:18:01.08569
642	Zeta	zeta	en	642	2023-09-22 18:18:01.113188	2023-09-22 18:18:01.113188
643	90% Cotton 10% Elastan	90-cotton-10-elastan	en	643	2023-09-22 18:18:01.140455	2023-09-22 18:18:01.140455
644	Form	form	en	644	2023-09-22 18:18:01.166779	2023-09-22 18:18:01.166779
645	Women's	women-s	en	645	2023-09-22 18:18:01.19512	2023-09-22 18:18:01.19512
646	ShirtsandBlouses_printedwrappedblouse_25.99	shirtsandblouses_printedwrappedblouse_25-99	en	646	2023-09-22 18:18:01.221054	2023-09-22 18:18:01.221054
647	Women	women	en	647	2023-09-22 18:18:01.249071	2023-09-22 18:18:01.249071
648	Shirts and Blouses	shirts-and-blouses	en	648	2023-09-22 18:18:01.279663	2023-09-22 18:18:01.279663
649	Resiliance	resiliance	en	649	2023-09-22 18:18:01.30797	2023-09-22 18:18:01.30797
650	Zeta	zeta	en	650	2023-09-22 18:18:01.338987	2023-09-22 18:18:01.338987
651	10% Cotton 90% Elastan	10-cotton-90-elastan	en	651	2023-09-22 18:18:01.363782	2023-09-22 18:18:01.363782
652	Form	form	en	652	2023-09-22 18:18:01.389008	2023-09-22 18:18:01.389008
653	Women's	women-s	en	653	2023-09-22 18:18:01.414705	2023-09-22 18:18:01.414705
654	ShirtsandBlouses_stripedshirt_81.99	shirtsandblouses_stripedshirt_81-99	en	654	2023-09-22 18:18:01.441851	2023-09-22 18:18:01.441851
655	Women	women	en	655	2023-09-22 18:18:01.468712	2023-09-22 18:18:01.468712
656	Dresses	dresses	en	656	2023-09-22 18:18:01.496522	2023-09-22 18:18:01.496522
657	Wannabe	wannabe	en	657	2023-09-22 18:18:01.518938	2023-09-22 18:18:01.518938
658	Alpha	alpha	en	658	2023-09-22 18:18:01.546783	2023-09-22 18:18:01.546783
659	50% Cotton 50% Elastan	50-cotton-50-elastan	en	659	2023-09-22 18:18:01.576803	2023-09-22 18:18:01.576803
660	Form	form	en	660	2023-09-22 18:18:01.605101	2023-09-22 18:18:01.605101
661	Women's	women-s	en	661	2023-09-22 18:18:01.632647	2023-09-22 18:18:01.632647
662	Dresses_slitmaxidress_41.99	dresses_slitmaxidress_41-99	en	662	2023-09-22 18:18:01.659118	2023-09-22 18:18:01.659118
663	Women	women	en	663	2023-09-22 18:18:01.687895	2023-09-22 18:18:01.687895
664	Dresses	dresses	en	664	2023-09-22 18:18:01.715123	2023-09-22 18:18:01.715123
665	Wannabe	wannabe	en	665	2023-09-22 18:18:01.741416	2023-09-22 18:18:01.741416
666	Delta	delta	en	666	2023-09-22 18:18:01.766747	2023-09-22 18:18:01.766747
667	10% Cotton 90% Elastan	10-cotton-90-elastan	en	667	2023-09-22 18:18:01.789627	2023-09-22 18:18:01.789627
668	Form	form	en	668	2023-09-22 18:18:01.811198	2023-09-22 18:18:01.811198
669	Women's	women-s	en	669	2023-09-22 18:18:01.845084	2023-09-22 18:18:01.845084
670	Dresses_flounceddress_35.99	dresses_flounceddress_35-99	en	670	2023-09-22 18:18:01.877452	2023-09-22 18:18:01.877452
671	Women	women	en	671	2023-09-22 18:18:01.9079	2023-09-22 18:18:01.9079
672	Streetstyle	streetstyle	en	672	2023-09-22 18:18:01.936086	2023-09-22 18:18:01.936086
673	Conditioned	conditioned	en	673	2023-09-22 18:18:01.962756	2023-09-22 18:18:01.962756
674	Beta	beta	en	674	2023-09-22 18:18:01.989683	2023-09-22 18:18:01.989683
675	50% Cotton 50% Elastan	50-cotton-50-elastan	en	675	2023-09-22 18:18:02.015283	2023-09-22 18:18:02.015283
676	Form	form	en	676	2023-09-22 18:18:02.041979	2023-09-22 18:18:02.041979
677	Women's	women-s	en	677	2023-09-22 18:18:02.068717	2023-09-22 18:18:02.068717
678	Dresses_v-neckfloraldress_54.99	dresses_v-neckfloraldress_54-99	en	678	2023-09-22 18:18:02.096038	2023-09-22 18:18:02.096038
679	Women	women	en	679	2023-09-22 18:18:02.129758	2023-09-22 18:18:02.129758
680	Streetstyle	streetstyle	en	680	2023-09-22 18:18:02.162148	2023-09-22 18:18:02.162148
681	Conditioned	conditioned	en	681	2023-09-22 18:18:02.192051	2023-09-22 18:18:02.192051
682	Alpha	alpha	en	682	2023-09-22 18:18:02.218953	2023-09-22 18:18:02.218953
683	50% Cotton 50% Elastan	50-cotton-50-elastan	en	683	2023-09-22 18:18:02.245748	2023-09-22 18:18:02.245748
684	Form	form	en	684	2023-09-22 18:18:02.271869	2023-09-22 18:18:02.271869
685	Women's	women-s	en	685	2023-09-22 18:18:02.301114	2023-09-22 18:18:02.301114
686	Dresses_dresswithbelt_82.99	dresses_dresswithbelt_82-99	en	686	2023-09-22 18:18:02.327945	2023-09-22 18:18:02.327945
687	Women	women	en	687	2023-09-22 18:18:02.353764	2023-09-22 18:18:02.353764
688	Dresses	dresses	en	688	2023-09-22 18:18:02.379357	2023-09-22 18:18:02.379357
689	Wilson	wilson	en	689	2023-09-22 18:18:02.407661	2023-09-22 18:18:02.407661
690	Epsilon	epsilon	en	690	2023-09-22 18:18:02.436275	2023-09-22 18:18:02.436275
691	90% Cotton 10% Elastan	90-cotton-10-elastan	en	691	2023-09-22 18:18:02.464674	2023-09-22 18:18:02.464674
692	Form	form	en	692	2023-09-22 18:18:02.500385	2023-09-22 18:18:02.500385
693	Women's	women-s	en	693	2023-09-22 18:18:02.525956	2023-09-22 18:18:02.525956
694	Dresses_printeddress_54.99	dresses_printeddress_54-99	en	694	2023-09-22 18:18:02.551922	2023-09-22 18:18:02.551922
695	Women	women	en	695	2023-09-22 18:18:02.578652	2023-09-22 18:18:02.578652
696	Dresses	dresses	en	696	2023-09-22 18:18:02.607904	2023-09-22 18:18:02.607904
697	Conditioned	conditioned	en	697	2023-09-22 18:18:02.632104	2023-09-22 18:18:02.632104
698	Beta	beta	en	698	2023-09-22 18:18:02.655121	2023-09-22 18:18:02.655121
699	90% Cotton 10% Elastan	90-cotton-10-elastan	en	699	2023-09-22 18:18:02.683828	2023-09-22 18:18:02.683828
700	Form	form	en	700	2023-09-22 18:18:02.711807	2023-09-22 18:18:02.711807
702	Dresses_stripedshirtdress_18.99	dresses_stripedshirtdress_18-99	en	702	2023-09-22 18:18:02.769548	2023-09-22 18:18:02.769548
703	Women	women	en	703	2023-09-22 18:18:02.795068	2023-09-22 18:18:02.795068
704	Streetstyle	streetstyle	en	704	2023-09-22 18:18:02.824101	2023-09-22 18:18:02.824101
705	Resiliance	resiliance	en	705	2023-09-22 18:18:02.850342	2023-09-22 18:18:02.850342
706	Theta	theta	en	706	2023-09-22 18:18:02.877057	2023-09-22 18:18:02.877057
707	50% Cotton 50% Elastan	50-cotton-50-elastan	en	707	2023-09-22 18:18:02.902279	2023-09-22 18:18:02.902279
708	Lose	lose	en	708	2023-09-22 18:18:02.924656	2023-09-22 18:18:02.924656
709	Women's	women-s	en	709	2023-09-22 18:18:02.954402	2023-09-22 18:18:02.954402
710	Dresses_longsleeveknitteddress_89.99	dresses_longsleeveknitteddress_89-99	en	710	2023-09-22 18:18:02.985872	2023-09-22 18:18:02.985872
711	Women	women	en	711	2023-09-22 18:18:03.019178	2023-09-22 18:18:03.019178
712	Streetstyle	streetstyle	en	712	2023-09-22 18:18:03.04682	2023-09-22 18:18:03.04682
713	Conditioned	conditioned	en	713	2023-09-22 18:18:03.072486	2023-09-22 18:18:03.072486
714	Theta	theta	en	714	2023-09-22 18:18:03.09856	2023-09-22 18:18:03.09856
715	10% Cotton 90% Elastan	10-cotton-90-elastan	en	715	2023-09-22 18:18:03.124838	2023-09-22 18:18:03.124838
716	Lose	lose	en	716	2023-09-22 18:18:03.149646	2023-09-22 18:18:03.149646
717	Women's	women-s	en	717	2023-09-22 18:18:03.174779	2023-09-22 18:18:03.174779
718	Dresses_elegantflareddress_20.99	dresses_elegantflareddress_20-99	en	718	2023-09-22 18:18:03.197364	2023-09-22 18:18:03.197364
719	Women	women	en	719	2023-09-22 18:18:03.22547	2023-09-22 18:18:03.22547
720	Dresses	dresses	en	720	2023-09-22 18:18:03.25704	2023-09-22 18:18:03.25704
721	Wannabe	wannabe	en	721	2023-09-22 18:18:03.287143	2023-09-22 18:18:03.287143
722	Epsilon	epsilon	en	722	2023-09-22 18:18:03.345088	2023-09-22 18:18:03.345088
723	50% Cotton 50% Elastan	50-cotton-50-elastan	en	723	2023-09-22 18:18:03.373111	2023-09-22 18:18:03.373111
724	Lose	lose	en	724	2023-09-22 18:18:03.402262	2023-09-22 18:18:03.402262
725	Women's	women-s	en	725	2023-09-22 18:18:03.429502	2023-09-22 18:18:03.429502
726	Dresses_flareddress_16.99	dresses_flareddress_16-99	en	726	2023-09-22 18:18:03.455554	2023-09-22 18:18:03.455554
727	Women	women	en	727	2023-09-22 18:18:03.482712	2023-09-22 18:18:03.482712
728	Streetstyle	streetstyle	en	728	2023-09-22 18:18:03.511049	2023-09-22 18:18:03.511049
729	Wannabe	wannabe	en	729	2023-09-22 18:18:03.541508	2023-09-22 18:18:03.541508
730	Gamma	gamma	en	730	2023-09-22 18:18:03.572036	2023-09-22 18:18:03.572036
731	10% Cotton 90% Elastan	10-cotton-90-elastan	en	731	2023-09-22 18:18:03.600494	2023-09-22 18:18:03.600494
732	Lose	lose	en	732	2023-09-22 18:18:03.627748	2023-09-22 18:18:03.627748
733	Women's	women-s	en	733	2023-09-22 18:18:03.655578	2023-09-22 18:18:03.655578
734	Dresses_v-neckfloralmaxidress_23.99	dresses_v-neckfloralmaxidress_23-99	en	734	2023-09-22 18:18:03.682865	2023-09-22 18:18:03.682865
735	Women	women	en	735	2023-09-22 18:18:03.710536	2023-09-22 18:18:03.710536
736	Dresses	dresses	en	736	2023-09-22 18:18:03.736696	2023-09-22 18:18:03.736696
737	Wilson	wilson	en	737	2023-09-22 18:18:03.758458	2023-09-22 18:18:03.758458
738	Epsilon	epsilon	en	738	2023-09-22 18:18:03.786494	2023-09-22 18:18:03.786494
739	90% Cotton 10% Elastan	90-cotton-10-elastan	en	739	2023-09-22 18:18:03.816176	2023-09-22 18:18:03.816176
740	Form	form	en	740	2023-09-22 18:18:03.845955	2023-09-22 18:18:03.845955
741	Women's	women-s	en	741	2023-09-22 18:18:03.87407	2023-09-22 18:18:03.87407
742	Dresses_floralwrapdress_51.99	dresses_floralwrapdress_51-99	en	742	2023-09-22 18:18:03.900812	2023-09-22 18:18:03.900812
743	Women	women	en	743	2023-09-22 18:18:03.928587	2023-09-22 18:18:03.928587
744	Skirts	skirts	en	744	2023-09-22 18:18:03.955845	2023-09-22 18:18:03.955845
745	Wilson	wilson	en	745	2023-09-22 18:18:03.981442	2023-09-22 18:18:03.981442
746	Epsilon	epsilon	en	746	2023-09-22 18:18:04.005792	2023-09-22 18:18:04.005792
747	10% Cotton 90% Elastan	10-cotton-90-elastan	en	747	2023-09-22 18:18:04.029278	2023-09-22 18:18:04.029278
748	Lose	lose	en	748	2023-09-22 18:18:04.058575	2023-09-22 18:18:04.058575
749	Women's	women-s	en	749	2023-09-22 18:18:04.089376	2023-09-22 18:18:04.089376
750	Skirts_floralflaredskirt_62.99	skirts_floralflaredskirt_62-99	en	750	2023-09-22 18:18:04.120919	2023-09-22 18:18:04.120919
751	Women	women	en	751	2023-09-22 18:18:04.151745	2023-09-22 18:18:04.151745
752	Skirts	skirts	en	752	2023-09-22 18:18:04.179207	2023-09-22 18:18:04.179207
753	Conditioned	conditioned	en	753	2023-09-22 18:18:04.202788	2023-09-22 18:18:04.202788
754	Epsilon	epsilon	en	754	2023-09-22 18:18:04.227313	2023-09-22 18:18:04.227313
755	90% Cotton 10% Elastan	90-cotton-10-elastan	en	755	2023-09-22 18:18:04.250824	2023-09-22 18:18:04.250824
756	Form	form	en	756	2023-09-22 18:18:04.273313	2023-09-22 18:18:04.273313
757	Women's	women-s	en	757	2023-09-22 18:18:04.294242	2023-09-22 18:18:04.294242
758	Skirts_skaterskirt_81.99	skirts_skaterskirt_81-99	en	758	2023-09-22 18:18:04.322147	2023-09-22 18:18:04.322147
759	Women	women	en	759	2023-09-22 18:18:04.352694	2023-09-22 18:18:04.352694
760	Skirts	skirts	en	760	2023-09-22 18:18:04.383359	2023-09-22 18:18:04.383359
761	Resiliance	resiliance	en	761	2023-09-22 18:18:04.409418	2023-09-22 18:18:04.409418
762	Theta	theta	en	762	2023-09-22 18:18:04.434743	2023-09-22 18:18:04.434743
763	90% Cotton 10% Elastan	90-cotton-10-elastan	en	763	2023-09-22 18:18:04.460264	2023-09-22 18:18:04.460264
764	Lose	lose	en	764	2023-09-22 18:18:04.486746	2023-09-22 18:18:04.486746
765	Women's	women-s	en	765	2023-09-22 18:18:04.514301	2023-09-22 18:18:04.514301
766	Skirts_a-linesuedeskirt_77.99	skirts_a-linesuedeskirt_77-99	en	766	2023-09-22 18:18:04.541553	2023-09-22 18:18:04.541553
767	Men	men	en	767	2023-09-22 18:18:04.565097	2023-09-22 18:18:04.565097
768	Jackets and Coats	jackets-and-coats	en	768	2023-09-22 18:18:04.599473	2023-09-22 18:18:04.599473
769	Resiliance	resiliance	en	769	2023-09-22 18:18:04.631289	2023-09-22 18:18:04.631289
770	Gamma	gamma	en	770	2023-09-22 18:18:04.663963	2023-09-22 18:18:04.663963
771	50% Cotton 50% Elastan	50-cotton-50-elastan	en	771	2023-09-22 18:18:04.693861	2023-09-22 18:18:04.693861
772	Form	form	en	772	2023-09-22 18:18:04.723494	2023-09-22 18:18:04.723494
773	Men's	men-s	en	773	2023-09-22 18:18:04.753328	2023-09-22 18:18:04.753328
774	JacketsandCoats_jacketwithliner_31.99	jacketsandcoats_jacketwithliner_31-99	en	774	2023-09-22 18:18:04.784018	2023-09-22 18:18:04.784018
775	Men	men	en	775	2023-09-22 18:18:04.812613	2023-09-22 18:18:04.812613
776	Jackets and Coats	jackets-and-coats	en	776	2023-09-22 18:18:04.838368	2023-09-22 18:18:04.838368
777	Jerseys	jerseys	en	777	2023-09-22 18:18:04.872147	2023-09-22 18:18:04.872147
778	Gamma	gamma	en	778	2023-09-22 18:18:04.904425	2023-09-22 18:18:04.904425
779	50% Cotton 50% Elastan	50-cotton-50-elastan	en	779	2023-09-22 18:18:04.937141	2023-09-22 18:18:04.937141
780	Form	form	en	780	2023-09-22 18:18:04.963898	2023-09-22 18:18:04.963898
781	Men's	men-s	en	781	2023-09-22 18:18:04.992889	2023-09-22 18:18:04.992889
782	JacketsandCoats_wool-blendcoat_11.99	jacketsandcoats_wool-blendcoat_11-99	en	782	2023-09-22 18:18:05.022118	2023-09-22 18:18:05.022118
783	Men	men	en	783	2023-09-22 18:18:05.052422	2023-09-22 18:18:05.052422
784	Jackets and Coats	jackets-and-coats	en	784	2023-09-22 18:18:05.079826	2023-09-22 18:18:05.079826
785	Resiliance	resiliance	en	785	2023-09-22 18:18:05.103384	2023-09-22 18:18:05.103384
786	Epsilon	epsilon	en	786	2023-09-22 18:18:05.130967	2023-09-22 18:18:05.130967
787	50% Cotton 50% Elastan	50-cotton-50-elastan	en	787	2023-09-22 18:18:05.159635	2023-09-22 18:18:05.159635
788	Form	form	en	788	2023-09-22 18:18:05.188231	2023-09-22 18:18:05.188231
789	Men's	men-s	en	789	2023-09-22 18:18:05.216369	2023-09-22 18:18:05.216369
790	JacketsandCoats_downjacketwithhood_27.99	jacketsandcoats_downjacketwithhood_27-99	en	790	2023-09-22 18:18:05.242685	2023-09-22 18:18:05.242685
791	Men	men	en	791	2023-09-22 18:18:05.272282	2023-09-22 18:18:05.272282
792	Jackets and Coats	jackets-and-coats	en	792	2023-09-22 18:18:05.299978	2023-09-22 18:18:05.299978
793	Wilson	wilson	en	793	2023-09-22 18:18:05.325788	2023-09-22 18:18:05.325788
794	Epsilon	epsilon	en	794	2023-09-22 18:18:05.351788	2023-09-22 18:18:05.351788
795	90% Cotton 10% Elastan	90-cotton-10-elastan	en	795	2023-09-22 18:18:05.374683	2023-09-22 18:18:05.374683
796	Lose	lose	en	796	2023-09-22 18:18:05.397776	2023-09-22 18:18:05.397776
797	Men's	men-s	en	797	2023-09-22 18:18:05.430234	2023-09-22 18:18:05.430234
798	JacketsandCoats_denimjacket_24.99	jacketsandcoats_denimjacket_24-99	en	798	2023-09-22 18:18:05.461257	2023-09-22 18:18:05.461257
799	Men	men	en	799	2023-09-22 18:18:05.492794	2023-09-22 18:18:05.492794
800	Streetstyle	streetstyle	en	800	2023-09-22 18:18:05.525665	2023-09-22 18:18:05.525665
801	Wannabe	wannabe	en	801	2023-09-22 18:18:05.556846	2023-09-22 18:18:05.556846
802	Delta	delta	en	802	2023-09-22 18:18:05.585321	2023-09-22 18:18:05.585321
803	90% Cotton 10% Elastan	90-cotton-10-elastan	en	803	2023-09-22 18:18:05.614659	2023-09-22 18:18:05.614659
804	Form	form	en	804	2023-09-22 18:18:05.64144	2023-09-22 18:18:05.64144
805	Men's	men-s	en	805	2023-09-22 18:18:05.669936	2023-09-22 18:18:05.669936
806	JacketsandCoats_anorakwithhood_39.99	jacketsandcoats_anorakwithhood_39-99	en	806	2023-09-22 18:18:05.70587	2023-09-22 18:18:05.70587
807	Men	men	en	807	2023-09-22 18:18:05.744566	2023-09-22 18:18:05.744566
808	Jackets and Coats	jackets-and-coats	en	808	2023-09-22 18:18:05.776395	2023-09-22 18:18:05.776395
809	Resiliance	resiliance	en	809	2023-09-22 18:18:05.805337	2023-09-22 18:18:05.805337
810	Theta	theta	en	810	2023-09-22 18:18:05.831783	2023-09-22 18:18:05.831783
811	50% Cotton 50% Elastan	50-cotton-50-elastan	en	811	2023-09-22 18:18:05.859471	2023-09-22 18:18:05.859471
812	Form	form	en	812	2023-09-22 18:18:05.886825	2023-09-22 18:18:05.886825
813	Men's	men-s	en	813	2023-09-22 18:18:05.913696	2023-09-22 18:18:05.913696
814	JacketsandCoats_hoodedjacket_14.99	jacketsandcoats_hoodedjacket_14-99	en	814	2023-09-22 18:18:05.941131	2023-09-22 18:18:05.941131
815	Men	men	en	815	2023-09-22 18:18:05.976239	2023-09-22 18:18:05.976239
816	Streetstyle	streetstyle	en	816	2023-09-22 18:18:06.009919	2023-09-22 18:18:06.009919
817	Conditioned	conditioned	en	817	2023-09-22 18:18:06.03946	2023-09-22 18:18:06.03946
818	Zeta	zeta	en	818	2023-09-22 18:18:06.067853	2023-09-22 18:18:06.067853
819	50% Cotton 50% Elastan	50-cotton-50-elastan	en	819	2023-09-22 18:18:06.096654	2023-09-22 18:18:06.096654
820	Lose	lose	en	820	2023-09-22 18:18:06.123435	2023-09-22 18:18:06.123435
821	Men's	men-s	en	821	2023-09-22 18:18:06.152461	2023-09-22 18:18:06.152461
822	JacketsandCoats_suedebikerjacket_31.99	jacketsandcoats_suedebikerjacket_31-99	en	822	2023-09-22 18:18:06.17985	2023-09-22 18:18:06.17985
823	Men	men	en	823	2023-09-22 18:18:06.20627	2023-09-22 18:18:06.20627
824	Sweaters	sweaters	en	824	2023-09-22 18:18:06.238224	2023-09-22 18:18:06.238224
825	Conditioned	conditioned	en	825	2023-09-22 18:18:06.268735	2023-09-22 18:18:06.268735
826	Beta	beta	en	826	2023-09-22 18:18:06.298246	2023-09-22 18:18:06.298246
827	10% Cotton 90% Elastan	10-cotton-90-elastan	en	827	2023-09-22 18:18:06.327843	2023-09-22 18:18:06.327843
828	Form	form	en	828	2023-09-22 18:18:06.354138	2023-09-22 18:18:06.354138
829	Men's	men-s	en	829	2023-09-22 18:18:06.381675	2023-09-22 18:18:06.381675
830	Sweaters_longsleevejumper_39.99	sweaters_longsleevejumper_39-99	en	830	2023-09-22 18:18:06.408648	2023-09-22 18:18:06.408648
831	Men	men	en	831	2023-09-22 18:18:06.438081	2023-09-22 18:18:06.438081
832	Sweaters	sweaters	en	832	2023-09-22 18:18:06.468542	2023-09-22 18:18:06.468542
833	Wannabe	wannabe	en	833	2023-09-22 18:18:06.49481	2023-09-22 18:18:06.49481
834	Gamma	gamma	en	834	2023-09-22 18:18:06.525053	2023-09-22 18:18:06.525053
835	90% Cotton 10% Elastan	90-cotton-10-elastan	en	835	2023-09-22 18:18:06.553818	2023-09-22 18:18:06.553818
836	Lose	lose	en	836	2023-09-22 18:18:06.588883	2023-09-22 18:18:06.588883
837	Men's	men-s	en	837	2023-09-22 18:18:06.619482	2023-09-22 18:18:06.619482
838	Sweaters_zippedhighnecksweater_96.99	sweaters_zippedhighnecksweater_96-99	en	838	2023-09-22 18:18:06.645619	2023-09-22 18:18:06.645619
839	Men	men	en	839	2023-09-22 18:18:06.672956	2023-09-22 18:18:06.672956
840	Sweaters	sweaters	en	840	2023-09-22 18:18:06.70046	2023-09-22 18:18:06.70046
841	Wannabe	wannabe	en	841	2023-09-22 18:18:06.727997	2023-09-22 18:18:06.727997
842	Theta	theta	en	842	2023-09-22 18:18:06.75754	2023-09-22 18:18:06.75754
843	50% Cotton 50% Elastan	50-cotton-50-elastan	en	843	2023-09-22 18:18:06.783428	2023-09-22 18:18:06.783428
844	Form	form	en	844	2023-09-22 18:18:06.815539	2023-09-22 18:18:06.815539
845	Men's	men-s	en	845	2023-09-22 18:18:06.846853	2023-09-22 18:18:06.846853
846	Sweaters_jumper_85.99	sweaters_jumper_85-99	en	846	2023-09-22 18:18:06.878943	2023-09-22 18:18:06.878943
847	Men	men	en	847	2023-09-22 18:18:06.907902	2023-09-22 18:18:06.907902
848	Streetstyle	streetstyle	en	848	2023-09-22 18:18:06.935813	2023-09-22 18:18:06.935813
849	Resiliance	resiliance	en	849	2023-09-22 18:18:06.961175	2023-09-22 18:18:06.961175
850	Zeta	zeta	en	850	2023-09-22 18:18:06.9864	2023-09-22 18:18:06.9864
851	90% Cotton 10% Elastan	90-cotton-10-elastan	en	851	2023-09-22 18:18:07.011395	2023-09-22 18:18:07.011395
852	Lose	lose	en	852	2023-09-22 18:18:07.032963	2023-09-22 18:18:07.032963
853	Men's	men-s	en	853	2023-09-22 18:18:07.057952	2023-09-22 18:18:07.057952
854	Sweaters_longsleevejumperwithpocket_36.99	sweaters_longsleevejumperwithpocket_36-99	en	854	2023-09-22 18:18:07.088696	2023-09-22 18:18:07.088696
855	Men	men	en	855	2023-09-22 18:18:07.119154	2023-09-22 18:18:07.119154
856	Sweaters	sweaters	en	856	2023-09-22 18:18:07.150215	2023-09-22 18:18:07.150215
857	Conditioned	conditioned	en	857	2023-09-22 18:18:07.175884	2023-09-22 18:18:07.175884
858	Epsilon	epsilon	en	858	2023-09-22 18:18:07.201474	2023-09-22 18:18:07.201474
859	90% Cotton 10% Elastan	90-cotton-10-elastan	en	859	2023-09-22 18:18:07.226434	2023-09-22 18:18:07.226434
860	Form	form	en	860	2023-09-22 18:18:07.250434	2023-09-22 18:18:07.250434
861	Men's	men-s	en	861	2023-09-22 18:18:07.275599	2023-09-22 18:18:07.275599
862	Sweaters_strippedjumper_70.99	sweaters_strippedjumper_70-99	en	862	2023-09-22 18:18:07.298737	2023-09-22 18:18:07.298737
863	Men	men	en	863	2023-09-22 18:18:07.323508	2023-09-22 18:18:07.323508
864	Sweaters	sweaters	en	864	2023-09-22 18:18:07.356334	2023-09-22 18:18:07.356334
865	Jerseys	jerseys	en	865	2023-09-22 18:18:07.386453	2023-09-22 18:18:07.386453
866	Beta	beta	en	866	2023-09-22 18:18:07.413814	2023-09-22 18:18:07.413814
867	90% Cotton 10% Elastan	90-cotton-10-elastan	en	867	2023-09-22 18:18:07.439177	2023-09-22 18:18:07.439177
868	Lose	lose	en	868	2023-09-22 18:18:07.464862	2023-09-22 18:18:07.464862
869	Men's	men-s	en	869	2023-09-22 18:18:07.491497	2023-09-22 18:18:07.491497
870	Sweaters_highnecksweater_42.99	sweaters_highnecksweater_42-99	en	870	2023-09-22 18:18:07.515942	2023-09-22 18:18:07.515942
871	Men	men	en	871	2023-09-22 18:18:07.542874	2023-09-22 18:18:07.542874
872	T-shirts	t-shirts	en	872	2023-09-22 18:18:07.569744	2023-09-22 18:18:07.569744
59	T-shirts_basict-shirt_50.99	t-shirts_basict-shirt_50-99	en	59	2023-09-22 18:17:43.781555	2023-09-22 18:18:07.731838
873	Men	men	en	873	2023-09-22 18:18:07.763384	2023-09-22 18:18:07.763384
874	T-shirts	t-shirts	en	874	2023-09-22 18:18:07.792221	2023-09-22 18:18:07.792221
875	Men	men	en	875	2023-09-22 18:18:07.977971	2023-09-22 18:18:07.977971
876	T-shirts	t-shirts	en	876	2023-09-22 18:18:08.007657	2023-09-22 18:18:08.007657
877	Men	men	en	877	2023-09-22 18:18:08.191982	2023-09-22 18:18:08.191982
878	T-shirts	t-shirts	en	878	2023-09-22 18:18:08.220609	2023-09-22 18:18:08.220609
22	90% Cotton 10% Elastan	90-cotton-10-elastan	en	22	2023-09-22 18:17:42.790926	2023-09-22 18:18:08.302088
879	Men	men	en	879	2023-09-22 18:18:08.403348	2023-09-22 18:18:08.403348
880	T-shirts	t-shirts	en	880	2023-09-22 18:18:08.43676	2023-09-22 18:18:08.43676
11	T-shirts_longsleevet-shirt_69.99	t-shirts_longsleevet-shirt_69-99	en	11	2023-09-22 18:17:42.508517	2023-09-22 18:18:08.605246
881	Men	men	en	881	2023-09-22 18:18:08.63483	2023-09-22 18:18:08.63483
882	T-shirts	t-shirts	en	882	2023-09-22 18:18:08.664512	2023-09-22 18:18:08.664512
883	Men	men	en	883	2023-09-22 18:18:08.861125	2023-09-22 18:18:08.861125
884	Shirts	shirts	en	884	2023-09-22 18:18:08.886814	2023-09-22 18:18:08.886814
885	Wilson	wilson	en	885	2023-09-22 18:18:08.909569	2023-09-22 18:18:08.909569
886	Zeta	zeta	en	886	2023-09-22 18:18:08.940123	2023-09-22 18:18:08.940123
887	50% Cotton 50% Elastan	50-cotton-50-elastan	en	887	2023-09-22 18:18:08.969541	2023-09-22 18:18:08.969541
888	Lose	lose	en	888	2023-09-22 18:18:08.998704	2023-09-22 18:18:08.998704
889	Men's	men-s	en	889	2023-09-22 18:18:09.024677	2023-09-22 18:18:09.024677
890	Shirts_linenshirt_87.99	shirts_linenshirt_87-99	en	890	2023-09-22 18:18:09.051265	2023-09-22 18:18:09.051265
891	Men	men	en	891	2023-09-22 18:18:09.078959	2023-09-22 18:18:09.078959
892	Shirts	shirts	en	892	2023-09-22 18:18:09.109104	2023-09-22 18:18:09.109104
893	Wannabe	wannabe	en	893	2023-09-22 18:18:09.134837	2023-09-22 18:18:09.134837
894	Theta	theta	en	894	2023-09-22 18:18:09.157214	2023-09-22 18:18:09.157214
895	50% Cotton 50% Elastan	50-cotton-50-elastan	en	895	2023-09-22 18:18:09.178631	2023-09-22 18:18:09.178631
896	Lose	lose	en	896	2023-09-22 18:18:09.208332	2023-09-22 18:18:09.208332
897	Men's	men-s	en	897	2023-09-22 18:18:09.237762	2023-09-22 18:18:09.237762
898	Shirts_dottedshirt_38.99	shirts_dottedshirt_38-99	en	898	2023-09-22 18:18:09.267603	2023-09-22 18:18:09.267603
899	Men	men	en	899	2023-09-22 18:18:09.294786	2023-09-22 18:18:09.294786
900	Shirts	shirts	en	900	2023-09-22 18:18:09.322207	2023-09-22 18:18:09.322207
901	Conditioned	conditioned	en	901	2023-09-22 18:18:09.347144	2023-09-22 18:18:09.347144
902	Theta	theta	en	902	2023-09-22 18:18:09.372834	2023-09-22 18:18:09.372834
903	90% Cotton 10% Elastan	90-cotton-10-elastan	en	903	2023-09-22 18:18:09.39808	2023-09-22 18:18:09.39808
904	Form	form	en	904	2023-09-22 18:18:09.42073	2023-09-22 18:18:09.42073
905	Men's	men-s	en	905	2023-09-22 18:18:09.442455	2023-09-22 18:18:09.442455
906	Shirts_checkedslimfitshirt_41.99	shirts_checkedslimfitshirt_41-99	en	906	2023-09-22 18:18:09.471997	2023-09-22 18:18:09.471997
907	Men	men	en	907	2023-09-22 18:18:09.502989	2023-09-22 18:18:09.502989
908	Shirts	shirts	en	908	2023-09-22 18:18:09.533603	2023-09-22 18:18:09.533603
909	Wannabe	wannabe	en	909	2023-09-22 18:18:09.561066	2023-09-22 18:18:09.561066
910	Alpha	alpha	en	910	2023-09-22 18:18:09.586813	2023-09-22 18:18:09.586813
911	50% Cotton 50% Elastan	50-cotton-50-elastan	en	911	2023-09-22 18:18:09.614175	2023-09-22 18:18:09.614175
912	Form	form	en	912	2023-09-22 18:18:09.639796	2023-09-22 18:18:09.639796
913	Men's	men-s	en	913	2023-09-22 18:18:09.667218	2023-09-22 18:18:09.667218
914	Shirts_regularshirt_48.99	shirts_regularshirt_48-99	en	914	2023-09-22 18:18:09.696625	2023-09-22 18:18:09.696625
915	Men	men	en	915	2023-09-22 18:18:09.819179	2023-09-22 18:18:09.819179
916	Shirts	shirts	en	916	2023-09-22 18:18:09.854409	2023-09-22 18:18:09.854409
917	Resiliance	resiliance	en	917	2023-09-22 18:18:09.885474	2023-09-22 18:18:09.885474
918	Delta	delta	en	918	2023-09-22 18:18:09.912968	2023-09-22 18:18:09.912968
919	10% Cotton 90% Elastan	10-cotton-90-elastan	en	919	2023-09-22 18:18:09.939145	2023-09-22 18:18:09.939145
920	Lose	lose	en	920	2023-09-22 18:18:09.964831	2023-09-22 18:18:09.964831
921	Men's	men-s	en	921	2023-09-22 18:18:09.992026	2023-09-22 18:18:09.992026
922	Shirts_printedshortsleeveshirt_15.99	shirts_printedshortsleeveshirt_15-99	en	922	2023-09-22 18:18:10.019093	2023-09-22 18:18:10.019093
923	Men	men	en	923	2023-09-22 18:18:10.0458	2023-09-22 18:18:10.0458
924	Shirts	shirts	en	924	2023-09-22 18:18:10.073949	2023-09-22 18:18:10.073949
925	Resiliance	resiliance	en	925	2023-09-22 18:18:10.098785	2023-09-22 18:18:10.098785
926	Alpha	alpha	en	926	2023-09-22 18:18:10.127727	2023-09-22 18:18:10.127727
927	50% Cotton 50% Elastan	50-cotton-50-elastan	en	927	2023-09-22 18:18:10.160021	2023-09-22 18:18:10.160021
928	Lose	lose	en	928	2023-09-22 18:18:10.188428	2023-09-22 18:18:10.188428
929	Men's	men-s	en	929	2023-09-22 18:18:10.213799	2023-09-22 18:18:10.213799
930	Shirts_shortsleeveshirt_12.99	shirts_shortsleeveshirt_12-99	en	930	2023-09-22 18:18:10.239616	2023-09-22 18:18:10.239616
931	Men	men	en	931	2023-09-22 18:18:10.267605	2023-09-22 18:18:10.267605
932	Shirts	shirts	en	932	2023-09-22 18:18:10.296421	2023-09-22 18:18:10.296421
933	Jerseys	jerseys	en	933	2023-09-22 18:18:10.323271	2023-09-22 18:18:10.323271
934	Beta	beta	en	934	2023-09-22 18:18:10.351869	2023-09-22 18:18:10.351869
935	90% Cotton 10% Elastan	90-cotton-10-elastan	en	935	2023-09-22 18:18:10.376385	2023-09-22 18:18:10.376385
936	Lose	lose	en	936	2023-09-22 18:18:10.409439	2023-09-22 18:18:10.409439
937	Men's	men-s	en	937	2023-09-22 18:18:10.442853	2023-09-22 18:18:10.442853
938	Shirts_slimfitshirt_95.99	shirts_slimfitshirt_95-99	en	938	2023-09-22 18:18:10.475426	2023-09-22 18:18:10.475426
939	Men	men	en	939	2023-09-22 18:18:10.508369	2023-09-22 18:18:10.508369
940	Shirts	shirts	en	940	2023-09-22 18:18:10.536976	2023-09-22 18:18:10.536976
941	Wilson	wilson	en	941	2023-09-22 18:18:10.561766	2023-09-22 18:18:10.561766
942	Zeta	zeta	en	942	2023-09-22 18:18:10.586813	2023-09-22 18:18:10.586813
943	90% Cotton 10% Elastan	90-cotton-10-elastan	en	943	2023-09-22 18:18:10.613632	2023-09-22 18:18:10.613632
944	Lose	lose	en	944	2023-09-22 18:18:10.641067	2023-09-22 18:18:10.641067
945	Men's	men-s	en	945	2023-09-22 18:18:10.669941	2023-09-22 18:18:10.669941
946	Shirts_coveredplacketshirt_40.99	shirts_coveredplacketshirt_40-99	en	946	2023-09-22 18:18:10.702814	2023-09-22 18:18:10.702814
947	Men	men	en	947	2023-09-22 18:18:10.736533	2023-09-22 18:18:10.736533
948	Shirts	shirts	en	948	2023-09-22 18:18:10.768154	2023-09-22 18:18:10.768154
949	Jerseys	jerseys	en	949	2023-09-22 18:18:10.793737	2023-09-22 18:18:10.793737
950	Zeta	zeta	en	950	2023-09-22 18:18:10.819819	2023-09-22 18:18:10.819819
951	10% Cotton 90% Elastan	10-cotton-90-elastan	en	951	2023-09-22 18:18:10.846061	2023-09-22 18:18:10.846061
952	Form	form	en	952	2023-09-22 18:18:10.872361	2023-09-22 18:18:10.872361
953	Men's	men-s	en	953	2023-09-22 18:18:10.898795	2023-09-22 18:18:10.898795
954	Shirts_checkedshirt_73.99	shirts_checkedshirt_73-99	en	954	2023-09-22 18:18:10.924619	2023-09-22 18:18:10.924619
955	Men	men	en	955	2023-09-22 18:18:10.950493	2023-09-22 18:18:10.950493
956	Shirts	shirts	en	956	2023-09-22 18:18:10.981528	2023-09-22 18:18:10.981528
957	Jerseys	jerseys	en	957	2023-09-22 18:18:11.010674	2023-09-22 18:18:11.010674
958	Alpha	alpha	en	958	2023-09-22 18:18:11.037174	2023-09-22 18:18:11.037174
959	10% Cotton 90% Elastan	10-cotton-90-elastan	en	959	2023-09-22 18:18:11.062179	2023-09-22 18:18:11.062179
960	Form	form	en	960	2023-09-22 18:18:11.087813	2023-09-22 18:18:11.087813
961	Men's	men-s	en	961	2023-09-22 18:18:11.113578	2023-09-22 18:18:11.113578
962	Shirts_denimshirt_52.99	shirts_denimshirt_52-99	en	962	2023-09-22 18:18:11.137603	2023-09-22 18:18:11.137603
\.


--
-- Name: spree_product_property_translations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_product_property_translations_id_seq', 962, true);


--
-- Data for Name: spree_product_translations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_product_translations (id, name, description, locale, spree_product_id, created_at, updated_at, meta_description, meta_keywords, meta_title, slug, deleted_at) FROM stdin;
1	Denim Shirt	Cumque dolorem magni nisi quos fuga illo impedit. Eius sapiente commodi possimus sunt aperiam dolorem. Qui at cum libero provident voluptate nobis fugiat. Mollitia labore voluptas officia minus enim. Nostrum laudantium aspernatur hic molestiae vitae dolorem.	en	1	2023-09-22 18:17:16.959801	2023-09-22 18:17:16.959801	\N	\N	\N	denim-shirt	\N
2	Checked Shirt	Magnam ducimus consectetur blanditiis enim quaerat. In magnam laborum minus quo impedit illum quod. Dolore repudiandae dolor voluptas natus repellendus quidem.	en	2	2023-09-22 18:17:17.151266	2023-09-22 18:17:17.151266	\N	\N	\N	checked-shirt	\N
3	Covered Placket Shirt	Ea cumque vitae est perferendis illo. At repellat nam consequatur similique reiciendis porro aperiam. Sapiente velit ullam magni doloribus.	en	3	2023-09-22 18:17:17.331386	2023-09-22 18:17:17.331386	\N	\N	\N	covered-placket-shirt	\N
4	Slim Fit Shirt	Suscipit vel nostrum velit illum laboriosam. Necessitatibus odio minus culpa in blanditiis iure repudiandae impedit. Deleniti tempore aperiam quas omnis quis.	en	4	2023-09-22 18:17:17.51439	2023-09-22 18:17:17.51439	\N	\N	\N	slim-fit-shirt	\N
5	Short Sleeve Shirt	Maiores nihil minus est nemo occaecati. Hic minima omnis quae officia sed. Maiores praesentium deleniti pariatur numquam quia nobis commodi dicta. Eum a ut vero incidunt ratione consequatur ullam voluptas. Ex impedit in modi odio magni officiis.	en	5	2023-09-22 18:17:17.686123	2023-09-22 18:17:17.686123	\N	\N	\N	short-sleeve-shirt	\N
6	Printed Short Sleeve Shirt	In odio nam id asperiores. Et nisi eius quaerat unde expedita reiciendis officiis. Pariatur aliquam debitis aut odio doloremque ab.	en	6	2023-09-22 18:17:17.85675	2023-09-22 18:17:17.85675	\N	\N	\N	printed-short-sleeve-shirt	\N
7	Regular Shirt	Repudiandae repellat inventore recusandae ab iusto tempora. Iure libero totam praesentium fugit soluta dolores numquam voluptates. Reiciendis labore optio similique vel.	en	7	2023-09-22 18:17:18.118728	2023-09-22 18:17:18.118728	\N	\N	\N	regular-shirt	\N
8	Checked Slim Fit Shirt	Fuga perspiciatis maiores similique delectus. Cum tempora odio dicta deleniti. Eius beatae similique eos dolor velit deserunt occaecati. Fuga impedit eveniet suscipit debitis eligendi provident.	en	8	2023-09-22 18:17:18.294822	2023-09-22 18:17:18.294822	\N	\N	\N	checked-slim-fit-shirt	\N
9	Dotted Shirt	Fugiat aperiam nihil ipsum fugit hic. Pariatur nisi harum dolores dicta possimus. Facilis dicta aperiam rem id sequi iusto. Illum repudiandae provident sit rerum soluta fugiat voluptatem molestiae. Maxime est provident molestiae repellat explicabo at sit.	en	9	2023-09-22 18:17:18.473788	2023-09-22 18:17:18.473788	\N	\N	\N	dotted-shirt	\N
10	Linen Shirt	Tenetur inventore nihil odio architecto nostrum possimus. Libero esse quis veritatis consectetur culpa laudantium perspiciatis eaque. Fuga at saepe officia occaecati facere quisquam ipsam quidem.	en	10	2023-09-22 18:17:18.644662	2023-09-22 18:17:18.644662	\N	\N	\N	linen-shirt	\N
11	Regular Shirt With Rolled Up Sleeves	Quisquam qui minima quasi enim amet tempore. Maxime optio provident at deserunt veritatis non consequuntur quasi. Labore natus quasi eos omnis eveniet perferendis culpa. Et eligendi esse temporibus aliquam. Veritatis provident aspernatur molestiae laborum veniam dicta suscipit.	en	11	2023-09-22 18:17:18.821089	2023-09-22 18:17:18.821089	\N	\N	\N	regular-shirt-with-rolled-up-sleeves	\N
12	Polo T Shirt	Totam beatae culpa minima iusto ea cumque possimus expedita. Eligendi ab enim odio nam voluptas reiciendis. Vel ab repellat aliquam vero iste.	en	12	2023-09-22 18:17:18.99411	2023-09-22 18:17:18.99411	\N	\N	\N	polo-t-shirt	\N
13	Long Sleeve T Shirt	Illo id distinctio fugiat molestiae veniam. Repellat quam ipsa iure laboriosam quo doloremque. Dolorem ipsa nesciunt atque totam adipisci. Necessitatibus nihil est odio rem eaque repudiandae voluptate. Laborum occaecati similique magnam nulla eius.	en	13	2023-09-22 18:17:19.169637	2023-09-22 18:17:19.169637	\N	\N	\N	long-sleeve-t-shirt	\N
14	3 4 Sleeve T Shirt	Minima culpa facere magni corrupti error adipisci sint. Ut nobis illum saepe minus at consectetur. Eligendi eius tempore a dolores. Numquam sint assumenda delectus accusamus corporis ullam harum.	en	14	2023-09-22 18:17:19.339126	2023-09-22 18:17:19.339126	\N	\N	\N	3-4-sleeve-t-shirt	\N
15	T Shirt With Holes	Ratione reiciendis iusto nisi amet nostrum et rem ipsa. Maxime ipsa aliquid quos nam ipsam inventore aut. Excepturi eaque et quo consectetur. Amet similique provident sed tempora. Voluptatibus harum ab ullam unde quos nostrum temporibus.	en	15	2023-09-22 18:17:19.508863	2023-09-22 18:17:19.508863	\N	\N	\N	t-shirt-with-holes	\N
16	Raw Edge T Shirt	Voluptate eaque odit optio quibusdam perspiciatis tempore ab. A explicabo minima magni aut pariatur officia cum. Vitae sequi sunt laboriosam dolorem. Temporibus ad minus sunt amet autem excepturi. Enim accusamus impedit quas dolor error ullam.	en	16	2023-09-22 18:17:19.702924	2023-09-22 18:17:19.702924	\N	\N	\N	raw-edge-t-shirt	\N
17	V Neck T Shirt	Quia ut numquam iste delectus repellendus assumenda dolorem temporibus. Pariatur culpa perspiciatis vel quaerat eum nisi. Officiis dicta fugiat repellat consequatur corrupti quas. Error beatae ratione veniam quisquam sit inventore.	en	17	2023-09-22 18:17:19.93462	2023-09-22 18:17:19.93462	\N	\N	\N	v-neck-t-shirt	\N
18	Tank Top	Itaque dicta consequatur minus officiis dolore suscipit fugit mollitia. Reiciendis placeat distinctio illo maiores. Quos modi maiores quibusdam culpa totam itaque. Libero neque odit possimus maxime tempora eveniet perspiciatis eligendi. Aliquid error sunt magnam exercitationem alias.	en	18	2023-09-22 18:17:20.106072	2023-09-22 18:17:20.106072	\N	\N	\N	tank-top	\N
19	Basic T Shirt	Quis necessitatibus ex aliquam hic quisquam eveniet. Reprehenderit cupiditate maxime ratione dolor ea tenetur commodi. Dignissimos minima placeat tempora neque repellendus. Ut molestiae dignissimos unde quo iste totam explicabo.	en	19	2023-09-22 18:17:20.278724	2023-09-22 18:17:20.278724	\N	\N	\N	basic-t-shirt	\N
20	High Neck Sweater	Minima ipsam temporibus reprehenderit corrupti at impedit dolore molestiae. Voluptatem quas totam sapiente expedita esse animi quasi in. Minima libero dolorum nulla aliquam a commodi dolor tempora. Harum natus praesentium porro molestiae laborum magni. Dolorem ipsum voluptatibus ut ducimus optio earum eaque.	en	20	2023-09-22 18:17:20.454213	2023-09-22 18:17:20.454213	\N	\N	\N	high-neck-sweater	\N
21	Stripped Jumper	Repellendus accusantium saepe voluptatum beatae labore. Dicta facilis iste magni dolor similique ad laboriosam doloremque. Voluptate ullam doloribus quia alias doloremque. Dignissimos nisi perspiciatis vel consequuntur excepturi. Sed deserunt tempore officiis dignissimos sint.	en	21	2023-09-22 18:17:20.631829	2023-09-22 18:17:20.631829	\N	\N	\N	stripped-jumper	\N
22	Long Sleeve Jumper With Pocket	Repudiandae eligendi error placeat numquam impedit aspernatur. Velit minima optio nesciunt sed. Eius quis sapiente error voluptatum ipsam veritatis suscipit. Laborum dolores quod eaque provident architecto.	en	22	2023-09-22 18:17:20.804595	2023-09-22 18:17:20.804595	\N	\N	\N	long-sleeve-jumper-with-pocket	\N
23	Jumper	Consectetur ullam facilis explicabo occaecati dicta molestiae eligendi modi. Exercitationem sequi quidem ea doloremque incidunt enim. Dolorum quasi libero asperiores unde reprehenderit dicta.	en	23	2023-09-22 18:17:20.980453	2023-09-22 18:17:20.980453	\N	\N	\N	jumper	\N
24	Long Sleeve Sweatshirt	Mollitia suscipit dolorum expedita velit odio deleniti. Asperiores dolores occaecati tenetur et. Odio necessitatibus mollitia tenetur molestias unde explicabo. Sint distinctio deserunt quod voluptates optio illum numquam nulla.	en	24	2023-09-22 18:17:21.160464	2023-09-22 18:17:21.160464	\N	\N	\N	long-sleeve-sweatshirt	\N
25	Hoodie	Eius neque iusto dolorum similique quis quod libero atque. Dicta a consequatur cupiditate ipsa quam tempora perspiciatis dignissimos. Commodi atque veritatis dolorum quos.	en	25	2023-09-22 18:17:21.333174	2023-09-22 18:17:21.333174	\N	\N	\N	hoodie	\N
26	Zipped High Neck Sweater	Similique veritatis cupiditate doloribus nesciunt voluptas enim. Qui quam exercitationem pariatur quaerat repudiandae quia. Consequatur ullam fugit soluta doloribus vero sit maiores. Ipsam natus tempora fugiat explicabo libero.	en	26	2023-09-22 18:17:21.586223	2023-09-22 18:17:21.586223	\N	\N	\N	zipped-high-neck-sweater	\N
27	Long Sleeve Jumper	Amet voluptas at dicta iusto vitae. Quae iste cum laudantium repudiandae vitae. Quis delectus eaque quaerat nam. Voluptatum quae aliquam ut sequi vel quaerat debitis animi.	en	27	2023-09-22 18:17:21.769563	2023-09-22 18:17:21.769563	\N	\N	\N	long-sleeve-jumper	\N
28	Suede Biker Jacket	Aliquid consequatur quam omnis earum consequuntur quisquam ipsa. Sint dignissimos commodi laboriosam nihil harum esse eius. Sit ex fuga temporibus nostrum voluptates asperiores quaerat.	en	28	2023-09-22 18:17:21.951423	2023-09-22 18:17:21.951423	\N	\N	\N	suede-biker-jacket	\N
29	Hooded Jacket	Provident nam consectetur aspernatur ab nihil dolore. Voluptates quia at ullam suscipit vero. Quae at delectus corporis rerum sunt quia.	en	29	2023-09-22 18:17:22.129611	2023-09-22 18:17:22.129611	\N	\N	\N	hooded-jacket	\N
30	Anorak With Hood	Atque ullam deleniti vitae dignissimos aliquam necessitatibus. Sunt vel sint velit dolores vitae labore doloremque. Eaque quasi sapiente reprehenderit maxime. Magni velit culpa mollitia facilis facere error at ut.	en	30	2023-09-22 18:17:22.30638	2023-09-22 18:17:22.30638	\N	\N	\N	anorak-with-hood	\N
31	Denim Jacket	Voluptates neque ut magni nemo. Ad molestias animi impedit et eos. Laudantium eveniet aliquid unde odit dolorum aut in eum. Velit neque totam delectus provident.	en	31	2023-09-22 18:17:22.478709	2023-09-22 18:17:22.478709	\N	\N	\N	denim-jacket	\N
32	Wool Blend Short Coat	Amet vero laboriosam distinctio fugit. Saepe unde nobis earum nisi. Nulla quis laboriosam placeat eos recusandae nobis modi. Facere animi inventore nam consequuntur. Optio laborum ex voluptate labore quidem facilis deserunt quod.	en	32	2023-09-22 18:17:22.658534	2023-09-22 18:17:22.658534	\N	\N	\N	wool-blend-short-coat	\N
33	Down Jacket With Hood	In nostrum eveniet labore laborum suscipit architecto. Minima explicabo quidem nihil eum atque. Eligendi vitae error repudiandae eveniet temporibus ipsa nisi. Exercitationem quis inventore amet totam ex eum quibusdam eius.	en	33	2023-09-22 18:17:22.831999	2023-09-22 18:17:22.831999	\N	\N	\N	down-jacket-with-hood	\N
34	Wool Blend Coat	Labore explicabo aliquam accusamus recusandae eveniet quis ex eius. Quam provident numquam quo blanditiis assumenda ad. Nobis nostrum fugit distinctio placeat. Dicta cupiditate nulla saepe repellat omnis placeat. Facere odit quibusdam id repellat voluptatum.	en	34	2023-09-22 18:17:23.005555	2023-09-22 18:17:23.005555	\N	\N	\N	wool-blend-coat	\N
35	Jacket With Liner	Nobis impedit architecto aspernatur asperiores quas quos earum consectetur. Quibusdam sint illo accusantium unde eaque asperiores vitae excepturi. Ratione reprehenderit id non autem iusto temporibus quaerat.	en	35	2023-09-22 18:17:23.182247	2023-09-22 18:17:23.182247	\N	\N	\N	jacket-with-liner	\N
36	Flared Midi Skirt	Voluptate hic facilis quo omnis. Rerum similique dignissimos blanditiis voluptas repellendus dolore. At facilis in asperiores distinctio provident occaecati vero. Facilis eaque quasi voluptate quas.	en	36	2023-09-22 18:17:23.439613	2023-09-22 18:17:23.439613	\N	\N	\N	flared-midi-skirt	\N
37	Midi Skirt With Bottoms	Reprehenderit illo rem nam quisquam. Maiores deleniti quas quos saepe mollitia impedit magnam distinctio. Earum reiciendis quisquam nemo asperiores recusandae iure veniam. Harum quos expedita similique repellat voluptate.	en	37	2023-09-22 18:17:23.623482	2023-09-22 18:17:23.623482	\N	\N	\N	midi-skirt-with-bottoms	\N
38	Fitted Skirt	Illum quae magnam soluta nulla aperiam at deleniti sed. Omnis voluptatem facere adipisci facilis ab reiciendis sunt ipsum. Deleniti quod natus pariatur culpa quisquam assumenda maxime.	en	38	2023-09-22 18:17:23.803732	2023-09-22 18:17:23.803732	\N	\N	\N	fitted-skirt	\N
39	A Line Suede Skirt	Consequatur suscipit alias quaerat culpa hic non quos accusamus. Consequuntur non delectus tenetur nostrum natus explicabo. Ea cupiditate totam doloremque dicta reprehenderit perferendis inventore est.	en	39	2023-09-22 18:17:23.988454	2023-09-22 18:17:23.988454	\N	\N	\N	a-line-suede-skirt	\N
40	Leather Skirt With Lacing	Tempore nemo mollitia repellat eius officia. Pariatur voluptas harum nesciunt ad aperiam. Accusantium sint dolor atque exercitationem officiis nam minus. Excepturi veniam aliquid voluptatem deleniti consectetur minus nihil similique.	en	40	2023-09-22 18:17:24.170811	2023-09-22 18:17:24.170811	\N	\N	\N	leather-skirt-with-lacing	\N
41	Flared Skirt	Qui officiis voluptatibus alias corrupti. Delectus quidem repellendus ex necessitatibus. Dolore laborum soluta optio enim quidem saepe praesentium sunt. Quod laborum velit aliquam sint.	en	41	2023-09-22 18:17:24.352183	2023-09-22 18:17:24.352183	\N	\N	\N	flared-skirt	\N
42	Skater Skirt	Ex eos illum quod mollitia ab at perferendis ipsam. In quod eligendi ratione cumque qui aperiam animi. Vero optio expedita distinctio enim. Recusandae impedit ratione tempora temporibus numquam.	en	42	2023-09-22 18:17:24.533237	2023-09-22 18:17:24.533237	\N	\N	\N	skater-skirt	\N
43	Skater Short Skirt	Voluptate odio vitae asperiores illum cum possimus. Molestiae saepe ex corrupti perspiciatis non fugit. Rerum sunt adipisci laboriosam labore sint molestias architecto tenetur.	en	43	2023-09-22 18:17:24.712633	2023-09-22 18:17:24.712633	\N	\N	\N	skater-short-skirt	\N
44	Floral Flared Skirt	Dicta tempora quasi iste quidem veniam animi expedita a. Eveniet mollitia ducimus deserunt architecto iusto nulla. Quasi sapiente sint eveniet ad excepturi ipsam id.	en	44	2023-09-22 18:17:24.894399	2023-09-22 18:17:24.894399	\N	\N	\N	floral-flared-skirt	\N
45	Pleated Skirt 2	Modi labore commodi possimus nobis nesciunt deleniti. Laborum veritatis non quibusdam cumque ad veniam. Possimus repudiandae consectetur numquam atque ducimus nam. Dolor exercitationem molestias sit excepturi voluptatem cumque quae beatae.	en	45	2023-09-22 18:17:25.071369	2023-09-22 18:17:25.071369	\N	\N	\N	pleated-skirt-2	\N
46	Floral Wrap Dress	Inventore quam maiores repudiandae voluptates at dolores deserunt. Placeat laboriosam omnis occaecati rem laudantium accusamus. Fugiat aut placeat quos nobis.	en	46	2023-09-22 18:17:25.279041	2023-09-22 18:17:25.279041	\N	\N	\N	floral-wrap-dress	\N
47	V Neck Floral Maxi Dress	Odio doloremque similique saepe maxime itaque ratione inventore. Esse consequatur in modi ex iusto. Est earum explicabo ducimus corporis natus nobis aliquid. Neque alias architecto laborum odio illum tempore.	en	47	2023-09-22 18:17:25.512557	2023-09-22 18:17:25.512557	\N	\N	\N	v-neck-floral-maxi-dress	\N
48	Flared Dress	Excepturi ducimus consequuntur architecto in. Amet reprehenderit sapiente enim in corporis vitae. Odio neque dolorum ut ea numquam doloribus quidem. Hic eum ipsum mollitia amet veniam tempora totam. Ab possimus similique expedita tempore.	en	48	2023-09-22 18:17:25.690909	2023-09-22 18:17:25.690909	\N	\N	\N	flared-dress	\N
49	Elegant Flared Dress	Itaque iure iste a quod minus. Voluptas molestias aspernatur odio magnam sequi aliquam hic necessitatibus. Nobis doloribus repellat cumque fuga.	en	49	2023-09-22 18:17:25.875024	2023-09-22 18:17:25.875024	\N	\N	\N	elegant-flared-dress	\N
50	Long Sleeve Knitted Dress	Consectetur iusto veniam labore nemo. Veniam illo facere architecto quibusdam possimus molestiae. Earum reiciendis eius doloribus ipsam architecto libero.	en	50	2023-09-22 18:17:26.06092	2023-09-22 18:17:26.06092	\N	\N	\N	long-sleeve-knitted-dress	\N
51	Striped Shirt Dress	Vel qui molestias sint suscipit quo sapiente. Commodi culpa esse expedita architecto unde. Natus distinctio cum similique assumenda fugiat occaecati quae. Facere ducimus numquam nostrum dolores rem mollitia commodi similique. Animi quia saepe molestiae cumque aperiam corrupti in.	en	51	2023-09-22 18:17:26.237097	2023-09-22 18:17:26.237097	\N	\N	\N	striped-shirt-dress	\N
52	Printed Dress	Sed sapiente molestias ipsa rerum fuga dolorem enim. Ipsam neque excepturi fuga nisi. Doloribus ducimus dolorem praesentium porro esse. Sint explicabo ut accusamus architecto vero necessitatibus. Neque voluptates ipsum architecto modi.	en	52	2023-09-22 18:17:26.441492	2023-09-22 18:17:26.441492	\N	\N	\N	printed-dress	\N
53	Printed Slit Sleeves Dress	Tempora rerum occaecati odit rem eius nobis. Labore molestiae occaecati qui quis unde illo. Veritatis dolorum reprehenderit beatae omnis aut aspernatur.	en	53	2023-09-22 18:17:26.619416	2023-09-22 18:17:26.619416	\N	\N	\N	printed-slit-sleeves-dress	\N
54	Dress With Belt	Illo architecto corrupti vitae iste pariatur deleniti harum. Atque sunt aliquam cum omnis animi doloremque dicta. Harum dolorum beatae dolore nisi aliquid iusto. Dolorum vitae magnam sunt labore enim numquam voluptatem odit. Aliquam neque error nisi autem.	en	54	2023-09-22 18:17:26.796709	2023-09-22 18:17:26.796709	\N	\N	\N	dress-with-belt	\N
55	V Neck Floral Dress	Necessitatibus ea hic voluptatibus enim placeat quos esse. Sunt facilis culpa minima nesciunt sed. Praesentium aliquam velit omnis nulla beatae cum repellendus. Dolor vitae possimus explicabo pariatur. Aut excepturi a atque minima ab et doloribus placeat.	en	55	2023-09-22 18:17:26.972708	2023-09-22 18:17:26.972708	\N	\N	\N	v-neck-floral-dress	\N
56	Flounced Dress	Reprehenderit in officiis quia amet. Doloribus dolore facere vero laborum tempore dolorum. Doloribus ea dignissimos recusandae adipisci amet asperiores sunt. Commodi officiis tenetur aspernatur accusantium asperiores non eligendi a. Ratione recusandae ab in architecto.	en	56	2023-09-22 18:17:27.146263	2023-09-22 18:17:27.146263	\N	\N	\N	flounced-dress	\N
57	Slit Maxi Dress	Officia vitae numquam nisi minus minima. Sed veritatis ab accusamus ea. Fugiat tempore aperiam saepe unde nulla maiores. Impedit minima eaque debitis nulla rem commodi quas ad.	en	57	2023-09-22 18:17:27.403903	2023-09-22 18:17:27.403903	\N	\N	\N	slit-maxi-dress	\N
58	Semi Sheer Shirt With Floral Cuffs	Voluptates veniam exercitationem dolor dolorum magni soluta aperiam dicta. Dignissimos ipsum dolorem neque alias aliquam recusandae culpa nisi. Commodi reiciendis quaerat est impedit.	en	58	2023-09-22 18:17:27.584783	2023-09-22 18:17:27.584783	\N	\N	\N	semi-sheer-shirt-with-floral-cuffs	\N
59	Striped Shirt	A tenetur libero hic provident velit nihil amet animi. Sequi nostrum atque pariatur ab ducimus vel. Aliquam asperiores fuga sapiente quibusdam unde necessitatibus velit. Cupiditate corrupti voluptate suscipit reiciendis rem. Deleniti nobis illum iusto esse earum sed doloribus pariatur.	en	59	2023-09-22 18:17:27.75594	2023-09-22 18:17:27.75594	\N	\N	\N	striped-shirt	\N
60	V Neck Wide Shirt	Exercitationem iusto ad alias recusandae dolore odio dicta. Exercitationem velit culpa officia omnis nobis voluptas voluptatum. Quidem assumenda labore corporis est laboriosam quo consequuntur doloribus. Optio neque in deserunt accusamus odio. Dicta ad architecto dolorem corporis occaecati aliquam.	en	60	2023-09-22 18:17:27.928216	2023-09-22 18:17:27.928216	\N	\N	\N	v-neck-wide-shirt	\N
61	Printed Wrapped Blouse	Eligendi maiores sed deserunt eaque magnam laboriosam aliquam tenetur. Laudantium nostrum nobis ad voluptatum mollitia. Veritatis temporibus ducimus reiciendis quaerat pariatur soluta sed. Repudiandae ex nisi soluta libero error est delectus. Illum eaque illo numquam explicabo asperiores facere.	en	61	2023-09-22 18:17:28.105815	2023-09-22 18:17:28.105815	\N	\N	\N	printed-wrapped-blouse	\N
62	Pleated Sleeve V Neck Shirt	Sit unde distinctio non error accusamus quae corporis. Sit laboriosam deleniti eos libero voluptates odit. Necessitatibus quis hic molestiae repudiandae quidem neque.	en	62	2023-09-22 18:17:28.278687	2023-09-22 18:17:28.278687	\N	\N	\N	pleated-sleeve-v-neck-shirt	\N
63	Cotton Shirt	Tempore incidunt fugiat excepturi nihil quisquam quas minima. Porro quas nisi eos libero doloribus autem ipsum odit. Dolor delectus expedita numquam necessitatibus quo repudiandae quos saepe.	en	63	2023-09-22 18:17:28.452001	2023-09-22 18:17:28.452001	\N	\N	\N	cotton-shirt	\N
64	Blouse With Wide Flounced Sleeve	Autem error ullam voluptatibus nostrum rerum minima impedit. Impedit aperiam debitis repellat quibusdam ullam. Architecto autem itaque necessitatibus laudantium accusamus. Recusandae id et laboriosam blanditiis.	en	64	2023-09-22 18:17:28.629444	2023-09-22 18:17:28.629444	\N	\N	\N	blouse-with-wide-flounced-sleeve	\N
65	Elegant Blouse With Chocker	Natus saepe modi deserunt dolor doloribus fugiat odio. Dignissimos expedita distinctio quas delectus rem consectetur praesentium molestiae. Modi eveniet aliquid recusandae suscipit accusantium laboriosam.	en	65	2023-09-22 18:17:28.80234	2023-09-22 18:17:28.80234	\N	\N	\N	elegant-blouse-with-chocker	\N
66	Floral Shirt	Doloribus sunt officia voluptates laborum ut voluptate sequi dignissimos. Et voluptatum cupiditate expedita iste minus distinctio consequatur. Magnam vitae quisquam sit dignissimos quam nisi ullam. Nesciunt suscipit ullam eveniet voluptates dolorem necessitatibus. Odio odit quisquam eveniet illum hic magnam perferendis sit.	en	66	2023-09-22 18:17:28.974039	2023-09-22 18:17:28.974039	\N	\N	\N	floral-shirt	\N
67	Semi Sheer Shirt With Pockets	Aspernatur deserunt dolor assumenda laudantium provident alias placeat praesentium. Voluptatibus temporibus adipisci aspernatur numquam cum rerum quae illum. Adipisci odio non nostrum similique totam tempore magni. Dignissimos rem ratione atque labore facere. Ea accusamus officiis perferendis facilis eveniet similique asperiores.	en	67	2023-09-22 18:17:29.225815	2023-09-22 18:17:29.225815	\N	\N	\N	semi-sheer-shirt-with-pockets	\N
68	V Neck Shirt	Accusamus blanditiis omnis eos ab. Delectus repudiandae quod inventore minima aperiam. Quas porro pariatur a aperiam inventore quis.	en	68	2023-09-22 18:17:29.398164	2023-09-22 18:17:29.398164	\N	\N	\N	v-neck-shirt	\N
69	Printed Shirt	Suscipit ipsum blanditiis sed a odio ea. Eum sapiente delectus reprehenderit perspiciatis labore quas praesentium. Molestiae iure quibusdam est distinctio. Quidem molestias dolorem repellat architecto.	en	69	2023-09-22 18:17:29.571975	2023-09-22 18:17:29.571975	\N	\N	\N	printed-shirt	\N
70	Asymmetric Sweater With Wide Sleeves	Id molestias dolores sunt eos quam. Dignissimos tenetur natus architecto harum. Cumque sed voluptates eos iste.	en	70	2023-09-22 18:17:29.741962	2023-09-22 18:17:29.741962	\N	\N	\N	asymmetric-sweater-with-wide-sleeves	\N
71	Oversized Knitted Sweater	Modi impedit dolor in quam nisi sunt consequuntur deleniti. Fuga et ea ex nam unde repudiandae maxime. Nulla aliquid asperiores similique aut dignissimos placeat minima quia. Est necessitatibus at voluptatibus nulla voluptate. Quas minima id ipsum eius et.	en	71	2023-09-22 18:17:29.918673	2023-09-22 18:17:29.918673	\N	\N	\N	oversized-knitted-sweater	\N
72	Oversized Sweatshirt	Quam quod ea quae repudiandae expedita iusto. Totam vitae labore inventore consequuntur. Culpa exercitationem doloribus placeat dolorum. Exercitationem quae dolores commodi maxime.	en	72	2023-09-22 18:17:30.090265	2023-09-22 18:17:30.090265	\N	\N	\N	oversized-sweatshirt	\N
73	Knitted High Neck Sweater	Consequatur maxime asperiores necessitatibus iste nobis harum quis ducimus. Natus eaque est porro repellat nostrum voluptatum. Consectetur aliquid sequi quis expedita hic tempore voluptatibus iste. Similique sequi aliquam dignissimos dolorum neque ad.	en	73	2023-09-22 18:17:30.259925	2023-09-22 18:17:30.259925	\N	\N	\N	knitted-high-neck-sweater	\N
74	Knitted V Neck Sweater	Nostrum excepturi nemo maxime expedita eaque sint possimus. Voluptas nesciunt dolorum nobis non architecto reprehenderit. Blanditiis magnam eum commodi in dolorum autem. Voluptates sed consequuntur culpa illo aliquam enim. Qui quas molestias fugiat nostrum dolor.	en	74	2023-09-22 18:17:30.436704	2023-09-22 18:17:30.436704	\N	\N	\N	knitted-v-neck-sweater	\N
75	Cropped Fitted Sweater	Voluptates blanditiis praesentium inventore maxime voluptatibus mollitia ullam. Voluptatum sint error non excepturi quod odio aperiam. Facilis rerum fuga reiciendis vero odit optio natus accusamus. Praesentium excepturi dolorem quam nesciunt magni. Ab maxime voluptatibus ex dolorem quidem doloremque.	en	75	2023-09-22 18:17:30.615967	2023-09-22 18:17:30.615967	\N	\N	\N	cropped-fitted-sweater	\N
76	Crop Top With Tie	Cum quibusdam reprehenderit sapiente ad. Hic tempore neque ullam asperiores facere molestias. Quasi in adipisci aliquid officiis inventore eveniet dignissimos. Commodi officia quasi temporibus soluta.	en	76	2023-09-22 18:17:30.86783	2023-09-22 18:17:30.86783	\N	\N	\N	crop-top-with-tie	\N
77	Printed T Shirt	Quis non cumque fugit ullam ex earum. Optio nisi iure est tempora fuga inventore labore. Nostrum ut possimus repellat ipsum. Numquam facere modi doloremque sunt delectus temporibus reprehenderit. Illo labore facere provident delectus veritatis.	en	77	2023-09-22 18:17:31.039491	2023-09-22 18:17:31.039491	\N	\N	\N	printed-t-shirt	\N
78	Scrappy Top	Voluptates incidunt eius ipsa iste ullam. Maxime recusandae ipsa iste tempora eaque. Veritatis unde perferendis quidem maxime cumque amet atque facere. Neque doloremque eius soluta eos quisquam magni. Occaecati explicabo neque facere est.	en	78	2023-09-22 18:17:31.212766	2023-09-22 18:17:31.212766	\N	\N	\N	scrappy-top	\N
79	Pleated Sleeve T Shirt	Fugiat vitae ipsa aliquid quidem. Possimus quis quibusdam at voluptatum illo. Facilis libero odit ducimus suscipit. Atque magni dolore aliquam nesciunt odit maiores veniam.	en	79	2023-09-22 18:17:31.385034	2023-09-22 18:17:31.385034	\N	\N	\N	pleated-sleeve-t-shirt	\N
80	Scrappy Crop Top With Tie	Laudantium architecto beatae nisi repellat cupiditate at eaque. Magni distinctio laborum commodi eius. Fugit quaerat magnam fuga ea aliquid laborum doloribus. Autem hic cum accusamus laborum.	en	80	2023-09-22 18:17:31.557972	2023-09-22 18:17:31.557972	\N	\N	\N	scrappy-crop-top-with-tie	\N
81	Crop Top	Impedit minus neque mollitia placeat. Et dicta nobis voluptatem quo exercitationem adipisci assumenda. Eum dicta dignissimos et quasi inventore aliquam laudantium. Aliquam voluptatibus occaecati enim ratione molestiae.	en	81	2023-09-22 18:17:31.736298	2023-09-22 18:17:31.736298	\N	\N	\N	crop-top	\N
82	Loose T Shirt With Pocket Imitation	Impedit repellat natus expedita facere. Magni corporis temporibus dignissimos iste facere at. Dolorem hic velit exercitationem minus consequuntur maxime officia corrupti. Accusantium blanditiis dolorum tenetur laborum dicta commodi aliquid similique. Veritatis adipisci earum quis dignissimos quisquam.	en	82	2023-09-22 18:17:31.913099	2023-09-22 18:17:31.913099	\N	\N	\N	loose-t-shirt-with-pocket-imitation	\N
83	Sleeveless Loose Top	Eos hic odio facere nulla iste sapiente porro. Officia tempora et commodi quisquam dolorem quae sequi. Optio sit ullam debitis nemo autem.	en	83	2023-09-22 18:17:32.083856	2023-09-22 18:17:32.083856	\N	\N	\N	sleeveless-loose-top	\N
84	Basic Loose T Shirt	Aperiam corporis reiciendis quod praesentium rerum totam nam. Ut voluptatum quo ex blanditiis dignissimos. Similique iure placeat itaque aut vitae recusandae.	en	84	2023-09-22 18:17:32.260642	2023-09-22 18:17:32.260642	\N	\N	\N	basic-loose-t-shirt	\N
85	Coat With Pockets	Velit suscipit distinctio accusantium facilis qui fugiat maxime temporibus. Repellat adipisci fuga saepe rem eligendi nulla voluptatum laborum. Laboriosam corrupti nemo autem officiis minus delectus velit consequatur.	en	85	2023-09-22 18:17:32.440753	2023-09-22 18:17:32.440753	\N	\N	\N	coat-with-pockets	\N
86	Long Wool Blend Coat With Belt	Vitae velit at ea assumenda cum impedit. Consequuntur quidem neque voluptatibus ipsum. Dolorum debitis cumque veniam minus quo. Vel suscipit ut architecto ducimus est.	en	86	2023-09-22 18:17:32.69076	2023-09-22 18:17:32.69076	\N	\N	\N	long-wool-blend-coat-with-belt	\N
87	Asymmetric Coat	Fugiat facilis iure reiciendis odit quae repellendus nobis. Dolor nemo earum repudiandae minus et. Exercitationem a ullam amet hic. Perferendis praesentium vel pariatur optio atque. Eos recusandae repudiandae error temporibus est maxime.	en	87	2023-09-22 18:17:32.862153	2023-09-22 18:17:32.862153	\N	\N	\N	asymmetric-coat	\N
88	Long Coat With Belt	Cumque aspernatur exercitationem unde et ab incidunt voluptatum. Nesciunt labore saepe fuga nobis veniam. Pariatur itaque explicabo incidunt cum. Maxime blanditiis laboriosam sunt dolorem adipisci. Perspiciatis maiores est labore sunt excepturi inventore ex iure.	en	88	2023-09-22 18:17:33.040932	2023-09-22 18:17:33.040932	\N	\N	\N	long-coat-with-belt	\N
89	Down Jacket	Deserunt ratione totam enim architecto. Labore minus natus numquam culpa commodi. Odit ea ducimus quidem consectetur reprehenderit impedit aliquid. Adipisci reiciendis totam explicabo itaque quia id. Possimus modi deleniti dolores inventore dicta.	en	89	2023-09-22 18:17:33.213053	2023-09-22 18:17:33.213053	\N	\N	\N	down-jacket	\N
90	Zipped Jacket	Voluptatibus repudiandae optio fuga provident. Aspernatur eum quae enim voluptate omnis. Ratione veritatis assumenda laboriosam sapiente. Consequatur sint reiciendis non magnam aut.	en	90	2023-09-22 18:17:33.383725	2023-09-22 18:17:33.383725	\N	\N	\N	zipped-jacket	\N
91	Loose Fitted Jacket	Accusantium reiciendis natus sed quasi dolore alias voluptates hic. Architecto harum rerum dolor eaque nisi. Modi vero error molestiae officia voluptatem quae. Impedit ea cupiditate quas a.	en	91	2023-09-22 18:17:33.55212	2023-09-22 18:17:33.55212	\N	\N	\N	loose-fitted-jacket	\N
92	Double Breasted Jacket	Eligendi cumque ad aliquam delectus. Laboriosam doloribus numquam quas ab labore fugit. Earum magni quisquam tempore beatae.	en	92	2023-09-22 18:17:33.722627	2023-09-22 18:17:33.722627	\N	\N	\N	double-breasted-jacket	\N
93	Leather Biker Jacket	Fugit molestias vitae id pariatur assumenda. Perspiciatis architecto sunt labore consequuntur amet quos voluptatum. Expedita necessitatibus provident rem soluta perferendis. Nulla officiis impedit alias harum quidem.	en	93	2023-09-22 18:17:33.895814	2023-09-22 18:17:33.895814	\N	\N	\N	leather-biker-jacket	\N
94	Wool Blend Coat With Belt	Quibusdam ad atque sapiente asperiores laudantium omnis accusamus. Voluptas fuga facere debitis numquam consequatur non. Exercitationem omnis error tempore ipsa hic. Tenetur architecto consequatur error minima odio.	en	94	2023-09-22 18:17:34.067035	2023-09-22 18:17:34.067035	\N	\N	\N	wool-blend-coat-with-belt	\N
95	Denim Hooded Jacket	Non vel consequatur ea odit praesentium nesciunt quam. Perferendis consectetur blanditiis quam esse fuga odit dolor. Dolor distinctio aliquid quo illum adipisci. Illo architecto repellat neque voluptates pariatur.	en	95	2023-09-22 18:17:34.240655	2023-09-22 18:17:34.240655	\N	\N	\N	denim-hooded-jacket	\N
96	Bomber Jacket	Asperiores facilis eligendi accusantium tenetur. Voluptate qui reprehenderit adipisci porro. Quasi alias minus perspiciatis maxime id asperiores. Perferendis consectetur sequi velit quidem tenetur officiis.	en	96	2023-09-22 18:17:34.499268	2023-09-22 18:17:34.499268	\N	\N	\N	bomber-jacket	\N
97	Sports Bra Low Support	Eaque cumque dolores exercitationem ducimus dicta. Magni provident accusantium delectus aliquam sequi. Alias omnis ipsum inventore eos.	en	97	2023-09-22 18:17:34.67623	2023-09-22 18:17:34.67623	\N	\N	\N	sports-bra-low-support	\N
98	Long Sleeves Yoga Crop Top	Repellendus est quisquam officia dignissimos. Explicabo soluta dolores voluptatibus laborum eveniet in. Impedit nihil reiciendis asperiores corrupti quasi incidunt dignissimos.	en	98	2023-09-22 18:17:34.853832	2023-09-22 18:17:34.853832	\N	\N	\N	long-sleeves-yoga-crop-top	\N
99	Oversize T Shirt Wrapped On Back	Reprehenderit magnam corporis alias minima. Temporibus magni aut a aliquid nobis itaque. Mollitia placeat ullam aut fugiat.	en	99	2023-09-22 18:17:35.03315	2023-09-22 18:17:35.03315	\N	\N	\N	oversize-t-shirt-wrapped-on-back	\N
100	Long Sleeves Crop Top	Culpa animi recusandae aspernatur commodi quidem illo deserunt architecto. Laborum harum magnam fugit asperiores. Reprehenderit fugiat eaque repellat recusandae doloremque. Dolor officiis odio perferendis odit. Deleniti tenetur modi aut magnam.	en	100	2023-09-22 18:17:35.21318	2023-09-22 18:17:35.21318	\N	\N	\N	long-sleeves-crop-top	\N
101	Laced Crop Top	Quos id perferendis officia omnis at minima. Sunt possimus expedita ab suscipit excepturi ut. Illo aspernatur dignissimos ducimus ut. Necessitatibus beatae tenetur optio qui in tempore veritatis et.	en	101	2023-09-22 18:17:35.393428	2023-09-22 18:17:35.393428	\N	\N	\N	laced-crop-top	\N
102	Sports Bra Medium Support	Eius occaecati nobis tempora eligendi voluptates quos quidem atque. Saepe iusto praesentium at eveniet suscipit minima soluta. Ratione nesciunt ipsa ex quis dolore cum dolores nobis. Expedita non iusto deserunt aspernatur esse impedit id blanditiis. Nulla repudiandae laborum dignissimos voluptatibus et reiciendis.	en	102	2023-09-22 18:17:35.567173	2023-09-22 18:17:35.567173	\N	\N	\N	sports-bra-medium-support	\N
103	Sports Bra	Harum ipsam beatae ipsum nobis facilis rerum. Aliquam nihil qui fuga cupiditate unde quaerat ipsa. Molestias dolore laboriosam ea provident reprehenderit nam et fugit.	en	103	2023-09-22 18:17:35.745645	2023-09-22 18:17:35.745645	\N	\N	\N	sports-bra	\N
104	Sport Cropp Top	Nisi expedita alias ratione necessitatibus. Repudiandae ipsa explicabo laboriosam odio. Enim omnis tempora delectus sequi debitis.	en	104	2023-09-22 18:17:35.924184	2023-09-22 18:17:35.924184	\N	\N	\N	sport-cropp-top	\N
105	Running Sweatshirt	Praesentium incidunt repellendus eaque quaerat. Blanditiis eius odit suscipit eligendi unde. Quis laboriosam molestiae nesciunt facilis id natus nisi iusto. Vero placeat officia facere incidunt. Repellendus unde soluta deserunt commodi.	en	105	2023-09-22 18:17:36.101689	2023-09-22 18:17:36.101689	\N	\N	\N	running-sweatshirt	\N
106	Lightweight Running Jacket	Amet velit dignissimos architecto vel blanditiis temporibus. Quae rem quos esse incidunt. Optio consectetur sequi enim distinctio similique. In architecto quos pariatur illum accusamus impedit esse soluta. Quae cum laboriosam voluptatibus placeat qui.	en	106	2023-09-22 18:17:36.35993	2023-09-22 18:17:36.35993	\N	\N	\N	lightweight-running-jacket	\N
107	Oversize Sweatshirt	Esse itaque voluptatem ipsum reiciendis earum dolorum vitae. Excepturi harum ad rem explicabo dolorem commodi aliquid quisquam. Aliquid fuga repellendus temporibus occaecati. Labore ut veritatis autem praesentium distinctio commodi repellat.	en	107	2023-09-22 18:17:36.542171	2023-09-22 18:17:36.542171	\N	\N	\N	oversize-sweatshirt	\N
108	Sport Windproof Jacket	Pariatur explicabo cupiditate dolor facilis perspiciatis amet et voluptates. Voluptatibus libero minima soluta culpa rem molestiae excepturi. Deserunt dolores hic veniam animi omnis incidunt. Voluptates fugiat id ut corporis ratione porro aliquam.	en	108	2023-09-22 18:17:36.720638	2023-09-22 18:17:36.720638	\N	\N	\N	sport-windproof-jacket	\N
109	Sport Waistcoat	Facilis saepe doloremque odio cupiditate. Possimus eos explicabo alias nulla ratione cupiditate. Quia aspernatur vero omnis sit iusto eos voluptas.	en	109	2023-09-22 18:17:36.896767	2023-09-22 18:17:36.896767	\N	\N	\N	sport-waistcoat	\N
110	Shined Pants	Perspiciatis ab alias tempora doloremque. Nihil maiores dicta soluta nam unde. Libero in quia ab molestias distinctio nostrum voluptates nulla.	en	110	2023-09-22 18:17:37.069749	2023-09-22 18:17:37.069749	\N	\N	\N	shined-pants	\N
111	Short Pants	Eum occaecati at velit consequatur. Aliquid illum qui unde atque nobis consequatur. Quam explicabo voluptate eos molestiae similique amet. Quam dignissimos voluptatum deleniti eveniet debitis. Sint quis harum hic nulla sequi ab perspiciatis iusto.	en	111	2023-09-22 18:17:37.247311	2023-09-22 18:17:37.247311	\N	\N	\N	short-pants	\N
112	Printed Pants With Holes	Id nam modi vero sapiente quod. Aperiam corporis qui sunt tenetur similique quibusdam praesentium est. Officiis culpa temporibus labore sapiente magni cum numquam. Alias veniam doloremque dolores quidem facere esse atque quisquam.	en	112	2023-09-22 18:17:37.422535	2023-09-22 18:17:37.422535	\N	\N	\N	printed-pants-with-holes	\N
113	Pants	Beatae labore ratione inventore nam autem. Recusandae iusto id delectus cumque possimus. Sunt at omnis libero voluptatum. Laudantium neque accusantium nihil dolores.	en	113	2023-09-22 18:17:37.599149	2023-09-22 18:17:37.599149	\N	\N	\N	pants	\N
114	Printed Pants	Nostrum voluptates eum molestiae tempore facere maxime voluptatem. Distinctio aspernatur quis ipsum recusandae odit voluptatem. Voluptates odit debitis asperiores cumque. In sit nostrum saepe error ad. Expedita explicabo modi incidunt occaecati facere.	en	114	2023-09-22 18:17:37.770786	2023-09-22 18:17:37.770786	\N	\N	\N	printed-pants	\N
115	High Waist Pants With Pockets	Velit assumenda ducimus odit eveniet. Occaecati ullam ut expedita repellendus. Dicta ipsam consequuntur porro numquam hic accusantium. Reprehenderit quaerat quod natus eaque exercitationem. Quidem sequi maxime optio labore voluptate sapiente quos eum.	en	115	2023-09-22 18:17:37.942018	2023-09-22 18:17:37.942018	\N	\N	\N	high-waist-pants-with-pockets	\N
116	High Waist Pants	Suscipit minus distinctio assumenda ab dicta voluptatum maxime totam. Et quidem voluptates nemo perspiciatis. Porro excepturi animi ducimus saepe harum. Delectus excepturi debitis quas vel illo. Cumque maiores cum sunt nobis ab possimus eos molestias.	en	116	2023-09-22 18:17:38.195006	2023-09-22 18:17:38.195006	\N	\N	\N	high-waist-pants	\N
\.


--
-- Name: spree_product_translations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_product_translations_id_seq', 116, true);


--
-- Data for Name: spree_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_products (id, name, description, available_on, deleted_at, slug, meta_description, meta_keywords, tax_category_id, shipping_category_id, created_at, updated_at, promotionable, meta_title, discontinue_on, public_metadata, private_metadata, status, make_active_at) FROM stdin;
5	\N	\N	2023-09-22 18:17:17.631023	\N	\N	\N	\N	1	1	2023-09-22 18:17:17.684232	2023-09-22 18:18:21.203284	t	\N	\N	\N	\N	active	2023-09-22 18:17:17.631036
10	\N	\N	2023-09-22 18:17:18.592263	\N	\N	\N	\N	1	1	2023-09-22 18:17:18.642924	2023-09-22 18:18:28.355541	t	\N	\N	\N	\N	active	2023-09-22 18:17:18.592275
7	\N	\N	2023-09-22 18:17:18.059178	\N	\N	\N	\N	1	1	2023-09-22 18:17:18.116547	2023-09-22 18:18:21.33816	t	\N	\N	\N	\N	active	2023-09-22 18:17:18.059189
8	\N	\N	2023-09-22 18:17:18.232543	\N	\N	\N	\N	1	1	2023-09-22 18:17:18.292786	2023-09-22 18:18:21.397236	t	\N	\N	\N	\N	active	2023-09-22 18:17:18.232556
14	\N	\N	2023-09-22 18:17:19.279403	\N	\N	\N	\N	1	1	2023-09-22 18:17:19.337408	2023-09-22 18:18:21.708137	t	\N	\N	\N	\N	active	2023-09-22 18:17:19.279415
15	\N	\N	2023-09-22 18:17:19.453391	\N	\N	\N	\N	1	1	2023-09-22 18:17:19.506863	2023-09-22 18:18:21.772689	t	\N	\N	\N	\N	active	2023-09-22 18:17:19.453403
19	\N	\N	2023-09-22 18:17:20.220319	\N	\N	\N	\N	1	1	2023-09-22 18:17:20.276426	2023-09-22 18:18:22.022464	t	\N	\N	\N	\N	active	2023-09-22 18:17:20.220331
1	\N	\N	2023-09-22 18:17:16.8692	\N	\N	\N	\N	1	1	2023-09-22 18:17:16.957594	2023-09-22 18:18:20.957047	t	\N	\N	\N	\N	active	2023-09-22 18:17:16.869216
20	\N	\N	2023-09-22 18:17:20.393749	\N	\N	\N	\N	1	1	2023-09-22 18:17:20.451615	2023-09-22 18:18:22.082877	t	\N	\N	\N	\N	active	2023-09-22 18:17:20.393762
2	\N	\N	2023-09-22 18:17:17.088776	\N	\N	\N	\N	1	1	2023-09-22 18:17:17.149338	2023-09-22 18:18:21.006972	t	\N	\N	\N	\N	active	2023-09-22 18:17:17.088788
21	\N	\N	2023-09-22 18:17:20.577565	\N	\N	\N	\N	1	1	2023-09-22 18:17:20.630176	2023-09-22 18:18:22.150157	t	\N	\N	\N	\N	active	2023-09-22 18:17:20.577576
3	\N	\N	2023-09-22 18:17:17.272774	\N	\N	\N	\N	1	1	2023-09-22 18:17:17.32943	2023-09-22 18:18:21.079168	t	\N	\N	\N	\N	active	2023-09-22 18:17:17.272786
23	\N	\N	2023-09-22 18:17:20.920724	\N	\N	\N	\N	1	1	2023-09-22 18:17:20.978477	2023-09-22 18:18:22.272133	t	\N	\N	\N	\N	active	2023-09-22 18:17:20.920736
4	\N	\N	2023-09-22 18:17:17.453567	\N	\N	\N	\N	1	1	2023-09-22 18:17:17.511843	2023-09-22 18:18:21.142483	t	\N	\N	\N	\N	active	2023-09-22 18:17:17.453579
28	\N	\N	2023-09-22 18:17:21.886712	\N	\N	\N	\N	1	1	2023-09-22 18:17:21.949402	2023-09-22 18:18:22.70167	t	\N	\N	\N	\N	active	2023-09-22 18:17:21.886724
29	\N	\N	2023-09-22 18:17:22.068784	\N	\N	\N	\N	1	1	2023-09-22 18:17:22.127697	2023-09-22 18:18:22.768733	t	\N	\N	\N	\N	active	2023-09-22 18:17:22.068796
30	\N	\N	2023-09-22 18:17:22.246061	\N	\N	\N	\N	1	1	2023-09-22 18:17:22.304022	2023-09-22 18:18:22.831325	t	\N	\N	\N	\N	active	2023-09-22 18:17:22.246073
31	\N	\N	2023-09-22 18:17:22.424352	\N	\N	\N	\N	1	1	2023-09-22 18:17:22.477074	2023-09-22 18:18:22.896563	t	\N	\N	\N	\N	active	2023-09-22 18:17:22.424363
33	\N	\N	2023-09-22 18:17:22.772492	\N	\N	\N	\N	1	1	2023-09-22 18:17:22.829997	2023-09-22 18:18:23.028999	t	\N	\N	\N	\N	active	2023-09-22 18:17:22.772519
34	\N	\N	2023-09-22 18:17:22.946445	\N	\N	\N	\N	1	1	2023-09-22 18:17:23.003564	2023-09-22 18:18:23.086497	t	\N	\N	\N	\N	active	2023-09-22 18:17:22.946457
35	\N	\N	2023-09-22 18:17:23.121183	\N	\N	\N	\N	1	1	2023-09-22 18:17:23.179871	2023-09-22 18:18:23.149946	t	\N	\N	\N	\N	active	2023-09-22 18:17:23.121195
39	\N	\N	2023-09-22 18:17:23.929246	\N	\N	\N	\N	1	1	2023-09-22 18:17:23.98667	2023-09-22 18:18:23.408141	t	\N	\N	\N	\N	active	2023-09-22 18:17:23.929263
44	\N	\N	2023-09-22 18:17:24.835884	\N	\N	\N	\N	1	1	2023-09-22 18:17:24.892295	2023-09-22 18:18:23.726328	t	\N	\N	\N	\N	active	2023-09-22 18:17:24.835898
46	\N	\N	2023-09-22 18:17:25.197052	\N	\N	\N	\N	1	1	2023-09-22 18:17:25.269459	2023-09-22 18:18:23.852077	t	\N	\N	\N	\N	active	2023-09-22 18:17:25.197064
47	\N	\N	2023-09-22 18:17:25.457363	\N	\N	\N	\N	1	1	2023-09-22 18:17:25.510781	2023-09-22 18:18:23.919851	t	\N	\N	\N	\N	active	2023-09-22 18:17:25.457375
48	\N	\N	2023-09-22 18:17:25.629381	\N	\N	\N	\N	1	1	2023-09-22 18:17:25.689101	2023-09-22 18:18:23.990314	t	\N	\N	\N	\N	active	2023-09-22 18:17:25.629392
50	\N	\N	2023-09-22 18:17:25.997923	\N	\N	\N	\N	1	1	2023-09-22 18:17:26.058685	2023-09-22 18:18:24.117491	t	\N	\N	\N	\N	active	2023-09-22 18:17:25.997935
51	\N	\N	2023-09-22 18:17:26.178154	\N	\N	\N	\N	1	1	2023-09-22 18:17:26.234838	2023-09-22 18:18:24.184127	t	\N	\N	\N	\N	active	2023-09-22 18:17:26.178165
54	\N	\N	2023-09-22 18:17:26.742762	\N	\N	\N	\N	1	1	2023-09-22 18:17:26.795066	2023-09-22 18:18:24.371192	t	\N	\N	\N	\N	active	2023-09-22 18:17:26.742776
56	\N	\N	2023-09-22 18:17:27.091669	\N	\N	\N	\N	1	1	2023-09-22 18:17:27.144615	2023-09-22 18:18:24.494819	t	\N	\N	\N	\N	active	2023-09-22 18:17:27.09168
57	\N	\N	2023-09-22 18:17:27.342764	\N	\N	\N	\N	1	1	2023-09-22 18:17:27.401983	2023-09-22 18:18:24.555954	t	\N	\N	\N	\N	active	2023-09-22 18:17:27.342775
62	\N	\N	2023-09-22 18:17:28.218725	\N	\N	\N	\N	1	1	2023-09-22 18:17:28.276683	2023-09-22 18:18:24.806065	t	\N	\N	\N	\N	active	2023-09-22 18:17:28.218737
66	\N	\N	2023-09-22 18:17:28.912396	\N	\N	\N	\N	1	1	2023-09-22 18:17:28.964035	2023-09-22 18:18:25.060443	t	\N	\N	\N	\N	active	2023-09-22 18:17:28.912407
67	\N	\N	2023-09-22 18:17:29.169426	\N	\N	\N	\N	1	1	2023-09-22 18:17:29.223889	2023-09-22 18:18:25.125785	t	\N	\N	\N	\N	active	2023-09-22 18:17:29.169437
72	\N	\N	2023-09-22 18:17:30.030615	\N	\N	\N	\N	1	1	2023-09-22 18:17:30.088252	2023-09-22 18:18:25.429776	t	\N	\N	\N	\N	active	2023-09-22 18:17:30.030628
73	\N	\N	2023-09-22 18:17:30.201278	\N	\N	\N	\N	1	1	2023-09-22 18:17:30.258008	2023-09-22 18:18:25.493854	t	\N	\N	\N	\N	active	2023-09-22 18:17:30.201289
77	\N	\N	2023-09-22 18:17:30.986951	\N	\N	\N	\N	1	1	2023-09-22 18:17:31.037738	2023-09-22 18:18:25.752401	t	\N	\N	\N	\N	active	2023-09-22 18:17:30.986962
61	\N	\N	2023-09-22 18:17:28.049581	\N	\N	\N	\N	1	1	2023-09-22 18:17:28.103704	2023-09-22 18:18:28.296149	t	\N	\N	\N	\N	active	2023-09-22 18:17:28.049594
110	\N	\N	2023-09-22 18:17:37.011937	\N	\N	\N	\N	1	1	2023-09-22 18:17:37.067602	2023-09-22 18:18:27.854263	t	\N	\N	\N	\N	active	2023-09-22 18:17:37.011949
116	\N	\N	2023-09-22 18:17:38.055109	\N	\N	\N	\N	1	1	2023-09-22 18:17:38.19277	2023-09-22 18:18:27.913922	t	\N	\N	\N	\N	active	2023-09-22 18:17:38.055121
115	\N	\N	2023-09-22 18:17:37.881668	\N	\N	\N	\N	1	1	2023-09-22 18:17:37.940042	2023-09-22 18:18:27.974491	t	\N	\N	\N	\N	active	2023-09-22 18:17:37.881681
11	\N	\N	2023-09-22 18:17:18.764715	\N	\N	\N	\N	1	1	2023-09-22 18:17:18.819207	2023-09-22 18:18:21.523723	t	\N	\N	\N	\N	active	2023-09-22 18:17:18.764727
114	\N	\N	2023-09-22 18:17:37.714567	\N	\N	\N	\N	1	1	2023-09-22 18:17:37.768866	2023-09-22 18:18:28.039465	t	\N	\N	\N	\N	active	2023-09-22 18:17:37.714579
16	\N	\N	2023-09-22 18:17:19.624724	\N	\N	\N	\N	1	1	2023-09-22 18:17:19.692527	2023-09-22 18:18:21.832905	t	\N	\N	\N	\N	active	2023-09-22 18:17:19.624736
113	\N	\N	2023-09-22 18:17:37.546665	\N	\N	\N	\N	1	1	2023-09-22 18:17:37.597469	2023-09-22 18:18:28.102372	t	\N	\N	\N	\N	active	2023-09-22 18:17:37.546677
112	\N	\N	2023-09-22 18:17:37.368255	\N	\N	\N	\N	1	1	2023-09-22 18:17:37.420945	2023-09-22 18:18:28.167215	t	\N	\N	\N	\N	active	2023-09-22 18:17:37.368267
111	\N	\N	2023-09-22 18:17:37.187802	\N	\N	\N	\N	1	1	2023-09-22 18:17:37.245508	2023-09-22 18:18:28.227551	t	\N	\N	\N	\N	active	2023-09-22 18:17:37.187814
25	\N	\N	2023-09-22 18:17:21.275447	\N	\N	\N	\N	1	1	2023-09-22 18:17:21.331299	2023-09-22 18:18:22.507111	t	\N	\N	\N	\N	active	2023-09-22 18:17:21.27546
32	\N	\N	2023-09-22 18:17:22.601427	\N	\N	\N	\N	1	1	2023-09-22 18:17:22.656725	2023-09-22 18:18:22.964647	t	\N	\N	\N	\N	active	2023-09-22 18:17:22.601439
43	\N	\N	2023-09-22 18:17:24.650753	\N	\N	\N	\N	1	1	2023-09-22 18:17:24.710575	2023-09-22 18:18:23.659749	t	\N	\N	\N	\N	active	2023-09-22 18:17:24.650764
58	\N	\N	2023-09-22 18:17:27.523206	\N	\N	\N	\N	1	1	2023-09-22 18:17:27.582838	2023-09-22 18:18:24.625009	t	\N	\N	\N	\N	active	2023-09-22 18:17:27.523218
60	\N	\N	2023-09-22 18:17:27.875019	\N	\N	\N	\N	1	1	2023-09-22 18:17:27.925747	2023-09-22 18:18:24.742031	t	\N	\N	\N	\N	active	2023-09-22 18:17:27.875032
71	\N	\N	2023-09-22 18:17:29.86219	\N	\N	\N	\N	1	1	2023-09-22 18:17:29.916797	2023-09-22 18:18:25.369732	t	\N	\N	\N	\N	active	2023-09-22 18:17:29.862202
78	\N	\N	2023-09-22 18:17:31.153046	\N	\N	\N	\N	1	1	2023-09-22 18:17:31.210832	2023-09-22 18:18:25.814107	t	\N	\N	\N	\N	active	2023-09-22 18:17:31.153057
79	\N	\N	2023-09-22 18:17:31.326781	\N	\N	\N	\N	1	1	2023-09-22 18:17:31.383308	2023-09-22 18:18:25.872043	t	\N	\N	\N	\N	active	2023-09-22 18:17:31.326794
80	\N	\N	2023-09-22 18:17:31.499632	\N	\N	\N	\N	1	1	2023-09-22 18:17:31.555689	2023-09-22 18:18:25.937532	t	\N	\N	\N	\N	active	2023-09-22 18:17:31.499647
81	\N	\N	2023-09-22 18:17:31.68064	\N	\N	\N	\N	1	1	2023-09-22 18:17:31.733727	2023-09-22 18:18:26.002274	t	\N	\N	\N	\N	active	2023-09-22 18:17:31.680652
82	\N	\N	2023-09-22 18:17:31.858436	\N	\N	\N	\N	1	1	2023-09-22 18:17:31.911281	2023-09-22 18:18:26.066402	t	\N	\N	\N	\N	active	2023-09-22 18:17:31.858448
85	\N	\N	2023-09-22 18:17:32.38006	\N	\N	\N	\N	1	1	2023-09-22 18:17:32.438381	2023-09-22 18:18:26.257527	t	\N	\N	\N	\N	active	2023-09-22 18:17:32.380073
86	\N	\N	2023-09-22 18:17:32.554169	\N	\N	\N	\N	1	1	2023-09-22 18:17:32.688059	2023-09-22 18:18:26.314574	t	\N	\N	\N	\N	active	2023-09-22 18:17:32.554181
87	\N	\N	2023-09-22 18:17:32.810139	\N	\N	\N	\N	1	1	2023-09-22 18:17:32.86026	2023-09-22 18:18:26.375348	t	\N	\N	\N	\N	active	2023-09-22 18:17:32.810151
88	\N	\N	2023-09-22 18:17:32.984619	\N	\N	\N	\N	1	1	2023-09-22 18:17:33.039128	2023-09-22 18:18:26.442864	t	\N	\N	\N	\N	active	2023-09-22 18:17:32.984633
89	\N	\N	2023-09-22 18:17:33.152803	\N	\N	\N	\N	1	1	2023-09-22 18:17:33.210978	2023-09-22 18:18:26.504252	t	\N	\N	\N	\N	active	2023-09-22 18:17:33.152816
90	\N	\N	2023-09-22 18:17:33.325521	\N	\N	\N	\N	1	1	2023-09-22 18:17:33.381514	2023-09-22 18:18:26.565224	t	\N	\N	\N	\N	active	2023-09-22 18:17:33.325532
91	\N	\N	2023-09-22 18:17:33.498213	\N	\N	\N	\N	1	1	2023-09-22 18:17:33.549845	2023-09-22 18:18:26.6278	t	\N	\N	\N	\N	active	2023-09-22 18:17:33.498225
93	\N	\N	2023-09-22 18:17:33.841536	\N	\N	\N	\N	1	1	2023-09-22 18:17:33.893829	2023-09-22 18:18:26.754118	t	\N	\N	\N	\N	active	2023-09-22 18:17:33.841548
94	\N	\N	2023-09-22 18:17:34.006244	\N	\N	\N	\N	1	1	2023-09-22 18:17:34.064935	2023-09-22 18:18:26.815464	t	\N	\N	\N	\N	active	2023-09-22 18:17:34.006257
95	\N	\N	2023-09-22 18:17:34.180867	\N	\N	\N	\N	1	1	2023-09-22 18:17:34.238569	2023-09-22 18:18:26.882223	t	\N	\N	\N	\N	active	2023-09-22 18:17:34.18088
96	\N	\N	2023-09-22 18:17:34.359394	\N	\N	\N	\N	1	1	2023-09-22 18:17:34.497024	2023-09-22 18:18:26.948898	t	\N	\N	\N	\N	active	2023-09-22 18:17:34.359407
97	\N	\N	2023-09-22 18:17:34.619724	\N	\N	\N	\N	1	1	2023-09-22 18:17:34.672214	2023-09-22 18:18:27.010706	t	\N	\N	\N	\N	active	2023-09-22 18:17:34.619737
98	\N	\N	2023-09-22 18:17:34.797297	\N	\N	\N	\N	1	1	2023-09-22 18:17:34.85201	2023-09-22 18:18:27.07593	t	\N	\N	\N	\N	active	2023-09-22 18:17:34.797308
99	\N	\N	2023-09-22 18:17:34.972848	\N	\N	\N	\N	1	1	2023-09-22 18:17:35.031096	2023-09-22 18:18:27.142816	t	\N	\N	\N	\N	active	2023-09-22 18:17:34.972861
100	\N	\N	2023-09-22 18:17:35.153356	\N	\N	\N	\N	1	1	2023-09-22 18:17:35.21138	2023-09-22 18:18:27.203334	t	\N	\N	\N	\N	active	2023-09-22 18:17:35.153368
103	\N	\N	2023-09-22 18:17:35.689822	\N	\N	\N	\N	1	1	2023-09-22 18:17:35.743532	2023-09-22 18:18:27.396609	t	\N	\N	\N	\N	active	2023-09-22 18:17:35.689834
105	\N	\N	2023-09-22 18:17:36.041035	\N	\N	\N	\N	1	1	2023-09-22 18:17:36.099677	2023-09-22 18:18:27.519815	t	\N	\N	\N	\N	active	2023-09-22 18:17:36.041047
106	\N	\N	2023-09-22 18:17:36.220123	\N	\N	\N	\N	1	1	2023-09-22 18:17:36.357479	2023-09-22 18:18:27.593268	t	\N	\N	\N	\N	active	2023-09-22 18:17:36.220135
107	\N	\N	2023-09-22 18:17:36.484	\N	\N	\N	\N	1	1	2023-09-22 18:17:36.539934	2023-09-22 18:18:27.659398	t	\N	\N	\N	\N	active	2023-09-22 18:17:36.484014
92	\N	\N	2023-09-22 18:17:33.670163	\N	\N	\N	\N	1	1	2023-09-22 18:17:33.72095	2023-09-22 18:18:26.692666	t	\N	\N	\N	\N	active	2023-09-22 18:17:33.670178
101	\N	\N	2023-09-22 18:17:35.335023	\N	\N	\N	\N	1	1	2023-09-22 18:17:35.390763	2023-09-22 18:18:27.267619	t	\N	\N	\N	\N	active	2023-09-22 18:17:35.335035
102	\N	\N	2023-09-22 18:17:35.514421	\N	\N	\N	\N	1	1	2023-09-22 18:17:35.565419	2023-09-22 18:18:27.333059	t	\N	\N	\N	\N	active	2023-09-22 18:17:35.514434
104	\N	\N	2023-09-22 18:17:35.863816	\N	\N	\N	\N	1	1	2023-09-22 18:17:35.922233	2023-09-22 18:18:27.459658	t	\N	\N	\N	\N	active	2023-09-22 18:17:35.863829
108	\N	\N	2023-09-22 18:17:36.663837	\N	\N	\N	\N	1	1	2023-09-22 18:17:36.718812	2023-09-22 18:18:27.720678	t	\N	\N	\N	\N	active	2023-09-22 18:17:36.663849
6	\N	\N	2023-09-22 18:17:17.805296	\N	\N	\N	\N	1	1	2023-09-22 18:17:17.855049	2023-09-22 18:18:21.272096	t	\N	\N	\N	\N	active	2023-09-22 18:17:17.805309
9	\N	\N	2023-09-22 18:17:18.408935	\N	\N	\N	\N	1	1	2023-09-22 18:17:18.471537	2023-09-22 18:18:21.458136	t	\N	\N	\N	\N	active	2023-09-22 18:17:18.408948
109	\N	\N	2023-09-22 18:17:36.836415	\N	\N	\N	\N	1	1	2023-09-22 18:17:36.894773	2023-09-22 18:18:27.784918	t	\N	\N	\N	\N	active	2023-09-22 18:17:36.836428
12	\N	\N	2023-09-22 18:17:18.934583	\N	\N	\N	\N	1	1	2023-09-22 18:17:18.992353	2023-09-22 18:18:21.583022	t	\N	\N	\N	\N	active	2023-09-22 18:17:18.934597
13	\N	\N	2023-09-22 18:17:19.110042	\N	\N	\N	\N	1	1	2023-09-22 18:17:19.167621	2023-09-22 18:18:21.642667	t	\N	\N	\N	\N	active	2023-09-22 18:17:19.110054
17	\N	\N	2023-09-22 18:17:19.87713	\N	\N	\N	\N	1	1	2023-09-22 18:17:19.932885	2023-09-22 18:18:21.892729	t	\N	\N	\N	\N	active	2023-09-22 18:17:19.877142
18	\N	\N	2023-09-22 18:17:20.04449	\N	\N	\N	\N	1	1	2023-09-22 18:17:20.104243	2023-09-22 18:18:21.95949	t	\N	\N	\N	\N	active	2023-09-22 18:17:20.044503
22	\N	\N	2023-09-22 18:17:20.749298	\N	\N	\N	\N	1	1	2023-09-22 18:17:20.802728	2023-09-22 18:18:22.212965	t	\N	\N	\N	\N	active	2023-09-22 18:17:20.74931
24	\N	\N	2023-09-22 18:17:21.09744	\N	\N	\N	\N	1	1	2023-09-22 18:17:21.158034	2023-09-22 18:18:22.383956	t	\N	\N	\N	\N	active	2023-09-22 18:17:21.097453
26	\N	\N	2023-09-22 18:17:21.45017	\N	\N	\N	\N	1	1	2023-09-22 18:17:21.583699	2023-09-22 18:18:22.5728	t	\N	\N	\N	\N	active	2023-09-22 18:17:21.450183
27	\N	\N	2023-09-22 18:17:21.71285	\N	\N	\N	\N	1	1	2023-09-22 18:17:21.767817	2023-09-22 18:18:22.631821	t	\N	\N	\N	\N	active	2023-09-22 18:17:21.712864
36	\N	\N	2023-09-22 18:17:23.300073	\N	\N	\N	\N	1	1	2023-09-22 18:17:23.437063	2023-09-22 18:18:23.219585	t	\N	\N	\N	\N	active	2023-09-22 18:17:23.300085
37	\N	\N	2023-09-22 18:17:23.565226	\N	\N	\N	\N	1	1	2023-09-22 18:17:23.619167	2023-09-22 18:18:23.28293	t	\N	\N	\N	\N	active	2023-09-22 18:17:23.565239
38	\N	\N	2023-09-22 18:17:23.747715	\N	\N	\N	\N	1	1	2023-09-22 18:17:23.801979	2023-09-22 18:18:23.342393	t	\N	\N	\N	\N	active	2023-09-22 18:17:23.747727
40	\N	\N	2023-09-22 18:17:24.10804	\N	\N	\N	\N	1	1	2023-09-22 18:17:24.168875	2023-09-22 18:18:23.473439	t	\N	\N	\N	\N	active	2023-09-22 18:17:24.108053
41	\N	\N	2023-09-22 18:17:24.291754	\N	\N	\N	\N	1	1	2023-09-22 18:17:24.349899	2023-09-22 18:18:23.534589	t	\N	\N	\N	\N	active	2023-09-22 18:17:24.291767
42	\N	\N	2023-09-22 18:17:24.473395	\N	\N	\N	\N	1	1	2023-09-22 18:17:24.531281	2023-09-22 18:18:23.594303	t	\N	\N	\N	\N	active	2023-09-22 18:17:24.473409
45	\N	\N	2023-09-22 18:17:25.013941	\N	\N	\N	\N	1	1	2023-09-22 18:17:25.069137	2023-09-22 18:18:23.788925	t	\N	\N	\N	\N	active	2023-09-22 18:17:25.013953
49	\N	\N	2023-09-22 18:17:25.811485	\N	\N	\N	\N	1	1	2023-09-22 18:17:25.873304	2023-09-22 18:18:24.054752	t	\N	\N	\N	\N	active	2023-09-22 18:17:25.811498
52	\N	\N	2023-09-22 18:17:26.357283	\N	\N	\N	\N	1	1	2023-09-22 18:17:26.437994	2023-09-22 18:18:24.242905	t	\N	\N	\N	\N	active	2023-09-22 18:17:26.357302
53	\N	\N	2023-09-22 18:17:26.56466	\N	\N	\N	\N	1	1	2023-09-22 18:17:26.617623	2023-09-22 18:18:24.298672	t	\N	\N	\N	\N	active	2023-09-22 18:17:26.564671
55	\N	\N	2023-09-22 18:17:26.917331	\N	\N	\N	\N	1	1	2023-09-22 18:17:26.971045	2023-09-22 18:18:24.434546	t	\N	\N	\N	\N	active	2023-09-22 18:17:26.917342
59	\N	\N	2023-09-22 18:17:27.700611	\N	\N	\N	\N	1	1	2023-09-22 18:17:27.754052	2023-09-22 18:18:24.686082	t	\N	\N	\N	\N	active	2023-09-22 18:17:27.700623
63	\N	\N	2023-09-22 18:17:28.390076	\N	\N	\N	\N	1	1	2023-09-22 18:17:28.449584	2023-09-22 18:18:24.875435	t	\N	\N	\N	\N	active	2023-09-22 18:17:28.390089
64	\N	\N	2023-09-22 18:17:28.569573	\N	\N	\N	\N	1	1	2023-09-22 18:17:28.627011	2023-09-22 18:18:24.936412	t	\N	\N	\N	\N	active	2023-09-22 18:17:28.569586
65	\N	\N	2023-09-22 18:17:28.746027	\N	\N	\N	\N	1	1	2023-09-22 18:17:28.800426	2023-09-22 18:18:24.995627	t	\N	\N	\N	\N	active	2023-09-22 18:17:28.746039
68	\N	\N	2023-09-22 18:17:29.338527	\N	\N	\N	\N	1	1	2023-09-22 18:17:29.396275	2023-09-22 18:18:25.185978	t	\N	\N	\N	\N	active	2023-09-22 18:17:29.33854
69	\N	\N	2023-09-22 18:17:29.513324	\N	\N	\N	\N	1	1	2023-09-22 18:17:29.569413	2023-09-22 18:18:25.245086	t	\N	\N	\N	\N	active	2023-09-22 18:17:29.513336
70	\N	\N	2023-09-22 18:17:29.68655	\N	\N	\N	\N	1	1	2023-09-22 18:17:29.740176	2023-09-22 18:18:25.310031	t	\N	\N	\N	\N	active	2023-09-22 18:17:29.686561
74	\N	\N	2023-09-22 18:17:30.376206	\N	\N	\N	\N	1	1	2023-09-22 18:17:30.434577	2023-09-22 18:18:25.563903	t	\N	\N	\N	\N	active	2023-09-22 18:17:30.376218
75	\N	\N	2023-09-22 18:17:30.558294	\N	\N	\N	\N	1	1	2023-09-22 18:17:30.61374	2023-09-22 18:18:25.626352	t	\N	\N	\N	\N	active	2023-09-22 18:17:30.558307
76	\N	\N	2023-09-22 18:17:30.736718	\N	\N	\N	\N	1	1	2023-09-22 18:17:30.865479	2023-09-22 18:18:25.685612	t	\N	\N	\N	\N	active	2023-09-22 18:17:30.73673
83	\N	\N	2023-09-22 18:17:32.024728	\N	\N	\N	\N	1	1	2023-09-22 18:17:32.081942	2023-09-22 18:18:26.127552	t	\N	\N	\N	\N	active	2023-09-22 18:17:32.02474
84	\N	\N	2023-09-22 18:17:32.200565	\N	\N	\N	\N	1	1	2023-09-22 18:17:32.258792	2023-09-22 18:18:26.1951	t	\N	\N	\N	\N	active	2023-09-22 18:17:32.200577
\.


--
-- Name: spree_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_products_id_seq', 116, true);


--
-- Data for Name: spree_products_stores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_products_stores (id, product_id, store_id, created_at, updated_at) FROM stdin;
1	1	1	2023-09-22 18:17:16.997508	2023-09-22 18:17:16.997508
2	1	2	2023-09-22 18:17:17.003273	2023-09-22 18:17:17.003273
3	1	3	2023-09-22 18:17:17.005633	2023-09-22 18:17:17.005633
4	2	1	2023-09-22 18:17:17.182045	2023-09-22 18:17:17.182045
5	2	2	2023-09-22 18:17:17.184654	2023-09-22 18:17:17.184654
6	2	3	2023-09-22 18:17:17.187093	2023-09-22 18:17:17.187093
7	3	1	2023-09-22 18:17:17.363116	2023-09-22 18:17:17.363116
8	3	2	2023-09-22 18:17:17.365429	2023-09-22 18:17:17.365429
9	3	3	2023-09-22 18:17:17.367784	2023-09-22 18:17:17.367784
10	4	1	2023-09-22 18:17:17.545454	2023-09-22 18:17:17.545454
11	4	2	2023-09-22 18:17:17.547596	2023-09-22 18:17:17.547596
12	4	3	2023-09-22 18:17:17.549947	2023-09-22 18:17:17.549947
13	5	1	2023-09-22 18:17:17.720722	2023-09-22 18:17:17.720722
14	5	2	2023-09-22 18:17:17.723681	2023-09-22 18:17:17.723681
15	5	3	2023-09-22 18:17:17.726847	2023-09-22 18:17:17.726847
16	6	1	2023-09-22 18:17:17.969756	2023-09-22 18:17:17.969756
17	6	2	2023-09-22 18:17:17.972877	2023-09-22 18:17:17.972877
18	6	3	2023-09-22 18:17:17.976102	2023-09-22 18:17:17.976102
19	7	1	2023-09-22 18:17:18.150002	2023-09-22 18:17:18.150002
20	7	2	2023-09-22 18:17:18.152629	2023-09-22 18:17:18.152629
21	7	3	2023-09-22 18:17:18.15525	2023-09-22 18:17:18.15525
22	8	1	2023-09-22 18:17:18.324407	2023-09-22 18:17:18.324407
23	8	2	2023-09-22 18:17:18.326998	2023-09-22 18:17:18.326998
24	8	3	2023-09-22 18:17:18.329498	2023-09-22 18:17:18.329498
25	9	1	2023-09-22 18:17:18.506808	2023-09-22 18:17:18.506808
26	9	2	2023-09-22 18:17:18.509337	2023-09-22 18:17:18.509337
27	9	3	2023-09-22 18:17:18.51176	2023-09-22 18:17:18.51176
28	10	1	2023-09-22 18:17:18.68022	2023-09-22 18:17:18.68022
29	10	2	2023-09-22 18:17:18.683269	2023-09-22 18:17:18.683269
30	10	3	2023-09-22 18:17:18.685725	2023-09-22 18:17:18.685725
31	11	1	2023-09-22 18:17:18.855288	2023-09-22 18:17:18.855288
32	11	2	2023-09-22 18:17:18.857853	2023-09-22 18:17:18.857853
33	11	3	2023-09-22 18:17:18.860413	2023-09-22 18:17:18.860413
34	12	1	2023-09-22 18:17:19.024589	2023-09-22 18:17:19.024589
35	12	2	2023-09-22 18:17:19.027014	2023-09-22 18:17:19.027014
36	12	3	2023-09-22 18:17:19.031751	2023-09-22 18:17:19.031751
37	13	1	2023-09-22 18:17:19.197491	2023-09-22 18:17:19.197491
38	13	2	2023-09-22 18:17:19.199703	2023-09-22 18:17:19.199703
39	13	3	2023-09-22 18:17:19.2021	2023-09-22 18:17:19.2021
40	14	1	2023-09-22 18:17:19.370137	2023-09-22 18:17:19.370137
41	14	2	2023-09-22 18:17:19.372689	2023-09-22 18:17:19.372689
42	14	3	2023-09-22 18:17:19.375099	2023-09-22 18:17:19.375099
43	15	1	2023-09-22 18:17:19.539625	2023-09-22 18:17:19.539625
44	15	2	2023-09-22 18:17:19.542341	2023-09-22 18:17:19.542341
45	15	3	2023-09-22 18:17:19.544849	2023-09-22 18:17:19.544849
46	16	1	2023-09-22 18:17:19.787184	2023-09-22 18:17:19.787184
47	16	2	2023-09-22 18:17:19.789776	2023-09-22 18:17:19.789776
48	16	3	2023-09-22 18:17:19.79212	2023-09-22 18:17:19.79212
49	17	1	2023-09-22 18:17:19.964931	2023-09-22 18:17:19.964931
50	17	2	2023-09-22 18:17:19.968207	2023-09-22 18:17:19.968207
51	17	3	2023-09-22 18:17:19.971209	2023-09-22 18:17:19.971209
52	18	1	2023-09-22 18:17:20.136414	2023-09-22 18:17:20.136414
53	18	2	2023-09-22 18:17:20.138732	2023-09-22 18:17:20.138732
54	18	3	2023-09-22 18:17:20.14103	2023-09-22 18:17:20.14103
55	19	1	2023-09-22 18:17:20.309208	2023-09-22 18:17:20.309208
56	19	2	2023-09-22 18:17:20.311925	2023-09-22 18:17:20.311925
57	19	3	2023-09-22 18:17:20.314286	2023-09-22 18:17:20.314286
58	20	1	2023-09-22 18:17:20.489153	2023-09-22 18:17:20.489153
59	20	2	2023-09-22 18:17:20.491716	2023-09-22 18:17:20.491716
60	20	3	2023-09-22 18:17:20.495134	2023-09-22 18:17:20.495134
61	21	1	2023-09-22 18:17:20.665277	2023-09-22 18:17:20.665277
62	21	2	2023-09-22 18:17:20.668199	2023-09-22 18:17:20.668199
63	21	3	2023-09-22 18:17:20.671227	2023-09-22 18:17:20.671227
64	22	1	2023-09-22 18:17:20.836083	2023-09-22 18:17:20.836083
65	22	2	2023-09-22 18:17:20.839165	2023-09-22 18:17:20.839165
66	22	3	2023-09-22 18:17:20.841961	2023-09-22 18:17:20.841961
67	23	1	2023-09-22 18:17:21.009416	2023-09-22 18:17:21.009416
68	23	2	2023-09-22 18:17:21.011856	2023-09-22 18:17:21.011856
69	23	3	2023-09-22 18:17:21.015279	2023-09-22 18:17:21.015279
70	24	1	2023-09-22 18:17:21.189988	2023-09-22 18:17:21.189988
71	24	2	2023-09-22 18:17:21.192191	2023-09-22 18:17:21.192191
72	24	3	2023-09-22 18:17:21.195012	2023-09-22 18:17:21.195012
73	25	1	2023-09-22 18:17:21.365116	2023-09-22 18:17:21.365116
74	25	2	2023-09-22 18:17:21.367645	2023-09-22 18:17:21.367645
75	25	3	2023-09-22 18:17:21.369894	2023-09-22 18:17:21.369894
76	26	1	2023-09-22 18:17:21.622948	2023-09-22 18:17:21.622948
77	26	2	2023-09-22 18:17:21.625645	2023-09-22 18:17:21.625645
78	26	3	2023-09-22 18:17:21.6285	2023-09-22 18:17:21.6285
79	27	1	2023-09-22 18:17:21.803956	2023-09-22 18:17:21.803956
80	27	2	2023-09-22 18:17:21.806331	2023-09-22 18:17:21.806331
81	27	3	2023-09-22 18:17:21.809039	2023-09-22 18:17:21.809039
82	28	1	2023-09-22 18:17:21.982509	2023-09-22 18:17:21.982509
83	28	2	2023-09-22 18:17:21.984735	2023-09-22 18:17:21.984735
84	28	3	2023-09-22 18:17:21.9893	2023-09-22 18:17:21.9893
85	29	1	2023-09-22 18:17:22.162115	2023-09-22 18:17:22.162115
86	29	2	2023-09-22 18:17:22.164797	2023-09-22 18:17:22.164797
87	29	3	2023-09-22 18:17:22.167099	2023-09-22 18:17:22.167099
88	30	1	2023-09-22 18:17:22.339857	2023-09-22 18:17:22.339857
89	30	2	2023-09-22 18:17:22.342425	2023-09-22 18:17:22.342425
90	30	3	2023-09-22 18:17:22.345017	2023-09-22 18:17:22.345017
91	31	1	2023-09-22 18:17:22.514182	2023-09-22 18:17:22.514182
92	31	2	2023-09-22 18:17:22.516616	2023-09-22 18:17:22.516616
93	31	3	2023-09-22 18:17:22.519358	2023-09-22 18:17:22.519358
94	32	1	2023-09-22 18:17:22.690987	2023-09-22 18:17:22.690987
95	32	2	2023-09-22 18:17:22.693822	2023-09-22 18:17:22.693822
96	32	3	2023-09-22 18:17:22.696693	2023-09-22 18:17:22.696693
97	33	1	2023-09-22 18:17:22.862203	2023-09-22 18:17:22.862203
98	33	2	2023-09-22 18:17:22.864434	2023-09-22 18:17:22.864434
99	33	3	2023-09-22 18:17:22.869543	2023-09-22 18:17:22.869543
100	34	1	2023-09-22 18:17:23.035932	2023-09-22 18:17:23.035932
101	34	2	2023-09-22 18:17:23.038395	2023-09-22 18:17:23.038395
102	34	3	2023-09-22 18:17:23.040591	2023-09-22 18:17:23.040591
103	35	1	2023-09-22 18:17:23.213452	2023-09-22 18:17:23.213452
104	35	2	2023-09-22 18:17:23.216123	2023-09-22 18:17:23.216123
105	35	3	2023-09-22 18:17:23.218481	2023-09-22 18:17:23.218481
106	36	1	2023-09-22 18:17:23.476771	2023-09-22 18:17:23.476771
107	36	2	2023-09-22 18:17:23.479286	2023-09-22 18:17:23.479286
108	36	3	2023-09-22 18:17:23.481571	2023-09-22 18:17:23.481571
109	37	1	2023-09-22 18:17:23.661317	2023-09-22 18:17:23.661317
110	37	2	2023-09-22 18:17:23.663901	2023-09-22 18:17:23.663901
111	37	3	2023-09-22 18:17:23.666494	2023-09-22 18:17:23.666494
112	38	1	2023-09-22 18:17:23.840982	2023-09-22 18:17:23.840982
113	38	2	2023-09-22 18:17:23.84443	2023-09-22 18:17:23.84443
114	38	3	2023-09-22 18:17:23.847002	2023-09-22 18:17:23.847002
115	39	1	2023-09-22 18:17:24.023715	2023-09-22 18:17:24.023715
116	39	2	2023-09-22 18:17:24.026919	2023-09-22 18:17:24.026919
117	39	3	2023-09-22 18:17:24.029712	2023-09-22 18:17:24.029712
118	40	1	2023-09-22 18:17:24.206698	2023-09-22 18:17:24.206698
119	40	2	2023-09-22 18:17:24.208976	2023-09-22 18:17:24.208976
120	40	3	2023-09-22 18:17:24.213476	2023-09-22 18:17:24.213476
121	41	1	2023-09-22 18:17:24.385101	2023-09-22 18:17:24.385101
122	41	2	2023-09-22 18:17:24.387571	2023-09-22 18:17:24.387571
123	41	3	2023-09-22 18:17:24.390033	2023-09-22 18:17:24.390033
124	42	1	2023-09-22 18:17:24.567863	2023-09-22 18:17:24.567863
125	42	2	2023-09-22 18:17:24.570171	2023-09-22 18:17:24.570171
126	42	3	2023-09-22 18:17:24.572242	2023-09-22 18:17:24.572242
127	43	1	2023-09-22 18:17:24.749335	2023-09-22 18:17:24.749335
128	43	2	2023-09-22 18:17:24.751685	2023-09-22 18:17:24.751685
129	43	3	2023-09-22 18:17:24.753946	2023-09-22 18:17:24.753946
130	44	1	2023-09-22 18:17:24.93097	2023-09-22 18:17:24.93097
131	44	2	2023-09-22 18:17:24.933383	2023-09-22 18:17:24.933383
132	44	3	2023-09-22 18:17:24.935761	2023-09-22 18:17:24.935761
133	45	1	2023-09-22 18:17:25.108892	2023-09-22 18:17:25.108892
134	45	2	2023-09-22 18:17:25.111259	2023-09-22 18:17:25.111259
135	45	3	2023-09-22 18:17:25.113591	2023-09-22 18:17:25.113591
136	46	1	2023-09-22 18:17:25.372413	2023-09-22 18:17:25.372413
137	46	2	2023-09-22 18:17:25.375089	2023-09-22 18:17:25.375089
138	46	3	2023-09-22 18:17:25.377473	2023-09-22 18:17:25.377473
139	47	1	2023-09-22 18:17:25.54943	2023-09-22 18:17:25.54943
140	47	2	2023-09-22 18:17:25.552023	2023-09-22 18:17:25.552023
141	47	3	2023-09-22 18:17:25.554279	2023-09-22 18:17:25.554279
142	48	1	2023-09-22 18:17:25.72804	2023-09-22 18:17:25.72804
143	48	2	2023-09-22 18:17:25.730992	2023-09-22 18:17:25.730992
144	48	3	2023-09-22 18:17:25.734163	2023-09-22 18:17:25.734163
145	49	1	2023-09-22 18:17:25.910081	2023-09-22 18:17:25.910081
146	49	2	2023-09-22 18:17:25.912553	2023-09-22 18:17:25.912553
147	49	3	2023-09-22 18:17:25.916318	2023-09-22 18:17:25.916318
148	50	1	2023-09-22 18:17:26.094452	2023-09-22 18:17:26.094452
149	50	2	2023-09-22 18:17:26.096828	2023-09-22 18:17:26.096828
150	50	3	2023-09-22 18:17:26.099012	2023-09-22 18:17:26.099012
151	51	1	2023-09-22 18:17:26.271502	2023-09-22 18:17:26.271502
152	51	2	2023-09-22 18:17:26.274031	2023-09-22 18:17:26.274031
153	51	3	2023-09-22 18:17:26.276199	2023-09-22 18:17:26.276199
154	52	1	2023-09-22 18:17:26.47954	2023-09-22 18:17:26.47954
155	52	2	2023-09-22 18:17:26.481968	2023-09-22 18:17:26.481968
156	52	3	2023-09-22 18:17:26.484069	2023-09-22 18:17:26.484069
157	53	1	2023-09-22 18:17:26.658294	2023-09-22 18:17:26.658294
158	53	2	2023-09-22 18:17:26.661034	2023-09-22 18:17:26.661034
159	53	3	2023-09-22 18:17:26.663747	2023-09-22 18:17:26.663747
160	54	1	2023-09-22 18:17:26.834085	2023-09-22 18:17:26.834085
161	54	2	2023-09-22 18:17:26.836397	2023-09-22 18:17:26.836397
162	54	3	2023-09-22 18:17:26.839052	2023-09-22 18:17:26.839052
163	55	1	2023-09-22 18:17:27.008289	2023-09-22 18:17:27.008289
164	55	2	2023-09-22 18:17:27.010939	2023-09-22 18:17:27.010939
165	55	3	2023-09-22 18:17:27.013455	2023-09-22 18:17:27.013455
166	56	1	2023-09-22 18:17:27.260162	2023-09-22 18:17:27.260162
167	56	2	2023-09-22 18:17:27.262998	2023-09-22 18:17:27.262998
168	56	3	2023-09-22 18:17:27.265418	2023-09-22 18:17:27.265418
169	57	1	2023-09-22 18:17:27.438707	2023-09-22 18:17:27.438707
170	57	2	2023-09-22 18:17:27.44126	2023-09-22 18:17:27.44126
171	57	3	2023-09-22 18:17:27.446323	2023-09-22 18:17:27.446323
172	58	1	2023-09-22 18:17:27.615481	2023-09-22 18:17:27.615481
173	58	2	2023-09-22 18:17:27.618088	2023-09-22 18:17:27.618088
174	58	3	2023-09-22 18:17:27.620537	2023-09-22 18:17:27.620537
175	59	1	2023-09-22 18:17:27.78771	2023-09-22 18:17:27.78771
176	59	2	2023-09-22 18:17:27.790242	2023-09-22 18:17:27.790242
177	59	3	2023-09-22 18:17:27.79259	2023-09-22 18:17:27.79259
178	60	1	2023-09-22 18:17:27.962935	2023-09-22 18:17:27.962935
179	60	2	2023-09-22 18:17:27.965505	2023-09-22 18:17:27.965505
180	60	3	2023-09-22 18:17:27.967922	2023-09-22 18:17:27.967922
181	61	1	2023-09-22 18:17:28.13793	2023-09-22 18:17:28.13793
182	61	2	2023-09-22 18:17:28.141154	2023-09-22 18:17:28.141154
183	61	3	2023-09-22 18:17:28.14438	2023-09-22 18:17:28.14438
184	62	1	2023-09-22 18:17:28.306987	2023-09-22 18:17:28.306987
185	62	2	2023-09-22 18:17:28.310993	2023-09-22 18:17:28.310993
186	62	3	2023-09-22 18:17:28.313173	2023-09-22 18:17:28.313173
187	63	1	2023-09-22 18:17:28.48285	2023-09-22 18:17:28.48285
188	63	2	2023-09-22 18:17:28.485075	2023-09-22 18:17:28.485075
189	63	3	2023-09-22 18:17:28.487226	2023-09-22 18:17:28.487226
190	64	1	2023-09-22 18:17:28.662695	2023-09-22 18:17:28.662695
191	64	2	2023-09-22 18:17:28.665227	2023-09-22 18:17:28.665227
192	64	3	2023-09-22 18:17:28.667647	2023-09-22 18:17:28.667647
193	65	1	2023-09-22 18:17:28.832833	2023-09-22 18:17:28.832833
194	65	2	2023-09-22 18:17:28.83507	2023-09-22 18:17:28.83507
195	65	3	2023-09-22 18:17:28.837412	2023-09-22 18:17:28.837412
196	66	1	2023-09-22 18:17:29.082334	2023-09-22 18:17:29.082334
197	66	2	2023-09-22 18:17:29.085834	2023-09-22 18:17:29.085834
198	66	3	2023-09-22 18:17:29.088723	2023-09-22 18:17:29.088723
199	67	1	2023-09-22 18:17:29.256967	2023-09-22 18:17:29.256967
200	67	2	2023-09-22 18:17:29.260044	2023-09-22 18:17:29.260044
201	67	3	2023-09-22 18:17:29.262877	2023-09-22 18:17:29.262877
202	68	1	2023-09-22 18:17:29.428837	2023-09-22 18:17:29.428837
203	68	2	2023-09-22 18:17:29.431891	2023-09-22 18:17:29.431891
204	68	3	2023-09-22 18:17:29.434122	2023-09-22 18:17:29.434122
205	69	1	2023-09-22 18:17:29.602676	2023-09-22 18:17:29.602676
206	69	2	2023-09-22 18:17:29.604971	2023-09-22 18:17:29.604971
207	69	3	2023-09-22 18:17:29.607246	2023-09-22 18:17:29.607246
208	70	1	2023-09-22 18:17:29.776332	2023-09-22 18:17:29.776332
209	70	2	2023-09-22 18:17:29.779758	2023-09-22 18:17:29.779758
210	70	3	2023-09-22 18:17:29.782889	2023-09-22 18:17:29.782889
211	71	1	2023-09-22 18:17:29.951034	2023-09-22 18:17:29.951034
212	71	2	2023-09-22 18:17:29.953992	2023-09-22 18:17:29.953992
213	71	3	2023-09-22 18:17:29.956728	2023-09-22 18:17:29.956728
214	72	1	2023-09-22 18:17:30.119556	2023-09-22 18:17:30.119556
215	72	2	2023-09-22 18:17:30.124346	2023-09-22 18:17:30.124346
216	72	3	2023-09-22 18:17:30.126997	2023-09-22 18:17:30.126997
217	73	1	2023-09-22 18:17:30.291241	2023-09-22 18:17:30.291241
218	73	2	2023-09-22 18:17:30.294031	2023-09-22 18:17:30.294031
219	73	3	2023-09-22 18:17:30.296483	2023-09-22 18:17:30.296483
220	74	1	2023-09-22 18:17:30.466964	2023-09-22 18:17:30.466964
221	74	2	2023-09-22 18:17:30.469787	2023-09-22 18:17:30.469787
222	74	3	2023-09-22 18:17:30.472268	2023-09-22 18:17:30.472268
223	75	1	2023-09-22 18:17:30.649591	2023-09-22 18:17:30.649591
224	75	2	2023-09-22 18:17:30.652282	2023-09-22 18:17:30.652282
225	75	3	2023-09-22 18:17:30.654463	2023-09-22 18:17:30.654463
226	76	1	2023-09-22 18:17:30.901469	2023-09-22 18:17:30.901469
227	76	2	2023-09-22 18:17:30.903857	2023-09-22 18:17:30.903857
228	76	3	2023-09-22 18:17:30.906016	2023-09-22 18:17:30.906016
229	77	1	2023-09-22 18:17:31.073419	2023-09-22 18:17:31.073419
230	77	2	2023-09-22 18:17:31.076184	2023-09-22 18:17:31.076184
231	77	3	2023-09-22 18:17:31.078787	2023-09-22 18:17:31.078787
232	78	1	2023-09-22 18:17:31.242983	2023-09-22 18:17:31.242983
233	78	2	2023-09-22 18:17:31.24686	2023-09-22 18:17:31.24686
234	78	3	2023-09-22 18:17:31.249057	2023-09-22 18:17:31.249057
235	79	1	2023-09-22 18:17:31.415205	2023-09-22 18:17:31.415205
236	79	2	2023-09-22 18:17:31.417501	2023-09-22 18:17:31.417501
237	79	3	2023-09-22 18:17:31.419734	2023-09-22 18:17:31.419734
238	80	1	2023-09-22 18:17:31.59147	2023-09-22 18:17:31.59147
239	80	2	2023-09-22 18:17:31.594221	2023-09-22 18:17:31.594221
240	80	3	2023-09-22 18:17:31.59667	2023-09-22 18:17:31.59667
241	81	1	2023-09-22 18:17:31.770773	2023-09-22 18:17:31.770773
242	81	2	2023-09-22 18:17:31.773285	2023-09-22 18:17:31.773285
243	81	3	2023-09-22 18:17:31.775876	2023-09-22 18:17:31.775876
244	82	1	2023-09-22 18:17:31.944763	2023-09-22 18:17:31.944763
245	82	2	2023-09-22 18:17:31.947333	2023-09-22 18:17:31.947333
246	82	3	2023-09-22 18:17:31.949719	2023-09-22 18:17:31.949719
247	83	1	2023-09-22 18:17:32.115047	2023-09-22 18:17:32.115047
248	83	2	2023-09-22 18:17:32.117421	2023-09-22 18:17:32.117421
249	83	3	2023-09-22 18:17:32.121986	2023-09-22 18:17:32.121986
250	84	1	2023-09-22 18:17:32.290966	2023-09-22 18:17:32.290966
251	84	2	2023-09-22 18:17:32.29342	2023-09-22 18:17:32.29342
252	84	3	2023-09-22 18:17:32.295467	2023-09-22 18:17:32.295467
253	85	1	2023-09-22 18:17:32.4708	2023-09-22 18:17:32.4708
254	85	2	2023-09-22 18:17:32.472895	2023-09-22 18:17:32.472895
255	85	3	2023-09-22 18:17:32.475133	2023-09-22 18:17:32.475133
256	86	1	2023-09-22 18:17:32.723404	2023-09-22 18:17:32.723404
257	86	2	2023-09-22 18:17:32.726259	2023-09-22 18:17:32.726259
258	86	3	2023-09-22 18:17:32.728665	2023-09-22 18:17:32.728665
259	87	1	2023-09-22 18:17:32.897379	2023-09-22 18:17:32.897379
260	87	2	2023-09-22 18:17:32.899943	2023-09-22 18:17:32.899943
261	87	3	2023-09-22 18:17:32.902232	2023-09-22 18:17:32.902232
262	88	1	2023-09-22 18:17:33.072124	2023-09-22 18:17:33.072124
263	88	2	2023-09-22 18:17:33.075075	2023-09-22 18:17:33.075075
264	88	3	2023-09-22 18:17:33.077759	2023-09-22 18:17:33.077759
265	89	1	2023-09-22 18:17:33.241811	2023-09-22 18:17:33.241811
266	89	2	2023-09-22 18:17:33.244178	2023-09-22 18:17:33.244178
267	89	3	2023-09-22 18:17:33.246558	2023-09-22 18:17:33.246558
268	90	1	2023-09-22 18:17:33.415613	2023-09-22 18:17:33.415613
269	90	2	2023-09-22 18:17:33.418032	2023-09-22 18:17:33.418032
270	90	3	2023-09-22 18:17:33.420336	2023-09-22 18:17:33.420336
271	91	1	2023-09-22 18:17:33.585222	2023-09-22 18:17:33.585222
272	91	2	2023-09-22 18:17:33.587896	2023-09-22 18:17:33.587896
273	91	3	2023-09-22 18:17:33.590454	2023-09-22 18:17:33.590454
274	92	1	2023-09-22 18:17:33.756986	2023-09-22 18:17:33.756986
275	92	2	2023-09-22 18:17:33.759552	2023-09-22 18:17:33.759552
276	92	3	2023-09-22 18:17:33.761727	2023-09-22 18:17:33.761727
277	93	1	2023-09-22 18:17:33.926454	2023-09-22 18:17:33.926454
278	93	2	2023-09-22 18:17:33.929335	2023-09-22 18:17:33.929335
279	93	3	2023-09-22 18:17:33.932012	2023-09-22 18:17:33.932012
280	94	1	2023-09-22 18:17:34.097483	2023-09-22 18:17:34.097483
281	94	2	2023-09-22 18:17:34.100273	2023-09-22 18:17:34.100273
282	94	3	2023-09-22 18:17:34.102476	2023-09-22 18:17:34.102476
283	95	1	2023-09-22 18:17:34.272052	2023-09-22 18:17:34.272052
284	95	2	2023-09-22 18:17:34.274376	2023-09-22 18:17:34.274376
285	95	3	2023-09-22 18:17:34.276631	2023-09-22 18:17:34.276631
286	96	1	2023-09-22 18:17:34.529593	2023-09-22 18:17:34.529593
287	96	2	2023-09-22 18:17:34.532011	2023-09-22 18:17:34.532011
288	96	3	2023-09-22 18:17:34.534235	2023-09-22 18:17:34.534235
289	97	1	2023-09-22 18:17:34.710473	2023-09-22 18:17:34.710473
290	97	2	2023-09-22 18:17:34.713962	2023-09-22 18:17:34.713962
291	97	3	2023-09-22 18:17:34.716382	2023-09-22 18:17:34.716382
292	98	1	2023-09-22 18:17:34.888038	2023-09-22 18:17:34.888038
293	98	2	2023-09-22 18:17:34.890963	2023-09-22 18:17:34.890963
294	98	3	2023-09-22 18:17:34.89368	2023-09-22 18:17:34.89368
295	99	1	2023-09-22 18:17:35.064093	2023-09-22 18:17:35.064093
296	99	2	2023-09-22 18:17:35.067578	2023-09-22 18:17:35.067578
297	99	3	2023-09-22 18:17:35.070629	2023-09-22 18:17:35.070629
298	100	1	2023-09-22 18:17:35.244941	2023-09-22 18:17:35.244941
299	100	2	2023-09-22 18:17:35.247459	2023-09-22 18:17:35.247459
300	100	3	2023-09-22 18:17:35.24988	2023-09-22 18:17:35.24988
301	101	1	2023-09-22 18:17:35.427008	2023-09-22 18:17:35.427008
302	101	2	2023-09-22 18:17:35.42969	2023-09-22 18:17:35.42969
303	101	3	2023-09-22 18:17:35.432313	2023-09-22 18:17:35.432313
304	102	1	2023-09-22 18:17:35.602016	2023-09-22 18:17:35.602016
305	102	2	2023-09-22 18:17:35.605016	2023-09-22 18:17:35.605016
306	102	3	2023-09-22 18:17:35.607504	2023-09-22 18:17:35.607504
307	103	1	2023-09-22 18:17:35.778283	2023-09-22 18:17:35.778283
308	103	2	2023-09-22 18:17:35.781248	2023-09-22 18:17:35.781248
309	103	3	2023-09-22 18:17:35.784357	2023-09-22 18:17:35.784357
310	104	1	2023-09-22 18:17:35.954722	2023-09-22 18:17:35.954722
311	104	2	2023-09-22 18:17:35.957232	2023-09-22 18:17:35.957232
312	104	3	2023-09-22 18:17:35.962424	2023-09-22 18:17:35.962424
313	105	1	2023-09-22 18:17:36.132254	2023-09-22 18:17:36.132254
314	105	2	2023-09-22 18:17:36.134717	2023-09-22 18:17:36.134717
315	105	3	2023-09-22 18:17:36.137065	2023-09-22 18:17:36.137065
316	106	1	2023-09-22 18:17:36.392385	2023-09-22 18:17:36.392385
317	106	2	2023-09-22 18:17:36.394828	2023-09-22 18:17:36.394828
318	106	3	2023-09-22 18:17:36.396973	2023-09-22 18:17:36.396973
319	107	1	2023-09-22 18:17:36.577016	2023-09-22 18:17:36.577016
320	107	2	2023-09-22 18:17:36.579571	2023-09-22 18:17:36.579571
321	107	3	2023-09-22 18:17:36.582075	2023-09-22 18:17:36.582075
322	108	1	2023-09-22 18:17:36.755159	2023-09-22 18:17:36.755159
323	108	2	2023-09-22 18:17:36.757766	2023-09-22 18:17:36.757766
324	108	3	2023-09-22 18:17:36.760336	2023-09-22 18:17:36.760336
325	109	1	2023-09-22 18:17:36.927999	2023-09-22 18:17:36.927999
326	109	2	2023-09-22 18:17:36.930572	2023-09-22 18:17:36.930572
327	109	3	2023-09-22 18:17:36.935158	2023-09-22 18:17:36.935158
328	110	1	2023-09-22 18:17:37.100514	2023-09-22 18:17:37.100514
329	110	2	2023-09-22 18:17:37.102946	2023-09-22 18:17:37.102946
330	110	3	2023-09-22 18:17:37.105357	2023-09-22 18:17:37.105357
331	111	1	2023-09-22 18:17:37.280154	2023-09-22 18:17:37.280154
332	111	2	2023-09-22 18:17:37.282645	2023-09-22 18:17:37.282645
333	111	3	2023-09-22 18:17:37.285001	2023-09-22 18:17:37.285001
334	112	1	2023-09-22 18:17:37.457944	2023-09-22 18:17:37.457944
335	112	2	2023-09-22 18:17:37.46115	2023-09-22 18:17:37.46115
336	112	3	2023-09-22 18:17:37.464025	2023-09-22 18:17:37.464025
337	113	1	2023-09-22 18:17:37.631821	2023-09-22 18:17:37.631821
338	113	2	2023-09-22 18:17:37.634375	2023-09-22 18:17:37.634375
339	113	3	2023-09-22 18:17:37.636552	2023-09-22 18:17:37.636552
340	114	1	2023-09-22 18:17:37.801476	2023-09-22 18:17:37.801476
341	114	2	2023-09-22 18:17:37.804221	2023-09-22 18:17:37.804221
342	114	3	2023-09-22 18:17:37.807153	2023-09-22 18:17:37.807153
343	115	1	2023-09-22 18:17:37.972329	2023-09-22 18:17:37.972329
344	115	2	2023-09-22 18:17:37.977039	2023-09-22 18:17:37.977039
345	115	3	2023-09-22 18:17:37.979225	2023-09-22 18:17:37.979225
346	116	1	2023-09-22 18:17:38.225945	2023-09-22 18:17:38.225945
347	116	2	2023-09-22 18:17:38.22849	2023-09-22 18:17:38.22849
348	116	3	2023-09-22 18:17:38.231346	2023-09-22 18:17:38.231346
\.


--
-- Name: spree_products_stores_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_products_stores_id_seq', 348, true);


--
-- Data for Name: spree_products_taxons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_products_taxons (id, product_id, taxon_id, "position", created_at, updated_at) FROM stdin;
1	1	2	1	2023-09-22 18:17:16.970983	2023-09-22 18:17:16.970983
2	1	5	1	2023-09-22 18:17:16.975069	2023-09-22 18:17:16.975069
3	2	2	2	2023-09-22 18:17:17.161946	2023-09-22 18:17:17.161946
4	2	5	2	2023-09-22 18:17:17.165758	2023-09-22 18:17:17.165758
5	3	2	3	2023-09-22 18:17:17.342916	2023-09-22 18:17:17.342916
6	3	5	3	2023-09-22 18:17:17.347018	2023-09-22 18:17:17.347018
7	4	2	4	2023-09-22 18:17:17.52545	2023-09-22 18:17:17.52545
8	4	5	4	2023-09-22 18:17:17.529706	2023-09-22 18:17:17.529706
9	5	2	5	2023-09-22 18:17:17.700303	2023-09-22 18:17:17.700303
10	5	5	5	2023-09-22 18:17:17.704677	2023-09-22 18:17:17.704677
11	6	2	6	2023-09-22 18:17:17.94685	2023-09-22 18:17:17.94685
12	6	5	6	2023-09-22 18:17:17.951427	2023-09-22 18:17:17.951427
13	7	2	7	2023-09-22 18:17:18.128572	2023-09-22 18:17:18.128572
14	7	5	7	2023-09-22 18:17:18.131999	2023-09-22 18:17:18.131999
15	8	2	8	2023-09-22 18:17:18.305465	2023-09-22 18:17:18.305465
16	8	5	8	2023-09-22 18:17:18.309238	2023-09-22 18:17:18.309238
17	9	2	9	2023-09-22 18:17:18.486562	2023-09-22 18:17:18.486562
18	9	5	9	2023-09-22 18:17:18.49066	2023-09-22 18:17:18.49066
19	10	2	10	2023-09-22 18:17:18.658009	2023-09-22 18:17:18.658009
20	10	5	10	2023-09-22 18:17:18.662918	2023-09-22 18:17:18.662918
21	11	2	11	2023-09-22 18:17:18.830154	2023-09-22 18:17:18.830154
22	11	5	11	2023-09-22 18:17:18.834783	2023-09-22 18:17:18.834783
23	12	2	12	2023-09-22 18:17:19.004526	2023-09-22 18:17:19.004526
24	12	6	1	2023-09-22 18:17:19.008373	2023-09-22 18:17:19.008373
25	13	2	13	2023-09-22 18:17:19.179565	2023-09-22 18:17:19.179565
26	13	6	2	2023-09-22 18:17:19.182889	2023-09-22 18:17:19.182889
27	14	2	14	2023-09-22 18:17:19.350459	2023-09-22 18:17:19.350459
28	14	6	3	2023-09-22 18:17:19.354401	2023-09-22 18:17:19.354401
29	15	2	15	2023-09-22 18:17:19.519095	2023-09-22 18:17:19.519095
30	15	6	4	2023-09-22 18:17:19.522925	2023-09-22 18:17:19.522925
31	16	2	16	2023-09-22 18:17:19.766124	2023-09-22 18:17:19.766124
32	16	6	5	2023-09-22 18:17:19.770406	2023-09-22 18:17:19.770406
33	17	2	17	2023-09-22 18:17:19.943503	2023-09-22 18:17:19.943503
34	17	6	6	2023-09-22 18:17:19.946734	2023-09-22 18:17:19.946734
35	18	2	18	2023-09-22 18:17:20.115998	2023-09-22 18:17:20.115998
36	18	6	7	2023-09-22 18:17:20.119925	2023-09-22 18:17:20.119925
37	19	2	19	2023-09-22 18:17:20.289412	2023-09-22 18:17:20.289412
38	19	6	8	2023-09-22 18:17:20.293481	2023-09-22 18:17:20.293481
39	20	2	20	2023-09-22 18:17:20.466791	2023-09-22 18:17:20.466791
40	20	7	1	2023-09-22 18:17:20.471269	2023-09-22 18:17:20.471269
41	21	2	21	2023-09-22 18:17:20.642053	2023-09-22 18:17:20.642053
42	21	7	2	2023-09-22 18:17:20.648205	2023-09-22 18:17:20.648205
43	22	2	22	2023-09-22 18:17:20.814702	2023-09-22 18:17:20.814702
44	22	7	3	2023-09-22 18:17:20.818029	2023-09-22 18:17:20.818029
45	23	2	23	2023-09-22 18:17:20.990485	2023-09-22 18:17:20.990485
46	23	7	4	2023-09-22 18:17:20.994151	2023-09-22 18:17:20.994151
47	24	2	24	2023-09-22 18:17:21.17138	2023-09-22 18:17:21.17138
48	24	7	5	2023-09-22 18:17:21.175196	2023-09-22 18:17:21.175196
49	25	2	25	2023-09-22 18:17:21.345897	2023-09-22 18:17:21.345897
50	25	7	6	2023-09-22 18:17:21.350062	2023-09-22 18:17:21.350062
51	26	2	26	2023-09-22 18:17:21.59917	2023-09-22 18:17:21.59917
52	26	7	7	2023-09-22 18:17:21.603958	2023-09-22 18:17:21.603958
53	27	2	27	2023-09-22 18:17:21.78019	2023-09-22 18:17:21.78019
54	27	7	8	2023-09-22 18:17:21.783654	2023-09-22 18:17:21.783654
55	28	2	28	2023-09-22 18:17:21.961304	2023-09-22 18:17:21.961304
56	28	8	1	2023-09-22 18:17:21.965091	2023-09-22 18:17:21.965091
57	29	2	29	2023-09-22 18:17:22.141175	2023-09-22 18:17:22.141175
58	29	8	2	2023-09-22 18:17:22.145774	2023-09-22 18:17:22.145774
59	30	2	30	2023-09-22 18:17:22.318248	2023-09-22 18:17:22.318248
60	30	8	3	2023-09-22 18:17:22.32293	2023-09-22 18:17:22.32293
61	31	2	31	2023-09-22 18:17:22.492073	2023-09-22 18:17:22.492073
62	31	8	4	2023-09-22 18:17:22.496416	2023-09-22 18:17:22.496416
63	32	2	32	2023-09-22 18:17:22.66727	2023-09-22 18:17:22.66727
64	32	8	5	2023-09-22 18:17:22.671867	2023-09-22 18:17:22.671867
65	33	2	33	2023-09-22 18:17:22.842461	2023-09-22 18:17:22.842461
66	33	8	6	2023-09-22 18:17:22.846283	2023-09-22 18:17:22.846283
67	34	2	34	2023-09-22 18:17:23.016238	2023-09-22 18:17:23.016238
68	34	8	7	2023-09-22 18:17:23.020034	2023-09-22 18:17:23.020034
69	35	2	35	2023-09-22 18:17:23.193806	2023-09-22 18:17:23.193806
70	35	8	8	2023-09-22 18:17:23.197674	2023-09-22 18:17:23.197674
71	36	3	1	2023-09-22 18:17:23.456982	2023-09-22 18:17:23.456982
72	36	9	1	2023-09-22 18:17:23.460958	2023-09-22 18:17:23.460958
73	37	3	2	2023-09-22 18:17:23.63977	2023-09-22 18:17:23.63977
74	37	9	2	2023-09-22 18:17:23.644123	2023-09-22 18:17:23.644123
75	38	3	3	2023-09-22 18:17:23.81908	2023-09-22 18:17:23.81908
76	38	9	3	2023-09-22 18:17:23.823466	2023-09-22 18:17:23.823466
77	39	3	4	2023-09-22 18:17:24.001878	2023-09-22 18:17:24.001878
78	39	9	4	2023-09-22 18:17:24.005142	2023-09-22 18:17:24.005142
79	40	3	5	2023-09-22 18:17:24.184715	2023-09-22 18:17:24.184715
80	40	9	5	2023-09-22 18:17:24.18895	2023-09-22 18:17:24.18895
81	41	3	6	2023-09-22 18:17:24.366153	2023-09-22 18:17:24.366153
82	41	9	6	2023-09-22 18:17:24.369993	2023-09-22 18:17:24.369993
83	42	3	7	2023-09-22 18:17:24.548762	2023-09-22 18:17:24.548762
84	42	9	7	2023-09-22 18:17:24.552727	2023-09-22 18:17:24.552727
85	43	3	8	2023-09-22 18:17:24.729454	2023-09-22 18:17:24.729454
86	43	9	8	2023-09-22 18:17:24.733418	2023-09-22 18:17:24.733418
87	44	3	9	2023-09-22 18:17:24.909678	2023-09-22 18:17:24.909678
88	44	9	9	2023-09-22 18:17:24.913697	2023-09-22 18:17:24.913697
89	45	3	10	2023-09-22 18:17:25.087514	2023-09-22 18:17:25.087514
90	45	9	10	2023-09-22 18:17:25.091897	2023-09-22 18:17:25.091897
91	46	3	11	2023-09-22 18:17:25.350331	2023-09-22 18:17:25.350331
92	46	10	1	2023-09-22 18:17:25.355143	2023-09-22 18:17:25.355143
93	47	3	12	2023-09-22 18:17:25.526113	2023-09-22 18:17:25.526113
94	47	10	2	2023-09-22 18:17:25.529349	2023-09-22 18:17:25.529349
95	48	3	13	2023-09-22 18:17:25.705099	2023-09-22 18:17:25.705099
96	48	10	3	2023-09-22 18:17:25.709002	2023-09-22 18:17:25.709002
97	49	3	14	2023-09-22 18:17:25.889017	2023-09-22 18:17:25.889017
98	49	10	4	2023-09-22 18:17:25.892797	2023-09-22 18:17:25.892797
99	50	3	15	2023-09-22 18:17:26.075822	2023-09-22 18:17:26.075822
100	50	10	5	2023-09-22 18:17:26.079775	2023-09-22 18:17:26.079775
101	51	3	16	2023-09-22 18:17:26.252803	2023-09-22 18:17:26.252803
102	51	10	6	2023-09-22 18:17:26.256689	2023-09-22 18:17:26.256689
103	52	3	17	2023-09-22 18:17:26.458814	2023-09-22 18:17:26.458814
104	52	10	7	2023-09-22 18:17:26.46292	2023-09-22 18:17:26.46292
105	53	3	18	2023-09-22 18:17:26.636856	2023-09-22 18:17:26.636856
106	53	10	8	2023-09-22 18:17:26.641293	2023-09-22 18:17:26.641293
107	54	3	19	2023-09-22 18:17:26.812361	2023-09-22 18:17:26.812361
108	54	10	9	2023-09-22 18:17:26.816593	2023-09-22 18:17:26.816593
109	55	3	20	2023-09-22 18:17:26.9859	2023-09-22 18:17:26.9859
110	55	10	10	2023-09-22 18:17:26.991822	2023-09-22 18:17:26.991822
111	56	3	21	2023-09-22 18:17:27.158749	2023-09-22 18:17:27.158749
112	56	10	11	2023-09-22 18:17:27.175091	2023-09-22 18:17:27.175091
113	57	3	22	2023-09-22 18:17:27.417777	2023-09-22 18:17:27.417777
114	57	10	12	2023-09-22 18:17:27.421506	2023-09-22 18:17:27.421506
115	58	3	23	2023-09-22 18:17:27.596253	2023-09-22 18:17:27.596253
116	58	11	1	2023-09-22 18:17:27.600268	2023-09-22 18:17:27.600268
117	59	3	24	2023-09-22 18:17:27.76756	2023-09-22 18:17:27.76756
118	59	11	2	2023-09-22 18:17:27.77207	2023-09-22 18:17:27.77207
119	60	3	25	2023-09-22 18:17:27.940876	2023-09-22 18:17:27.940876
120	60	11	3	2023-09-22 18:17:27.945531	2023-09-22 18:17:27.945531
121	61	3	26	2023-09-22 18:17:28.114941	2023-09-22 18:17:28.114941
122	61	11	4	2023-09-22 18:17:28.118162	2023-09-22 18:17:28.118162
123	62	3	27	2023-09-22 18:17:28.288345	2023-09-22 18:17:28.288345
124	62	11	5	2023-09-22 18:17:28.291704	2023-09-22 18:17:28.291704
125	63	3	28	2023-09-22 18:17:28.463228	2023-09-22 18:17:28.463228
126	63	11	6	2023-09-22 18:17:28.467486	2023-09-22 18:17:28.467486
127	64	3	29	2023-09-22 18:17:28.641104	2023-09-22 18:17:28.641104
128	64	11	7	2023-09-22 18:17:28.645197	2023-09-22 18:17:28.645197
129	65	3	30	2023-09-22 18:17:28.813286	2023-09-22 18:17:28.813286
130	65	11	8	2023-09-22 18:17:28.817221	2023-09-22 18:17:28.817221
131	66	3	31	2023-09-22 18:17:29.057309	2023-09-22 18:17:29.057309
132	66	11	9	2023-09-22 18:17:29.063102	2023-09-22 18:17:29.063102
133	67	3	32	2023-09-22 18:17:29.235561	2023-09-22 18:17:29.235561
134	67	11	10	2023-09-22 18:17:29.239056	2023-09-22 18:17:29.239056
135	68	3	33	2023-09-22 18:17:29.409226	2023-09-22 18:17:29.409226
136	68	11	11	2023-09-22 18:17:29.413097	2023-09-22 18:17:29.413097
137	69	3	34	2023-09-22 18:17:29.583226	2023-09-22 18:17:29.583226
138	69	11	12	2023-09-22 18:17:29.587606	2023-09-22 18:17:29.587606
139	70	3	35	2023-09-22 18:17:29.755637	2023-09-22 18:17:29.755637
140	70	12	1	2023-09-22 18:17:29.759921	2023-09-22 18:17:29.759921
141	71	3	36	2023-09-22 18:17:29.928943	2023-09-22 18:17:29.928943
142	71	12	2	2023-09-22 18:17:29.932738	2023-09-22 18:17:29.932738
143	72	3	37	2023-09-22 18:17:30.100032	2023-09-22 18:17:30.100032
144	72	12	3	2023-09-22 18:17:30.103773	2023-09-22 18:17:30.103773
145	73	3	38	2023-09-22 18:17:30.270971	2023-09-22 18:17:30.270971
146	73	12	4	2023-09-22 18:17:30.274971	2023-09-22 18:17:30.274971
147	74	3	39	2023-09-22 18:17:30.447223	2023-09-22 18:17:30.447223
148	74	12	5	2023-09-22 18:17:30.450824	2023-09-22 18:17:30.450824
149	75	3	40	2023-09-22 18:17:30.628687	2023-09-22 18:17:30.628687
150	75	12	6	2023-09-22 18:17:30.633365	2023-09-22 18:17:30.633365
151	76	3	41	2023-09-22 18:17:30.879552	2023-09-22 18:17:30.879552
152	76	13	1	2023-09-22 18:17:30.88416	2023-09-22 18:17:30.88416
153	77	3	42	2023-09-22 18:17:31.048526	2023-09-22 18:17:31.048526
154	77	13	2	2023-09-22 18:17:31.053235	2023-09-22 18:17:31.053235
155	78	3	43	2023-09-22 18:17:31.222874	2023-09-22 18:17:31.222874
156	78	13	3	2023-09-22 18:17:31.226781	2023-09-22 18:17:31.226781
157	79	3	44	2023-09-22 18:17:31.395785	2023-09-22 18:17:31.395785
158	79	13	4	2023-09-22 18:17:31.399607	2023-09-22 18:17:31.399607
159	80	3	45	2023-09-22 18:17:31.569571	2023-09-22 18:17:31.569571
160	80	13	5	2023-09-22 18:17:31.574072	2023-09-22 18:17:31.574072
161	81	3	46	2023-09-22 18:17:31.748643	2023-09-22 18:17:31.748643
162	81	13	6	2023-09-22 18:17:31.753494	2023-09-22 18:17:31.753494
163	82	3	47	2023-09-22 18:17:31.922075	2023-09-22 18:17:31.922075
164	82	13	7	2023-09-22 18:17:31.925231	2023-09-22 18:17:31.925231
165	83	3	48	2023-09-22 18:17:32.094203	2023-09-22 18:17:32.094203
166	83	13	8	2023-09-22 18:17:32.098095	2023-09-22 18:17:32.098095
167	84	3	49	2023-09-22 18:17:32.27136	2023-09-22 18:17:32.27136
168	84	13	9	2023-09-22 18:17:32.275113	2023-09-22 18:17:32.275113
169	85	3	50	2023-09-22 18:17:32.451731	2023-09-22 18:17:32.451731
170	85	14	1	2023-09-22 18:17:32.455581	2023-09-22 18:17:32.455581
171	86	3	51	2023-09-22 18:17:32.702982	2023-09-22 18:17:32.702982
172	86	14	2	2023-09-22 18:17:32.707184	2023-09-22 18:17:32.707184
173	87	3	52	2023-09-22 18:17:32.876185	2023-09-22 18:17:32.876185
174	87	14	3	2023-09-22 18:17:32.880359	2023-09-22 18:17:32.880359
175	88	3	53	2023-09-22 18:17:33.050454	2023-09-22 18:17:33.050454
176	88	14	4	2023-09-22 18:17:33.053731	2023-09-22 18:17:33.053731
177	89	3	54	2023-09-22 18:17:33.222966	2023-09-22 18:17:33.222966
178	89	14	5	2023-09-22 18:17:33.2266	2023-09-22 18:17:33.2266
179	90	3	55	2023-09-22 18:17:33.396003	2023-09-22 18:17:33.396003
180	90	14	6	2023-09-22 18:17:33.399677	2023-09-22 18:17:33.399677
181	91	3	56	2023-09-22 18:17:33.563943	2023-09-22 18:17:33.563943
182	91	14	7	2023-09-22 18:17:33.568489	2023-09-22 18:17:33.568489
183	92	3	57	2023-09-22 18:17:33.733011	2023-09-22 18:17:33.733011
184	92	14	8	2023-09-22 18:17:33.739956	2023-09-22 18:17:33.739956
185	93	3	58	2023-09-22 18:17:33.905353	2023-09-22 18:17:33.905353
186	93	14	9	2023-09-22 18:17:33.908555	2023-09-22 18:17:33.908555
187	94	3	59	2023-09-22 18:17:34.077378	2023-09-22 18:17:34.077378
188	94	14	10	2023-09-22 18:17:34.081138	2023-09-22 18:17:34.081138
189	95	3	60	2023-09-22 18:17:34.251974	2023-09-22 18:17:34.251974
190	95	14	11	2023-09-22 18:17:34.256443	2023-09-22 18:17:34.256443
191	96	3	61	2023-09-22 18:17:34.51054	2023-09-22 18:17:34.51054
192	96	14	12	2023-09-22 18:17:34.514533	2023-09-22 18:17:34.514533
193	97	4	1	2023-09-22 18:17:34.689052	2023-09-22 18:17:34.689052
194	97	15	1	2023-09-22 18:17:34.693519	2023-09-22 18:17:34.693519
195	98	4	2	2023-09-22 18:17:34.863404	2023-09-22 18:17:34.863404
196	98	15	2	2023-09-22 18:17:34.868276	2023-09-22 18:17:34.868276
197	99	4	3	2023-09-22 18:17:35.043873	2023-09-22 18:17:35.043873
198	99	15	3	2023-09-22 18:17:35.047556	2023-09-22 18:17:35.047556
199	100	4	4	2023-09-22 18:17:35.224535	2023-09-22 18:17:35.224535
200	100	15	4	2023-09-22 18:17:35.228677	2023-09-22 18:17:35.228677
201	101	4	5	2023-09-22 18:17:35.405288	2023-09-22 18:17:35.405288
202	101	15	5	2023-09-22 18:17:35.410118	2023-09-22 18:17:35.410118
203	102	4	6	2023-09-22 18:17:35.580623	2023-09-22 18:17:35.580623
204	102	15	6	2023-09-22 18:17:35.585126	2023-09-22 18:17:35.585126
205	103	4	7	2023-09-22 18:17:35.755074	2023-09-22 18:17:35.755074
206	103	15	7	2023-09-22 18:17:35.759916	2023-09-22 18:17:35.759916
207	104	4	8	2023-09-22 18:17:35.93411	2023-09-22 18:17:35.93411
208	104	15	8	2023-09-22 18:17:35.937964	2023-09-22 18:17:35.937964
209	105	4	9	2023-09-22 18:17:36.112745	2023-09-22 18:17:36.112745
210	105	16	1	2023-09-22 18:17:36.116641	2023-09-22 18:17:36.116641
211	106	4	10	2023-09-22 18:17:36.372573	2023-09-22 18:17:36.372573
212	106	16	2	2023-09-22 18:17:36.376365	2023-09-22 18:17:36.376365
213	107	4	11	2023-09-22 18:17:36.554516	2023-09-22 18:17:36.554516
214	107	16	3	2023-09-22 18:17:36.558614	2023-09-22 18:17:36.558614
215	108	4	12	2023-09-22 18:17:36.7312	2023-09-22 18:17:36.7312
216	108	16	4	2023-09-22 18:17:36.734718	2023-09-22 18:17:36.734718
217	109	4	13	2023-09-22 18:17:36.907321	2023-09-22 18:17:36.907321
218	109	16	5	2023-09-22 18:17:36.910874	2023-09-22 18:17:36.910874
219	110	4	14	2023-09-22 18:17:37.080793	2023-09-22 18:17:37.080793
220	110	17	1	2023-09-22 18:17:37.084661	2023-09-22 18:17:37.084661
221	111	4	15	2023-09-22 18:17:37.2596	2023-09-22 18:17:37.2596
222	111	17	2	2023-09-22 18:17:37.263803	2023-09-22 18:17:37.263803
223	112	4	16	2023-09-22 18:17:37.436095	2023-09-22 18:17:37.436095
224	112	17	3	2023-09-22 18:17:37.440537	2023-09-22 18:17:37.440537
225	113	4	17	2023-09-22 18:17:37.609009	2023-09-22 18:17:37.609009
226	113	17	4	2023-09-22 18:17:37.614898	2023-09-22 18:17:37.614898
227	114	4	18	2023-09-22 18:17:37.781169	2023-09-22 18:17:37.781169
228	114	17	5	2023-09-22 18:17:37.784428	2023-09-22 18:17:37.784428
229	115	4	19	2023-09-22 18:17:37.952288	2023-09-22 18:17:37.952288
230	115	17	6	2023-09-22 18:17:37.956092	2023-09-22 18:17:37.956092
231	116	4	20	2023-09-22 18:17:38.205186	2023-09-22 18:17:38.205186
232	116	17	7	2023-09-22 18:17:38.209476	2023-09-22 18:17:38.209476
233	73	22	1	2023-09-22 18:17:38.313697	2023-09-22 18:17:38.313697
234	114	22	2	2023-09-22 18:17:38.317826	2023-09-22 18:17:38.317826
235	113	22	3	2023-09-22 18:17:38.322143	2023-09-22 18:17:38.322143
236	111	22	4	2023-09-22 18:17:38.326168	2023-09-22 18:17:38.326168
237	41	22	5	2023-09-22 18:17:38.33042	2023-09-22 18:17:38.33042
238	60	22	6	2023-09-22 18:17:38.334421	2023-09-22 18:17:38.334421
239	71	22	7	2023-09-22 18:17:38.338321	2023-09-22 18:17:38.338321
240	45	22	8	2023-09-22 18:17:38.341892	2023-09-22 18:17:38.341892
241	84	22	9	2023-09-22 18:17:38.345562	2023-09-22 18:17:38.345562
242	79	22	10	2023-09-22 18:17:38.349253	2023-09-22 18:17:38.349253
243	69	22	11	2023-09-22 18:17:38.352781	2023-09-22 18:17:38.352781
244	11	22	12	2023-09-22 18:17:38.357957	2023-09-22 18:17:38.357957
245	17	22	13	2023-09-22 18:17:38.361778	2023-09-22 18:17:38.361778
246	25	22	14	2023-09-22 18:17:38.365495	2023-09-22 18:17:38.365495
247	24	22	15	2023-09-22 18:17:38.37287	2023-09-22 18:17:38.37287
248	43	22	16	2023-09-22 18:17:38.377625	2023-09-22 18:17:38.377625
249	53	22	17	2023-09-22 18:17:38.382676	2023-09-22 18:17:38.382676
250	16	22	18	2023-09-22 18:17:38.387111	2023-09-22 18:17:38.387111
251	40	22	19	2023-09-22 18:17:38.391573	2023-09-22 18:17:38.391573
252	38	22	20	2023-09-22 18:17:38.3961	2023-09-22 18:17:38.3961
253	81	22	21	2023-09-22 18:17:38.400965	2023-09-22 18:17:38.400965
254	96	22	22	2023-09-22 18:17:38.405446	2023-09-22 18:17:38.405446
255	63	22	23	2023-09-22 18:17:38.40991	2023-09-22 18:17:38.40991
256	107	22	24	2023-09-22 18:17:38.414324	2023-09-22 18:17:38.414324
257	36	22	25	2023-09-22 18:17:38.418516	2023-09-22 18:17:38.418516
258	58	22	26	2023-09-22 18:17:38.422558	2023-09-22 18:17:38.422558
259	83	22	27	2023-09-22 18:17:38.426817	2023-09-22 18:17:38.426817
260	37	22	28	2023-09-22 18:17:38.43061	2023-09-22 18:17:38.43061
261	109	22	29	2023-09-22 18:17:38.434363	2023-09-22 18:17:38.434363
262	32	22	30	2023-09-22 18:17:38.438069	2023-09-22 18:17:38.438069
263	47	18	1	2023-09-22 18:17:38.747706	2023-09-22 18:17:38.747706
264	105	18	2	2023-09-22 18:17:38.751984	2023-09-22 18:17:38.751984
265	15	18	3	2023-09-22 18:17:38.756269	2023-09-22 18:17:38.756269
266	53	18	4	2023-09-22 18:17:38.760662	2023-09-22 18:17:38.760662
267	100	18	5	2023-09-22 18:17:38.764839	2023-09-22 18:17:38.764839
268	106	18	6	2023-09-22 18:17:38.768846	2023-09-22 18:17:38.768846
269	60	18	7	2023-09-22 18:17:38.772776	2023-09-22 18:17:38.772776
270	18	18	8	2023-09-22 18:17:38.776963	2023-09-22 18:17:38.776963
271	4	18	9	2023-09-22 18:17:38.780844	2023-09-22 18:17:38.780844
272	12	18	10	2023-09-22 18:17:38.784597	2023-09-22 18:17:38.784597
273	44	18	11	2023-09-22 18:17:38.788481	2023-09-22 18:17:38.788481
274	1	18	12	2023-09-22 18:17:38.792136	2023-09-22 18:17:38.792136
275	107	18	13	2023-09-22 18:17:38.795868	2023-09-22 18:17:38.795868
276	13	18	14	2023-09-22 18:17:38.799856	2023-09-22 18:17:38.799856
277	87	18	15	2023-09-22 18:17:38.80349	2023-09-22 18:17:38.80349
278	43	18	16	2023-09-22 18:17:38.807036	2023-09-22 18:17:38.807036
279	29	18	17	2023-09-22 18:17:38.811494	2023-09-22 18:17:38.811494
280	17	18	18	2023-09-22 18:17:38.814877	2023-09-22 18:17:38.814877
281	39	18	19	2023-09-22 18:17:38.820953	2023-09-22 18:17:38.820953
282	5	18	20	2023-09-22 18:17:38.826292	2023-09-22 18:17:38.826292
283	57	18	21	2023-09-22 18:17:38.83077	2023-09-22 18:17:38.83077
284	112	18	22	2023-09-22 18:17:38.83558	2023-09-22 18:17:38.83558
285	90	18	23	2023-09-22 18:17:38.84004	2023-09-22 18:17:38.84004
286	109	18	24	2023-09-22 18:17:38.844562	2023-09-22 18:17:38.844562
287	35	18	25	2023-09-22 18:17:38.84875	2023-09-22 18:17:38.84875
288	42	18	26	2023-09-22 18:17:38.853218	2023-09-22 18:17:38.853218
289	27	18	27	2023-09-22 18:17:38.857589	2023-09-22 18:17:38.857589
290	36	18	28	2023-09-22 18:17:38.861471	2023-09-22 18:17:38.861471
291	19	18	29	2023-09-22 18:17:38.86553	2023-09-22 18:17:38.86553
292	89	18	30	2023-09-22 18:17:38.869486	2023-09-22 18:17:38.869486
293	35	26	1	2023-09-22 18:17:39.26157	2023-09-22 18:17:39.26157
294	105	26	2	2023-09-22 18:17:39.266222	2023-09-22 18:17:39.266222
295	28	26	3	2023-09-22 18:17:39.270565	2023-09-22 18:17:39.270565
296	24	26	4	2023-09-22 18:17:39.274802	2023-09-22 18:17:39.274802
297	38	26	5	2023-09-22 18:17:39.278939	2023-09-22 18:17:39.278939
298	3	26	6	2023-09-22 18:17:39.283192	2023-09-22 18:17:39.283192
299	4	26	7	2023-09-22 18:17:39.287534	2023-09-22 18:17:39.287534
300	97	26	8	2023-09-22 18:17:39.291604	2023-09-22 18:17:39.291604
301	15	26	9	2023-09-22 18:17:39.29567	2023-09-22 18:17:39.29567
302	96	26	10	2023-09-22 18:17:39.299578	2023-09-22 18:17:39.299578
303	19	26	11	2023-09-22 18:17:39.303602	2023-09-22 18:17:39.303602
304	53	26	12	2023-09-22 18:17:39.307431	2023-09-22 18:17:39.307431
305	43	26	13	2023-09-22 18:17:39.311467	2023-09-22 18:17:39.311467
306	79	26	14	2023-09-22 18:17:39.315288	2023-09-22 18:17:39.315288
307	62	26	15	2023-09-22 18:17:39.319089	2023-09-22 18:17:39.319089
308	82	26	16	2023-09-22 18:17:39.322919	2023-09-22 18:17:39.322919
309	90	26	17	2023-09-22 18:17:39.327102	2023-09-22 18:17:39.327102
310	46	26	18	2023-09-22 18:17:39.331805	2023-09-22 18:17:39.331805
311	101	26	19	2023-09-22 18:17:39.335297	2023-09-22 18:17:39.335297
312	94	26	20	2023-09-22 18:17:39.341706	2023-09-22 18:17:39.341706
313	61	26	21	2023-09-22 18:17:39.346243	2023-09-22 18:17:39.346243
314	30	26	22	2023-09-22 18:17:39.351115	2023-09-22 18:17:39.351115
315	34	26	23	2023-09-22 18:17:39.355965	2023-09-22 18:17:39.355965
316	45	26	24	2023-09-22 18:17:39.36023	2023-09-22 18:17:39.36023
317	48	26	25	2023-09-22 18:17:39.364377	2023-09-22 18:17:39.364377
318	73	26	26	2023-09-22 18:17:39.368674	2023-09-22 18:17:39.368674
319	31	26	27	2023-09-22 18:17:39.373276	2023-09-22 18:17:39.373276
320	29	26	28	2023-09-22 18:17:39.37794	2023-09-22 18:17:39.37794
321	88	26	29	2023-09-22 18:17:39.382225	2023-09-22 18:17:39.382225
322	77	26	30	2023-09-22 18:17:39.386527	2023-09-22 18:17:39.386527
323	65	19	1	2023-09-22 18:17:39.72044	2023-09-22 18:17:39.72044
324	30	19	2	2023-09-22 18:17:39.724567	2023-09-22 18:17:39.724567
325	53	19	3	2023-09-22 18:17:39.728636	2023-09-22 18:17:39.728636
326	48	19	4	2023-09-22 18:17:39.733334	2023-09-22 18:17:39.733334
327	34	19	5	2023-09-22 18:17:39.737429	2023-09-22 18:17:39.737429
328	62	19	6	2023-09-22 18:17:39.741758	2023-09-22 18:17:39.741758
329	14	19	7	2023-09-22 18:17:39.745854	2023-09-22 18:17:39.745854
330	83	19	8	2023-09-22 18:17:39.749916	2023-09-22 18:17:39.749916
331	16	19	9	2023-09-22 18:17:39.754115	2023-09-22 18:17:39.754115
332	112	19	10	2023-09-22 18:17:39.758097	2023-09-22 18:17:39.758097
333	63	19	11	2023-09-22 18:17:39.761858	2023-09-22 18:17:39.761858
334	100	19	12	2023-09-22 18:17:39.765413	2023-09-22 18:17:39.765413
335	102	19	13	2023-09-22 18:17:39.769096	2023-09-22 18:17:39.769096
336	18	19	14	2023-09-22 18:17:39.772777	2023-09-22 18:17:39.772777
337	74	19	15	2023-09-22 18:17:39.777236	2023-09-22 18:17:39.777236
338	15	19	16	2023-09-22 18:17:39.780575	2023-09-22 18:17:39.780575
339	91	19	17	2023-09-22 18:17:39.786802	2023-09-22 18:17:39.786802
340	96	19	18	2023-09-22 18:17:39.791797	2023-09-22 18:17:39.791797
341	39	19	19	2023-09-22 18:17:39.796566	2023-09-22 18:17:39.796566
342	47	19	20	2023-09-22 18:17:39.801162	2023-09-22 18:17:39.801162
343	2	19	21	2023-09-22 18:17:39.805618	2023-09-22 18:17:39.805618
344	56	19	22	2023-09-22 18:17:39.809834	2023-09-22 18:17:39.809834
345	26	19	23	2023-09-22 18:17:39.814123	2023-09-22 18:17:39.814123
346	95	19	24	2023-09-22 18:17:39.818499	2023-09-22 18:17:39.818499
347	78	19	25	2023-09-22 18:17:39.822884	2023-09-22 18:17:39.822884
348	54	19	26	2023-09-22 18:17:39.826949	2023-09-22 18:17:39.826949
349	4	19	27	2023-09-22 18:17:39.831136	2023-09-22 18:17:39.831136
350	37	19	28	2023-09-22 18:17:39.835283	2023-09-22 18:17:39.835283
351	17	19	29	2023-09-22 18:17:39.839202	2023-09-22 18:17:39.839202
352	97	19	30	2023-09-22 18:17:39.843097	2023-09-22 18:17:39.843097
353	103	20	1	2023-09-22 18:17:40.168495	2023-09-22 18:17:40.168495
354	68	20	2	2023-09-22 18:17:40.172536	2023-09-22 18:17:40.172536
355	116	20	3	2023-09-22 18:17:40.176227	2023-09-22 18:17:40.176227
356	48	20	4	2023-09-22 18:17:40.180106	2023-09-22 18:17:40.180106
357	25	20	5	2023-09-22 18:17:40.18391	2023-09-22 18:17:40.18391
358	71	20	6	2023-09-22 18:17:40.187893	2023-09-22 18:17:40.187893
359	91	20	7	2023-09-22 18:17:40.191755	2023-09-22 18:17:40.191755
360	66	20	8	2023-09-22 18:17:40.195541	2023-09-22 18:17:40.195541
361	36	20	9	2023-09-22 18:17:40.199988	2023-09-22 18:17:40.199988
362	81	20	10	2023-09-22 18:17:40.203388	2023-09-22 18:17:40.203388
363	95	20	11	2023-09-22 18:17:40.210226	2023-09-22 18:17:40.210226
364	87	20	12	2023-09-22 18:17:40.21486	2023-09-22 18:17:40.21486
365	44	20	13	2023-09-22 18:17:40.219726	2023-09-22 18:17:40.219726
366	50	20	14	2023-09-22 18:17:40.224562	2023-09-22 18:17:40.224562
367	29	20	15	2023-09-22 18:17:40.229179	2023-09-22 18:17:40.229179
368	113	20	16	2023-09-22 18:17:40.234154	2023-09-22 18:17:40.234154
369	27	20	17	2023-09-22 18:17:40.23852	2023-09-22 18:17:40.23852
370	40	20	18	2023-09-22 18:17:40.243154	2023-09-22 18:17:40.243154
371	35	20	19	2023-09-22 18:17:40.247698	2023-09-22 18:17:40.247698
372	45	20	20	2023-09-22 18:17:40.251844	2023-09-22 18:17:40.251844
373	55	20	21	2023-09-22 18:17:40.255649	2023-09-22 18:17:40.255649
374	62	20	22	2023-09-22 18:17:40.25959	2023-09-22 18:17:40.25959
375	51	20	23	2023-09-22 18:17:40.263434	2023-09-22 18:17:40.263434
376	82	20	24	2023-09-22 18:17:40.267194	2023-09-22 18:17:40.267194
377	79	20	25	2023-09-22 18:17:40.270992	2023-09-22 18:17:40.270992
378	30	20	26	2023-09-22 18:17:40.274823	2023-09-22 18:17:40.274823
379	100	20	27	2023-09-22 18:17:40.278764	2023-09-22 18:17:40.278764
380	23	20	28	2023-09-22 18:17:40.282971	2023-09-22 18:17:40.282971
381	77	20	29	2023-09-22 18:17:40.286919	2023-09-22 18:17:40.286919
382	6	20	30	2023-09-22 18:17:40.291007	2023-09-22 18:17:40.291007
383	62	24	1	2023-09-22 18:17:40.622732	2023-09-22 18:17:40.622732
384	38	24	2	2023-09-22 18:17:40.628559	2023-09-22 18:17:40.628559
385	10	24	3	2023-09-22 18:17:40.633512	2023-09-22 18:17:40.633512
386	83	24	4	2023-09-22 18:17:40.637827	2023-09-22 18:17:40.637827
387	34	24	5	2023-09-22 18:17:40.641619	2023-09-22 18:17:40.641619
388	94	24	6	2023-09-22 18:17:40.646005	2023-09-22 18:17:40.646005
389	100	24	7	2023-09-22 18:17:40.650864	2023-09-22 18:17:40.650864
390	21	24	8	2023-09-22 18:17:40.655493	2023-09-22 18:17:40.655493
391	60	24	9	2023-09-22 18:17:40.660704	2023-09-22 18:17:40.660704
392	103	24	10	2023-09-22 18:17:40.664831	2023-09-22 18:17:40.664831
393	33	24	11	2023-09-22 18:17:40.668563	2023-09-22 18:17:40.668563
394	9	24	12	2023-09-22 18:17:40.672399	2023-09-22 18:17:40.672399
395	7	24	13	2023-09-22 18:17:40.676135	2023-09-22 18:17:40.676135
396	25	24	14	2023-09-22 18:17:40.680015	2023-09-22 18:17:40.680015
397	111	24	15	2023-09-22 18:17:40.684119	2023-09-22 18:17:40.684119
398	72	24	16	2023-09-22 18:17:40.688215	2023-09-22 18:17:40.688215
399	106	24	17	2023-09-22 18:17:40.692182	2023-09-22 18:17:40.692182
400	36	24	18	2023-09-22 18:17:40.697586	2023-09-22 18:17:40.697586
401	43	24	19	2023-09-22 18:17:40.702234	2023-09-22 18:17:40.702234
402	35	24	20	2023-09-22 18:17:40.706658	2023-09-22 18:17:40.706658
403	67	24	21	2023-09-22 18:17:40.711116	2023-09-22 18:17:40.711116
404	30	24	22	2023-09-22 18:17:40.715206	2023-09-22 18:17:40.715206
405	13	24	23	2023-09-22 18:17:40.719825	2023-09-22 18:17:40.719825
406	12	24	24	2023-09-22 18:17:40.724192	2023-09-22 18:17:40.724192
407	18	24	25	2023-09-22 18:17:40.728424	2023-09-22 18:17:40.728424
408	108	24	26	2023-09-22 18:17:40.742682	2023-09-22 18:17:40.742682
409	109	24	27	2023-09-22 18:17:40.770054	2023-09-22 18:17:40.770054
410	23	24	28	2023-09-22 18:17:40.799671	2023-09-22 18:17:40.799671
411	79	24	29	2023-09-22 18:17:40.833113	2023-09-22 18:17:40.833113
412	93	24	30	2023-09-22 18:17:40.837626	2023-09-22 18:17:40.837626
413	116	21	1	2023-09-22 18:17:41.207202	2023-09-22 18:17:41.207202
414	30	21	2	2023-09-22 18:17:41.21197	2023-09-22 18:17:41.21197
415	54	21	3	2023-09-22 18:17:41.216524	2023-09-22 18:17:41.216524
416	91	21	4	2023-09-22 18:17:41.220958	2023-09-22 18:17:41.220958
417	2	21	5	2023-09-22 18:17:41.225306	2023-09-22 18:17:41.225306
418	100	21	6	2023-09-22 18:17:41.229727	2023-09-22 18:17:41.229727
419	105	21	7	2023-09-22 18:17:41.234331	2023-09-22 18:17:41.234331
420	98	21	8	2023-09-22 18:17:41.238588	2023-09-22 18:17:41.238588
421	103	21	9	2023-09-22 18:17:41.242741	2023-09-22 18:17:41.242741
422	28	21	10	2023-09-22 18:17:41.246617	2023-09-22 18:17:41.246617
423	72	21	11	2023-09-22 18:17:41.250366	2023-09-22 18:17:41.250366
424	22	21	12	2023-09-22 18:17:41.254213	2023-09-22 18:17:41.254213
425	96	21	13	2023-09-22 18:17:41.258419	2023-09-22 18:17:41.258419
426	113	21	14	2023-09-22 18:17:41.262638	2023-09-22 18:17:41.262638
427	50	21	15	2023-09-22 18:17:41.26625	2023-09-22 18:17:41.26625
428	43	21	16	2023-09-22 18:17:41.273098	2023-09-22 18:17:41.273098
429	55	21	17	2023-09-22 18:17:41.278298	2023-09-22 18:17:41.278298
430	3	21	18	2023-09-22 18:17:41.283082	2023-09-22 18:17:41.283082
431	79	21	19	2023-09-22 18:17:41.287868	2023-09-22 18:17:41.287868
432	89	21	20	2023-09-22 18:17:41.292285	2023-09-22 18:17:41.292285
433	61	21	21	2023-09-22 18:17:41.296901	2023-09-22 18:17:41.296901
434	60	21	22	2023-09-22 18:17:41.301868	2023-09-22 18:17:41.301868
435	11	21	23	2023-09-22 18:17:41.306234	2023-09-22 18:17:41.306234
436	47	21	24	2023-09-22 18:17:41.310882	2023-09-22 18:17:41.310882
437	90	21	25	2023-09-22 18:17:41.315136	2023-09-22 18:17:41.315136
438	66	21	26	2023-09-22 18:17:41.319646	2023-09-22 18:17:41.319646
439	65	21	27	2023-09-22 18:17:41.323726	2023-09-22 18:17:41.323726
440	49	21	28	2023-09-22 18:17:41.328016	2023-09-22 18:17:41.328016
441	83	21	29	2023-09-22 18:17:41.332123	2023-09-22 18:17:41.332123
442	36	21	30	2023-09-22 18:17:41.336286	2023-09-22 18:17:41.336286
\.


--
-- Name: spree_products_taxons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_products_taxons_id_seq', 442, true);


--
-- Data for Name: spree_promotion_action_line_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_promotion_action_line_items (id, promotion_action_id, variant_id, quantity, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_promotion_action_line_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_promotion_action_line_items_id_seq', 1, false);


--
-- Data for Name: spree_promotion_actions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_promotion_actions (id, promotion_id, "position", type, deleted_at, created_at, updated_at) FROM stdin;
1	1	\N	Spree::Promotion::Actions::FreeShipping	\N	2023-09-22 18:17:41.833439	2023-09-22 18:17:41.833439
\.


--
-- Name: spree_promotion_actions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_promotion_actions_id_seq', 1, true);


--
-- Data for Name: spree_promotion_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_promotion_categories (id, name, created_at, updated_at, code) FROM stdin;
\.


--
-- Name: spree_promotion_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_promotion_categories_id_seq', 1, false);


--
-- Data for Name: spree_promotion_rule_taxons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_promotion_rule_taxons (id, taxon_id, promotion_rule_id, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_promotion_rule_taxons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_promotion_rule_taxons_id_seq', 1, false);


--
-- Data for Name: spree_promotion_rule_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_promotion_rule_users (id, user_id, promotion_rule_id, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_promotion_rule_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_promotion_rule_users_id_seq', 1, false);


--
-- Data for Name: spree_promotion_rules; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_promotion_rules (id, promotion_id, user_id, product_group_id, type, created_at, updated_at, code, preferences) FROM stdin;
1	1	\N	\N	Spree::Promotion::Rules::OptionValue	2023-09-22 18:17:41.823028	2023-09-22 18:17:41.823028	\N	---\n:eligible_values:\n  '1': '23,3'\n:match_policy: any\n
\.


--
-- Name: spree_promotion_rules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_promotion_rules_id_seq', 1, true);


--
-- Data for Name: spree_promotions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_promotions (id, description, expires_at, starts_at, name, type, usage_limit, match_policy, code, advertise, path, created_at, updated_at, promotion_category_id, public_metadata, private_metadata) FROM stdin;
1		\N	\N	free shipping	\N	\N	any	\N	f	\N	2023-09-22 18:17:41.769316	2023-09-22 18:17:41.779166	\N	\N	\N
\.


--
-- Name: spree_promotions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_promotions_id_seq', 1, true);


--
-- Data for Name: spree_promotions_stores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_promotions_stores (id, promotion_id, store_id, created_at, updated_at) FROM stdin;
1	1	1	2023-09-22 18:17:41.772275	2023-09-22 18:17:41.772275
2	1	2	2023-09-22 18:17:41.774897	2023-09-22 18:17:41.774897
3	1	3	2023-09-22 18:17:41.77776	2023-09-22 18:17:41.77776
\.


--
-- Name: spree_promotions_stores_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_promotions_stores_id_seq', 3, true);


--
-- Data for Name: spree_properties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_properties (id, name, presentation, created_at, updated_at, filterable, filter_param, public_metadata, private_metadata) FROM stdin;
4	\N	\N	2023-09-22 18:17:42.213708	2023-09-22 18:17:45.692104	f	\N	\N	\N
5	\N	\N	2023-09-22 18:17:42.34361	2023-09-22 18:17:45.716114	f	\N	\N	\N
9	\N	\N	2023-09-22 18:17:45.810903	2023-09-22 18:18:10.953966	f	\N	\N	\N
10	\N	\N	2023-09-22 18:17:45.845954	2023-09-22 18:18:10.984557	f	\N	\N	\N
6	\N	\N	2023-09-22 18:17:42.374586	2023-09-22 18:18:11.065132	f	\N	\N	\N
7	\N	\N	2023-09-22 18:17:42.401673	2023-09-22 18:18:11.090533	f	\N	\N	\N
8	\N	\N	2023-09-22 18:17:42.430038	2023-09-22 18:18:11.115662	f	\N	\N	\N
3	\N	\N	2023-09-22 18:17:42.185719	2023-09-22 18:18:11.140141	f	\N	\N	\N
11	\N	\N	2023-09-22 18:18:11.158492	2023-09-22 18:18:11.16141	f	\N	\N	\N
12	\N	\N	2023-09-22 18:18:11.178559	2023-09-22 18:18:11.183182	f	\N	\N	\N
13	\N	\N	2023-09-22 18:18:11.194112	2023-09-22 18:18:11.197818	f	\N	\N	\N
14	\N	\N	2023-09-22 18:18:11.206168	2023-09-22 18:18:11.209195	f	\N	\N	\N
15	\N	\N	2023-09-22 18:18:11.216247	2023-09-22 18:18:11.219056	f	\N	\N	\N
16	\N	\N	2023-09-22 18:18:11.225451	2023-09-22 18:18:11.228289	f	\N	\N	\N
1	\N	\N	2023-09-22 18:17:42.018755	2023-09-22 18:18:11.23598	t	\N	\N	\N
2	\N	\N	2023-09-22 18:17:42.157981	2023-09-22 18:18:11.246589	t	\N	\N	\N
\.


--
-- Name: spree_properties_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_properties_id_seq', 16, true);


--
-- Data for Name: spree_property_prototypes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_property_prototypes (id, prototype_id, property_id, created_at, updated_at) FROM stdin;
1	1	1	2023-09-22 18:18:11.291428	2023-09-22 18:18:11.291428
2	1	2	2023-09-22 18:18:11.302749	2023-09-22 18:18:11.302749
3	1	3	2023-09-22 18:18:11.310192	2023-09-22 18:18:11.310192
4	1	14	2023-09-22 18:18:11.317649	2023-09-22 18:18:11.317649
5	1	11	2023-09-22 18:18:11.324043	2023-09-22 18:18:11.324043
6	1	6	2023-09-22 18:18:11.331059	2023-09-22 18:18:11.331059
7	1	7	2023-09-22 18:18:11.337781	2023-09-22 18:18:11.337781
8	1	8	2023-09-22 18:18:11.344606	2023-09-22 18:18:11.344606
9	2	12	2023-09-22 18:18:11.355809	2023-09-22 18:18:11.355809
10	2	13	2023-09-22 18:18:11.362269	2023-09-22 18:18:11.362269
11	2	6	2023-09-22 18:18:11.368699	2023-09-22 18:18:11.368699
12	3	13	2023-09-22 18:18:11.380124	2023-09-22 18:18:11.380124
13	3	12	2023-09-22 18:18:11.38681	2023-09-22 18:18:11.38681
\.


--
-- Name: spree_property_prototypes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_property_prototypes_id_seq', 13, true);


--
-- Data for Name: spree_property_translations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_property_translations (id, name, presentation, filter_param, locale, spree_property_id, created_at, updated_at) FROM stdin;
1	manufacturer	Manufacturer	manufacturer	en	1	2023-09-22 18:17:42.020169	2023-09-22 18:17:42.020169
2	brand	Brand	brand	en	2	2023-09-22 18:17:42.159288	2023-09-22 18:17:42.159288
3	model	Model	model	en	3	2023-09-22 18:17:42.187077	2023-09-22 18:17:42.187077
4	shirt_type	Shirt type	shirt_type	en	4	2023-09-22 18:17:42.215331	2023-09-22 18:17:42.215331
5	sleeve_type	Sleeve type	sleeve_type	en	5	2023-09-22 18:17:42.345132	2023-09-22 18:17:42.345132
6	material	Material	material	en	6	2023-09-22 18:17:42.37589	2023-09-22 18:17:42.37589
7	fit	Fit	fit	en	7	2023-09-22 18:17:42.402744	2023-09-22 18:17:42.402744
8	gender	Gender	gender	en	8	2023-09-22 18:17:42.431261	2023-09-22 18:17:42.431261
9	type	type	type	en	9	2023-09-22 18:17:45.812198	2023-09-22 18:17:45.812198
10	collection	collection	collection	en	10	2023-09-22 18:17:45.847297	2023-09-22 18:17:45.847297
11	made_from	Made from	made_from	en	11	2023-09-22 18:18:11.160071	2023-09-22 18:18:11.160071
12	type	Type	type	en	12	2023-09-22 18:18:11.181484	2023-09-22 18:18:11.181484
13	size	Size	size	en	13	2023-09-22 18:18:11.196755	2023-09-22 18:18:11.196755
14	length	Lenght	length	en	14	2023-09-22 18:18:11.208162	2023-09-22 18:18:11.208162
15	color	Color	color	en	15	2023-09-22 18:18:11.218027	2023-09-22 18:18:11.218027
16	collection	Collection	collection	en	16	2023-09-22 18:18:11.227162	2023-09-22 18:18:11.227162
\.


--
-- Name: spree_property_translations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_property_translations_id_seq', 16, true);


--
-- Data for Name: spree_prototype_taxons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_prototype_taxons (id, taxon_id, prototype_id, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_prototype_taxons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_prototype_taxons_id_seq', 1, false);


--
-- Data for Name: spree_prototypes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_prototypes (id, name, created_at, updated_at, public_metadata, private_metadata) FROM stdin;
1	Shirt	2023-09-22 18:18:11.263249	2023-09-22 18:18:11.263249	\N	\N
2	Bag	2023-09-22 18:18:11.347276	2023-09-22 18:18:11.347276	\N	\N
3	Mugs	2023-09-22 18:18:11.371451	2023-09-22 18:18:11.371451	\N	\N
\.


--
-- Name: spree_prototypes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_prototypes_id_seq', 3, true);


--
-- Data for Name: spree_refund_reasons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_refund_reasons (id, name, active, mutable, created_at, updated_at) FROM stdin;
1	Return processing	t	f	2023-09-22 18:09:27.099118	2023-09-22 18:09:27.099118
\.


--
-- Name: spree_refund_reasons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_refund_reasons_id_seq', 1, true);


--
-- Data for Name: spree_refunds; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_refunds (id, payment_id, amount, transaction_id, created_at, updated_at, refund_reason_id, reimbursement_id, public_metadata, private_metadata) FROM stdin;
\.


--
-- Name: spree_refunds_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_refunds_id_seq', 1, false);


--
-- Data for Name: spree_reimbursement_credits; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_reimbursement_credits (id, amount, reimbursement_id, creditable_id, creditable_type, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_reimbursement_credits_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_reimbursement_credits_id_seq', 1, false);


--
-- Data for Name: spree_reimbursement_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_reimbursement_types (id, name, active, mutable, created_at, updated_at, type) FROM stdin;
\.


--
-- Name: spree_reimbursement_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_reimbursement_types_id_seq', 1, false);


--
-- Data for Name: spree_reimbursements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_reimbursements (id, number, reimbursement_status, customer_return_id, order_id, total, created_at, updated_at) FROM stdin;
1	RI049827911	pending	\N	1	\N	2023-09-22 18:18:29.353732	2023-09-22 18:18:29.353732
\.


--
-- Name: spree_reimbursements_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_reimbursements_id_seq', 1, true);


--
-- Data for Name: spree_return_authorization_reasons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_return_authorization_reasons (id, name, active, mutable, created_at, updated_at) FROM stdin;
1	Better price available	t	t	2023-09-22 18:18:29.376268	2023-09-22 18:18:29.376268
2	Missed estimated delivery date	t	t	2023-09-22 18:18:29.382918	2023-09-22 18:18:29.382918
3	Missing parts or accessories	t	t	2023-09-22 18:18:29.392388	2023-09-22 18:18:29.392388
4	Damaged/Defective	t	t	2023-09-22 18:18:29.396922	2023-09-22 18:18:29.396922
5	Different from what was ordered	t	t	2023-09-22 18:18:29.401136	2023-09-22 18:18:29.401136
6	Different from description	t	t	2023-09-22 18:18:29.40609	2023-09-22 18:18:29.40609
7	No longer needed/wanted	t	t	2023-09-22 18:18:29.410882	2023-09-22 18:18:29.410882
8	Accidental order	t	t	2023-09-22 18:18:29.42084	2023-09-22 18:18:29.42084
9	Unauthorized purchase	t	t	2023-09-22 18:18:29.424853	2023-09-22 18:18:29.424853
\.


--
-- Name: spree_return_authorization_reasons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_return_authorization_reasons_id_seq', 9, true);


--
-- Data for Name: spree_return_authorizations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_return_authorizations (id, number, state, order_id, memo, created_at, updated_at, stock_location_id, return_authorization_reason_id) FROM stdin;
\.


--
-- Name: spree_return_authorizations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_return_authorizations_id_seq', 1, false);


--
-- Data for Name: spree_return_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_return_items (id, return_authorization_id, inventory_unit_id, exchange_variant_id, created_at, updated_at, pre_tax_amount, included_tax_total, additional_tax_total, reception_status, acceptance_status, customer_return_id, reimbursement_id, acceptance_status_errors, preferred_reimbursement_type_id, override_reimbursement_type_id, resellable) FROM stdin;
\.


--
-- Name: spree_return_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_return_items_id_seq', 1, false);


--
-- Data for Name: spree_role_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_role_users (id, role_id, user_id, created_at, updated_at) FROM stdin;
1	1	1	2023-09-22 18:09:49.110982	2023-09-22 18:09:49.110982
\.


--
-- Name: spree_role_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_role_users_id_seq', 1, true);


--
-- Data for Name: spree_roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_roles (id, name, created_at, updated_at) FROM stdin;
1	admin	2023-09-22 18:09:27.058933	2023-09-22 18:09:27.058933
\.


--
-- Name: spree_roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_roles_id_seq', 1, true);


--
-- Data for Name: spree_shipments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_shipments (id, tracking, number, cost, shipped_at, order_id, address_id, state, created_at, updated_at, stock_location_id, adjustment_total, additional_tax_total, promo_total, included_tax_total, pre_tax_amount, taxable_adjustment_total, non_taxable_adjustment_total, public_metadata, private_metadata) FROM stdin;
1	\N	H68479516977	0.00	\N	1	\N	pending	2023-09-22 18:18:28.655184	2023-09-22 18:18:28.958009	1	0.00	0.00	0.00	0.00	0.0000	0.00	0.00	\N	\N
2	\N	H13517731960	5.00	\N	2	1	pending	2023-09-22 18:18:28.727923	2023-09-22 18:18:29.307832	1	0.00	0.00	0.00	0.00	0.0000	0.00	0.00	\N	\N
\.


--
-- Name: spree_shipments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_shipments_id_seq', 2, true);


--
-- Data for Name: spree_shipping_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_shipping_categories (id, name, created_at, updated_at) FROM stdin;
1	Default	2023-09-22 18:09:27.125169	2023-09-22 18:09:27.125169
2	Digital	2023-09-22 18:09:27.14601	2023-09-22 18:09:27.14601
\.


--
-- Name: spree_shipping_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_shipping_categories_id_seq', 2, true);


--
-- Data for Name: spree_shipping_method_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_shipping_method_categories (id, shipping_method_id, shipping_category_id, created_at, updated_at) FROM stdin;
1	1	1	2023-09-22 18:17:13.432072	2023-09-22 18:17:13.432072
2	2	1	2023-09-22 18:17:13.461115	2023-09-22 18:17:13.461115
3	3	1	2023-09-22 18:17:13.480147	2023-09-22 18:17:13.480147
4	4	1	2023-09-22 18:17:13.500441	2023-09-22 18:17:13.500441
5	5	1	2023-09-22 18:17:13.518989	2023-09-22 18:17:13.518989
\.


--
-- Name: spree_shipping_method_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_shipping_method_categories_id_seq', 5, true);


--
-- Data for Name: spree_shipping_method_zones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_shipping_method_zones (id, shipping_method_id, zone_id, created_at, updated_at) FROM stdin;
1	1	3	2023-09-22 18:17:13.435071	2023-09-22 18:17:13.435071
2	2	3	2023-09-22 18:17:13.4623	2023-09-22 18:17:13.4623
3	3	3	2023-09-22 18:17:13.481556	2023-09-22 18:17:13.481556
4	4	1	2023-09-22 18:17:13.501727	2023-09-22 18:17:13.501727
5	5	1	2023-09-22 18:17:13.519964	2023-09-22 18:17:13.519964
\.


--
-- Name: spree_shipping_method_zones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_shipping_method_zones_id_seq', 5, true);


--
-- Data for Name: spree_shipping_methods; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_shipping_methods (id, name, display_on, deleted_at, created_at, updated_at, tracking_url, admin_name, tax_category_id, code, public_metadata, private_metadata) FROM stdin;
1	UPS Ground (USD)	both	\N	2023-09-22 18:17:13.428599	2023-09-22 18:17:13.428599	\N	\N	\N	\N	\N	\N
2	UPS Two Day (USD)	both	\N	2023-09-22 18:17:13.458448	2023-09-22 18:17:13.458448	\N	\N	\N	\N	\N	\N
3	UPS One Day (USD)	both	\N	2023-09-22 18:17:13.47755	2023-09-22 18:17:13.47755	\N	\N	\N	\N	\N	\N
4	UPS Ground (EU)	both	\N	2023-09-22 18:17:13.497591	2023-09-22 18:17:13.497591	\N	\N	\N	\N	\N	\N
5	UPS Ground (EUR)	both	\N	2023-09-22 18:17:13.516644	2023-09-22 18:17:13.516644	\N	\N	\N	\N	\N	\N
\.


--
-- Name: spree_shipping_methods_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_shipping_methods_id_seq', 5, true);


--
-- Data for Name: spree_shipping_rates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_shipping_rates (id, shipment_id, shipping_method_id, selected, cost, created_at, updated_at, tax_rate_id) FROM stdin;
8	2	2	f	10.00	2023-09-22 18:18:29.294059	2023-09-22 18:18:29.29839	\N
9	2	3	f	15.00	2023-09-22 18:18:29.295346	2023-09-22 18:18:29.29839	\N
7	2	1	t	5.00	2023-09-22 18:18:29.292589	2023-09-22 18:18:29.300921	\N
\.


--
-- Name: spree_shipping_rates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_shipping_rates_id_seq', 9, true);


--
-- Data for Name: spree_state_changes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_state_changes (id, name, previous_state, stateful_id, user_id, stateful_type, next_state, created_at, updated_at) FROM stdin;
1	payment	\N	1	\N	Spree::Order	balance_due	2023-09-22 18:18:28.913469	2023-09-22 18:18:28.913469
2	shipment	\N	1	\N	Spree::Order	pending	2023-09-22 18:18:28.927053	2023-09-22 18:18:28.927053
3	payment	\N	2	\N	Spree::Order	balance_due	2023-09-22 18:18:28.995473	2023-09-22 18:18:28.995473
4	shipment	\N	2	\N	Spree::Order	pending	2023-09-22 18:18:29.195349	2023-09-22 18:18:29.195349
\.


--
-- Name: spree_state_changes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_state_changes_id_seq', 4, true);


--
-- Data for Name: spree_states; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_states (id, name, abbr, country_id, updated_at, created_at) FROM stdin;
1	Australian Capital Territory	ACT	12	2023-09-22 18:09:23.004171	2023-09-22 18:09:23.004171
2	New South Wales	NSW	12	2023-09-22 18:09:23.010537	2023-09-22 18:09:23.010537
3	Northern Territory	NT	12	2023-09-22 18:09:23.016385	2023-09-22 18:09:23.016385
4	Queensland	QLD	12	2023-09-22 18:09:23.022087	2023-09-22 18:09:23.022087
5	South Australia	SA	12	2023-09-22 18:09:23.027741	2023-09-22 18:09:23.027741
6	Tasmania	TAS	12	2023-09-22 18:09:23.033024	2023-09-22 18:09:23.033024
7	Victoria	VIC	12	2023-09-22 18:09:23.038334	2023-09-22 18:09:23.038334
8	Western Australia	WA	12	2023-09-22 18:09:23.04472	2023-09-22 18:09:23.04472
9	Acre	AC	29	2023-09-22 18:09:23.052574	2023-09-22 18:09:23.052574
10	Alagoas	AL	29	2023-09-22 18:09:23.058258	2023-09-22 18:09:23.058258
11	Amazonas	AM	29	2023-09-22 18:09:23.063873	2023-09-22 18:09:23.063873
12	Amapá	AP	29	2023-09-22 18:09:23.069125	2023-09-22 18:09:23.069125
13	Bahia	BA	29	2023-09-22 18:09:23.079751	2023-09-22 18:09:23.079751
14	Ceará	CE	29	2023-09-22 18:09:23.085895	2023-09-22 18:09:23.085895
15	Distrito Federal	DF	29	2023-09-22 18:09:23.091942	2023-09-22 18:09:23.091942
16	Espírito Santo	ES	29	2023-09-22 18:09:23.097641	2023-09-22 18:09:23.097641
17	Goiás	GO	29	2023-09-22 18:09:23.103172	2023-09-22 18:09:23.103172
18	Maranhão	MA	29	2023-09-22 18:09:23.109099	2023-09-22 18:09:23.109099
19	Minas Gerais	MG	29	2023-09-22 18:09:23.114859	2023-09-22 18:09:23.114859
20	Mato Grosso do Sul	MS	29	2023-09-22 18:09:23.120577	2023-09-22 18:09:23.120577
21	Mato Grosso	MT	29	2023-09-22 18:09:23.126347	2023-09-22 18:09:23.126347
22	Pará	PA	29	2023-09-22 18:09:23.13218	2023-09-22 18:09:23.13218
23	Paraíba	PB	29	2023-09-22 18:09:23.137833	2023-09-22 18:09:23.137833
24	Pernambuco	PE	29	2023-09-22 18:09:23.146261	2023-09-22 18:09:23.146261
25	Piauí	PI	29	2023-09-22 18:09:23.152484	2023-09-22 18:09:23.152484
26	Paraná	PR	29	2023-09-22 18:09:23.160465	2023-09-22 18:09:23.160465
27	Rio de Janeiro	RJ	29	2023-09-22 18:09:23.166893	2023-09-22 18:09:23.166893
28	Rio Grande do Norte	RN	29	2023-09-22 18:09:23.174974	2023-09-22 18:09:23.174974
29	Rondônia	RO	29	2023-09-22 18:09:23.181189	2023-09-22 18:09:23.181189
30	Roraima	RR	29	2023-09-22 18:09:23.187347	2023-09-22 18:09:23.187347
31	Rio Grande do Sul	RS	29	2023-09-22 18:09:23.19294	2023-09-22 18:09:23.19294
32	Santa Catarina	SC	29	2023-09-22 18:09:23.199149	2023-09-22 18:09:23.199149
33	Sergipe	SE	29	2023-09-22 18:09:23.205073	2023-09-22 18:09:23.205073
34	São Paulo	SP	29	2023-09-22 18:09:23.21155	2023-09-22 18:09:23.21155
35	Tocantins	TO	29	2023-09-22 18:09:23.217524	2023-09-22 18:09:23.217524
36	Alberta	AB	35	2023-09-22 18:09:23.224872	2023-09-22 18:09:23.224872
37	British Columbia	BC	35	2023-09-22 18:09:23.231618	2023-09-22 18:09:23.231618
38	Manitoba	MB	35	2023-09-22 18:09:23.238721	2023-09-22 18:09:23.238721
39	New Brunswick	NB	35	2023-09-22 18:09:23.24601	2023-09-22 18:09:23.24601
40	Newfoundland and Labrador	NL	35	2023-09-22 18:09:23.251786	2023-09-22 18:09:23.251786
41	Nova Scotia	NS	35	2023-09-22 18:09:23.25818	2023-09-22 18:09:23.25818
42	Northwest Territories	NT	35	2023-09-22 18:09:23.26429	2023-09-22 18:09:23.26429
43	Nunavut	NU	35	2023-09-22 18:09:23.270237	2023-09-22 18:09:23.270237
44	Ontario	ON	35	2023-09-22 18:09:23.276004	2023-09-22 18:09:23.276004
45	Prince Edward Island	PE	35	2023-09-22 18:09:23.281818	2023-09-22 18:09:23.281818
46	Quebec	QC	35	2023-09-22 18:09:23.287623	2023-09-22 18:09:23.287623
47	Saskatchewan	SK	35	2023-09-22 18:09:23.293558	2023-09-22 18:09:23.293558
48	Yukon Territory	YT	35	2023-09-22 18:09:23.29963	2023-09-22 18:09:23.29963
49	Anhui Sheng	AH	45	2023-09-22 18:09:23.307018	2023-09-22 18:09:23.307018
50	Beijing Shi	BJ	45	2023-09-22 18:09:23.313592	2023-09-22 18:09:23.313592
51	Chongqing Shi	CQ	45	2023-09-22 18:09:23.320932	2023-09-22 18:09:23.320932
52	Fujian Sheng	FJ	45	2023-09-22 18:09:23.328164	2023-09-22 18:09:23.328164
53	Guangdong Sheng	GD	45	2023-09-22 18:09:23.334607	2023-09-22 18:09:23.334607
54	Gansu Sheng	GS	45	2023-09-22 18:09:23.340527	2023-09-22 18:09:23.340527
55	Guangxi Zhuangzu Zizhiqu	GX	45	2023-09-22 18:09:23.346791	2023-09-22 18:09:23.346791
56	Guizhou Sheng	GZ	45	2023-09-22 18:09:23.352988	2023-09-22 18:09:23.352988
57	Henan Sheng	HA	45	2023-09-22 18:09:23.3602	2023-09-22 18:09:23.3602
58	Hubei Sheng	HB	45	2023-09-22 18:09:23.365756	2023-09-22 18:09:23.365756
59	Hebei Sheng	HE	45	2023-09-22 18:09:23.371168	2023-09-22 18:09:23.371168
60	Hainan Sheng	HI	45	2023-09-22 18:09:23.376586	2023-09-22 18:09:23.376586
61	Heilongjiang Sheng	HL	45	2023-09-22 18:09:23.382723	2023-09-22 18:09:23.382723
62	Hunan Sheng	HN	45	2023-09-22 18:09:23.388689	2023-09-22 18:09:23.388689
63	Jilin Sheng	JL	45	2023-09-22 18:09:23.395462	2023-09-22 18:09:23.395462
64	Jiangsu Sheng	JS	45	2023-09-22 18:09:23.404163	2023-09-22 18:09:23.404163
65	Jiangxi Sheng	JX	45	2023-09-22 18:09:23.411398	2023-09-22 18:09:23.411398
66	Liaoning Sheng	LN	45	2023-09-22 18:09:23.418203	2023-09-22 18:09:23.418203
67	Nei Mongol Zizhiqu	NM	45	2023-09-22 18:09:23.424957	2023-09-22 18:09:23.424957
68	Ningxia Huizi Zizhiqu	NX	45	2023-09-22 18:09:23.431005	2023-09-22 18:09:23.431005
69	Qinghai Sheng	QH	45	2023-09-22 18:09:23.437444	2023-09-22 18:09:23.437444
70	Sichuan Sheng	SC	45	2023-09-22 18:09:23.44342	2023-09-22 18:09:23.44342
71	Shandong Sheng	SD	45	2023-09-22 18:09:23.449693	2023-09-22 18:09:23.449693
72	Shanghai Shi	SH	45	2023-09-22 18:09:23.455501	2023-09-22 18:09:23.455501
73	Shaanxi Sheng	SN	45	2023-09-22 18:09:23.462943	2023-09-22 18:09:23.462943
74	Shanxi Sheng	SX	45	2023-09-22 18:09:23.469963	2023-09-22 18:09:23.469963
75	Tianjin Shi	TJ	45	2023-09-22 18:09:23.478035	2023-09-22 18:09:23.478035
76	Xinjiang Uygur Zizhiqu	XJ	45	2023-09-22 18:09:23.484131	2023-09-22 18:09:23.484131
77	Xizang Zizhiqu	XZ	45	2023-09-22 18:09:23.492063	2023-09-22 18:09:23.492063
78	Yunnan Sheng	YN	45	2023-09-22 18:09:23.49946	2023-09-22 18:09:23.49946
79	Zhejiang Sheng	ZJ	45	2023-09-22 18:09:23.505706	2023-09-22 18:09:23.505706
80	Almería	AL	64	2023-09-22 18:09:23.511297	2023-09-22 18:09:23.511297
81	Cádiz	CA	64	2023-09-22 18:09:23.511297	2023-09-22 18:09:23.511297
82	Córdoba	CO	64	2023-09-22 18:09:23.511297	2023-09-22 18:09:23.511297
83	Granada	GR	64	2023-09-22 18:09:23.511297	2023-09-22 18:09:23.511297
84	Huelva	H	64	2023-09-22 18:09:23.511297	2023-09-22 18:09:23.511297
85	Jaén	J	64	2023-09-22 18:09:23.511297	2023-09-22 18:09:23.511297
86	Málaga	MA	64	2023-09-22 18:09:23.511297	2023-09-22 18:09:23.511297
87	Sevilla	SE	64	2023-09-22 18:09:23.511297	2023-09-22 18:09:23.511297
88	Huesca	HU	64	2023-09-22 18:09:23.513209	2023-09-22 18:09:23.513209
89	Teruel	TE	64	2023-09-22 18:09:23.513209	2023-09-22 18:09:23.513209
90	Zaragoza	Z	64	2023-09-22 18:09:23.513209	2023-09-22 18:09:23.513209
91	Asturias	O	64	2023-09-22 18:09:23.514688	2023-09-22 18:09:23.514688
92	Cantabria	S	64	2023-09-22 18:09:23.515927	2023-09-22 18:09:23.515927
93	Ceuta	CE	64	2023-09-22 18:09:23.521278	2023-09-22 18:09:23.521278
94	Ávila	AV	64	2023-09-22 18:09:23.524025	2023-09-22 18:09:23.524025
95	Burgos	BU	64	2023-09-22 18:09:23.524025	2023-09-22 18:09:23.524025
96	León	LE	64	2023-09-22 18:09:23.524025	2023-09-22 18:09:23.524025
97	Palencia	P	64	2023-09-22 18:09:23.524025	2023-09-22 18:09:23.524025
98	Salamanca	SA	64	2023-09-22 18:09:23.524025	2023-09-22 18:09:23.524025
99	Segovia	SG	64	2023-09-22 18:09:23.524025	2023-09-22 18:09:23.524025
100	Soria	SO	64	2023-09-22 18:09:23.524025	2023-09-22 18:09:23.524025
101	Valladolid	VA	64	2023-09-22 18:09:23.524025	2023-09-22 18:09:23.524025
102	Zamora	ZA	64	2023-09-22 18:09:23.524025	2023-09-22 18:09:23.524025
103	Albacete	AB	64	2023-09-22 18:09:23.525885	2023-09-22 18:09:23.525885
104	Ciudad Real	CR	64	2023-09-22 18:09:23.525885	2023-09-22 18:09:23.525885
105	Cuenca	CU	64	2023-09-22 18:09:23.525885	2023-09-22 18:09:23.525885
106	Guadalajara	GU	64	2023-09-22 18:09:23.525885	2023-09-22 18:09:23.525885
107	Toledo	TO	64	2023-09-22 18:09:23.525885	2023-09-22 18:09:23.525885
108	Las Palmas	GC	64	2023-09-22 18:09:23.527535	2023-09-22 18:09:23.527535
109	Santa Cruz de Tenerife	TF	64	2023-09-22 18:09:23.527535	2023-09-22 18:09:23.527535
110	Barcelona	B	64	2023-09-22 18:09:23.52894	2023-09-22 18:09:23.52894
111	Girona	GI	64	2023-09-22 18:09:23.52894	2023-09-22 18:09:23.52894
112	Lleida	L	64	2023-09-22 18:09:23.52894	2023-09-22 18:09:23.52894
113	Tarragona	T	64	2023-09-22 18:09:23.52894	2023-09-22 18:09:23.52894
114	Badajoz	BA	64	2023-09-22 18:09:23.530477	2023-09-22 18:09:23.530477
115	Cáceres	CC	64	2023-09-22 18:09:23.530477	2023-09-22 18:09:23.530477
116	A Coruña	C	64	2023-09-22 18:09:23.531894	2023-09-22 18:09:23.531894
117	Lugo	LU	64	2023-09-22 18:09:23.531894	2023-09-22 18:09:23.531894
118	Ourense	OR	64	2023-09-22 18:09:23.531894	2023-09-22 18:09:23.531894
119	Pontevedra	PO	64	2023-09-22 18:09:23.531894	2023-09-22 18:09:23.531894
120	Balears	PM	64	2023-09-22 18:09:23.533214	2023-09-22 18:09:23.533214
121	Murcia	MU	64	2023-09-22 18:09:23.534674	2023-09-22 18:09:23.534674
122	Madrid	M	64	2023-09-22 18:09:23.536855	2023-09-22 18:09:23.536855
123	Melilla	ML	64	2023-09-22 18:09:23.541717	2023-09-22 18:09:23.541717
124	Navarra / Nafarroa	NA	64	2023-09-22 18:09:23.544305	2023-09-22 18:09:23.544305
125	Vizcaya / Bizkaia	BI	64	2023-09-22 18:09:23.545688	2023-09-22 18:09:23.545688
126	Gipuzkoa	SS	64	2023-09-22 18:09:23.545688	2023-09-22 18:09:23.545688
127	Álava	VI	64	2023-09-22 18:09:23.545688	2023-09-22 18:09:23.545688
128	La Rioja	LO	64	2023-09-22 18:09:23.547314	2023-09-22 18:09:23.547314
129	Alicante	A	64	2023-09-22 18:09:23.548759	2023-09-22 18:09:23.548759
130	Castellón	CS	64	2023-09-22 18:09:23.548759	2023-09-22 18:09:23.548759
131	Valencia / València	V	64	2023-09-22 18:09:23.548759	2023-09-22 18:09:23.548759
132	Andaman and Nicobar Islands	AN	99	2023-09-22 18:09:23.556114	2023-09-22 18:09:23.556114
133	Andhra Pradesh	AP	99	2023-09-22 18:09:23.561901	2023-09-22 18:09:23.561901
134	Arunachal Pradesh	AR	99	2023-09-22 18:09:23.567262	2023-09-22 18:09:23.567262
135	Assam	AS	99	2023-09-22 18:09:23.572956	2023-09-22 18:09:23.572956
136	Bihar	BR	99	2023-09-22 18:09:23.580686	2023-09-22 18:09:23.580686
137	Chandigarh	CH	99	2023-09-22 18:09:23.588649	2023-09-22 18:09:23.588649
138	Chhattisgarh	CT	99	2023-09-22 18:09:23.595555	2023-09-22 18:09:23.595555
139	Daman and Diu	DD	99	2023-09-22 18:09:23.601985	2023-09-22 18:09:23.601985
140	Delhi	DL	99	2023-09-22 18:09:23.608641	2023-09-22 18:09:23.608641
141	Dadra and Nagar Haveli	DN	99	2023-09-22 18:09:23.615701	2023-09-22 18:09:23.615701
142	Goa	GA	99	2023-09-22 18:09:23.626522	2023-09-22 18:09:23.626522
143	Gujarat	GJ	99	2023-09-22 18:09:23.636775	2023-09-22 18:09:23.636775
144	Himachal Pradesh	HP	99	2023-09-22 18:09:23.646295	2023-09-22 18:09:23.646295
145	Haryana	HR	99	2023-09-22 18:09:23.654389	2023-09-22 18:09:23.654389
146	Jharkhand	JH	99	2023-09-22 18:09:23.664656	2023-09-22 18:09:23.664656
147	Jammu and Kashmir	JK	99	2023-09-22 18:09:23.673965	2023-09-22 18:09:23.673965
148	Karnataka	KA	99	2023-09-22 18:09:23.680648	2023-09-22 18:09:23.680648
149	Kerala	KL	99	2023-09-22 18:09:23.691979	2023-09-22 18:09:23.691979
150	Lakshadweep	LD	99	2023-09-22 18:09:23.703837	2023-09-22 18:09:23.703837
151	Maharashtra	MH	99	2023-09-22 18:09:23.715507	2023-09-22 18:09:23.715507
152	Meghalaya	ML	99	2023-09-22 18:09:23.725894	2023-09-22 18:09:23.725894
153	Manipur	MN	99	2023-09-22 18:09:23.734165	2023-09-22 18:09:23.734165
154	Madhya Pradesh	MP	99	2023-09-22 18:09:23.742983	2023-09-22 18:09:23.742983
155	Mizoram	MZ	99	2023-09-22 18:09:23.752901	2023-09-22 18:09:23.752901
156	Nagaland	NL	99	2023-09-22 18:09:23.760821	2023-09-22 18:09:23.760821
157	Odisha	OR	99	2023-09-22 18:09:23.769597	2023-09-22 18:09:23.769597
158	Punjab	PB	99	2023-09-22 18:09:23.77875	2023-09-22 18:09:23.77875
159	Puducherry	PY	99	2023-09-22 18:09:23.786777	2023-09-22 18:09:23.786777
160	Rajasthan	RJ	99	2023-09-22 18:09:23.794698	2023-09-22 18:09:23.794698
161	Sikkim	SK	99	2023-09-22 18:09:23.802673	2023-09-22 18:09:23.802673
162	Telangana	TG	99	2023-09-22 18:09:23.809207	2023-09-22 18:09:23.809207
163	Tamil Nadu	TN	99	2023-09-22 18:09:23.817415	2023-09-22 18:09:23.817415
164	Tripura	TR	99	2023-09-22 18:09:23.824755	2023-09-22 18:09:23.824755
165	Uttar Pradesh	UP	99	2023-09-22 18:09:23.831433	2023-09-22 18:09:23.831433
166	Uttarakhand	UT	99	2023-09-22 18:09:23.83879	2023-09-22 18:09:23.83879
167	West Bengal	WB	99	2023-09-22 18:09:23.845451	2023-09-22 18:09:23.845451
168	Alessandria	AL	103	2023-09-22 18:09:23.851472	2023-09-22 18:09:23.851472
169	Asti	AT	103	2023-09-22 18:09:23.851472	2023-09-22 18:09:23.851472
170	Biella	BI	103	2023-09-22 18:09:23.851472	2023-09-22 18:09:23.851472
171	Cuneo	CN	103	2023-09-22 18:09:23.851472	2023-09-22 18:09:23.851472
172	Novara	NO	103	2023-09-22 18:09:23.851472	2023-09-22 18:09:23.851472
173	Torino	TO	103	2023-09-22 18:09:23.851472	2023-09-22 18:09:23.851472
174	Verbano-Cusio-Ossola	VB	103	2023-09-22 18:09:23.851472	2023-09-22 18:09:23.851472
175	Vercelli	VC	103	2023-09-22 18:09:23.851472	2023-09-22 18:09:23.851472
176	Aosta	AO	103	2023-09-22 18:09:23.853711	2023-09-22 18:09:23.853711
177	Bergamo	BG	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
178	Brescia	BS	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
179	Como	CO	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
180	Cremona	CR	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
181	Lecco	LC	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
182	Lodi	LO	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
183	Monza e Brianza	MB	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
184	Milano	MI	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
185	Mantova	MN	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
186	Pavia	PV	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
187	Sondrio	SO	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
188	Varese	VA	103	2023-09-22 18:09:23.855701	2023-09-22 18:09:23.855701
189	Bolzano	BZ	103	2023-09-22 18:09:23.857305	2023-09-22 18:09:23.857305
190	Trento	TN	103	2023-09-22 18:09:23.857305	2023-09-22 18:09:23.857305
191	Belluno	BL	103	2023-09-22 18:09:23.859232	2023-09-22 18:09:23.859232
192	Padova	PD	103	2023-09-22 18:09:23.859232	2023-09-22 18:09:23.859232
193	Rovigo	RO	103	2023-09-22 18:09:23.859232	2023-09-22 18:09:23.859232
194	Treviso	TV	103	2023-09-22 18:09:23.859232	2023-09-22 18:09:23.859232
195	Venezia	VE	103	2023-09-22 18:09:23.859232	2023-09-22 18:09:23.859232
196	Vicenza	VI	103	2023-09-22 18:09:23.859232	2023-09-22 18:09:23.859232
197	Verona	VR	103	2023-09-22 18:09:23.859232	2023-09-22 18:09:23.859232
198	Gorizia	GO	103	2023-09-22 18:09:23.860786	2023-09-22 18:09:23.860786
199	Pordenone	PN	103	2023-09-22 18:09:23.860786	2023-09-22 18:09:23.860786
200	Trieste	TS	103	2023-09-22 18:09:23.860786	2023-09-22 18:09:23.860786
201	Udine	UD	103	2023-09-22 18:09:23.860786	2023-09-22 18:09:23.860786
202	Genova	GE	103	2023-09-22 18:09:23.862579	2023-09-22 18:09:23.862579
203	Imperia	IM	103	2023-09-22 18:09:23.862579	2023-09-22 18:09:23.862579
204	La Spezia	SP	103	2023-09-22 18:09:23.862579	2023-09-22 18:09:23.862579
205	Savona	SV	103	2023-09-22 18:09:23.862579	2023-09-22 18:09:23.862579
206	Bologna	BO	103	2023-09-22 18:09:23.864209	2023-09-22 18:09:23.864209
207	Forlì-Cesena	FC	103	2023-09-22 18:09:23.864209	2023-09-22 18:09:23.864209
208	Ferrara	FE	103	2023-09-22 18:09:23.864209	2023-09-22 18:09:23.864209
209	Modena	MO	103	2023-09-22 18:09:23.864209	2023-09-22 18:09:23.864209
210	Piacenza	PC	103	2023-09-22 18:09:23.864209	2023-09-22 18:09:23.864209
211	Parma	PR	103	2023-09-22 18:09:23.864209	2023-09-22 18:09:23.864209
212	Ravenna	RA	103	2023-09-22 18:09:23.864209	2023-09-22 18:09:23.864209
213	Reggio Emilia	RE	103	2023-09-22 18:09:23.864209	2023-09-22 18:09:23.864209
214	Rimini	RN	103	2023-09-22 18:09:23.864209	2023-09-22 18:09:23.864209
215	Arezzo	AR	103	2023-09-22 18:09:23.866049	2023-09-22 18:09:23.866049
216	Firenze	FI	103	2023-09-22 18:09:23.866049	2023-09-22 18:09:23.866049
217	Grosseto	GR	103	2023-09-22 18:09:23.866049	2023-09-22 18:09:23.866049
218	Livorno	LI	103	2023-09-22 18:09:23.866049	2023-09-22 18:09:23.866049
219	Lucca	LU	103	2023-09-22 18:09:23.866049	2023-09-22 18:09:23.866049
220	Massa-Carrara	MS	103	2023-09-22 18:09:23.866049	2023-09-22 18:09:23.866049
221	Pisa	PI	103	2023-09-22 18:09:23.866049	2023-09-22 18:09:23.866049
222	Prato	PO	103	2023-09-22 18:09:23.866049	2023-09-22 18:09:23.866049
223	Pistoia	PT	103	2023-09-22 18:09:23.866049	2023-09-22 18:09:23.866049
224	Siena	SI	103	2023-09-22 18:09:23.866049	2023-09-22 18:09:23.866049
225	Perugia	PG	103	2023-09-22 18:09:23.867979	2023-09-22 18:09:23.867979
226	Terni	TR	103	2023-09-22 18:09:23.867979	2023-09-22 18:09:23.867979
227	Ancona	AN	103	2023-09-22 18:09:23.869741	2023-09-22 18:09:23.869741
228	Ascoli Piceno	AP	103	2023-09-22 18:09:23.869741	2023-09-22 18:09:23.869741
229	Fermo	FM	103	2023-09-22 18:09:23.869741	2023-09-22 18:09:23.869741
230	Macerata	MC	103	2023-09-22 18:09:23.869741	2023-09-22 18:09:23.869741
231	Pesaro e Urbino	PU	103	2023-09-22 18:09:23.869741	2023-09-22 18:09:23.869741
232	Frosinone	FR	103	2023-09-22 18:09:23.871631	2023-09-22 18:09:23.871631
233	Latina	LT	103	2023-09-22 18:09:23.871631	2023-09-22 18:09:23.871631
234	Rieti	RI	103	2023-09-22 18:09:23.871631	2023-09-22 18:09:23.871631
235	Roma	RM	103	2023-09-22 18:09:23.871631	2023-09-22 18:09:23.871631
236	Viterbo	VT	103	2023-09-22 18:09:23.871631	2023-09-22 18:09:23.871631
237	L'Aquila	AQ	103	2023-09-22 18:09:23.873736	2023-09-22 18:09:23.873736
238	Chieti	CH	103	2023-09-22 18:09:23.873736	2023-09-22 18:09:23.873736
239	Pescara	PE	103	2023-09-22 18:09:23.873736	2023-09-22 18:09:23.873736
240	Teramo	TE	103	2023-09-22 18:09:23.873736	2023-09-22 18:09:23.873736
241	Campobasso	CB	103	2023-09-22 18:09:23.875472	2023-09-22 18:09:23.875472
242	Isernia	IS	103	2023-09-22 18:09:23.875472	2023-09-22 18:09:23.875472
243	Avellino	AV	103	2023-09-22 18:09:23.877364	2023-09-22 18:09:23.877364
244	Benevento	BN	103	2023-09-22 18:09:23.877364	2023-09-22 18:09:23.877364
245	Caserta	CE	103	2023-09-22 18:09:23.877364	2023-09-22 18:09:23.877364
246	Napoli	NA	103	2023-09-22 18:09:23.877364	2023-09-22 18:09:23.877364
247	Salerno	SA	103	2023-09-22 18:09:23.877364	2023-09-22 18:09:23.877364
248	Bari	BA	103	2023-09-22 18:09:23.879379	2023-09-22 18:09:23.879379
249	Brindisi	BR	103	2023-09-22 18:09:23.879379	2023-09-22 18:09:23.879379
250	Barletta-Andria-Trani	BT	103	2023-09-22 18:09:23.879379	2023-09-22 18:09:23.879379
251	Foggia	FG	103	2023-09-22 18:09:23.879379	2023-09-22 18:09:23.879379
252	Lecce	LE	103	2023-09-22 18:09:23.879379	2023-09-22 18:09:23.879379
253	Taranto	TA	103	2023-09-22 18:09:23.879379	2023-09-22 18:09:23.879379
254	Matera	MT	103	2023-09-22 18:09:23.881109	2023-09-22 18:09:23.881109
255	Potenza	PZ	103	2023-09-22 18:09:23.881109	2023-09-22 18:09:23.881109
256	Cosenza	CS	103	2023-09-22 18:09:23.882953	2023-09-22 18:09:23.882953
257	Catanzaro	CZ	103	2023-09-22 18:09:23.882953	2023-09-22 18:09:23.882953
258	Crotone	KR	103	2023-09-22 18:09:23.882953	2023-09-22 18:09:23.882953
259	Reggio Calabria	RC	103	2023-09-22 18:09:23.882953	2023-09-22 18:09:23.882953
260	Vibo Valentia	VV	103	2023-09-22 18:09:23.882953	2023-09-22 18:09:23.882953
261	Agrigento	AG	103	2023-09-22 18:09:23.884787	2023-09-22 18:09:23.884787
262	Caltanissetta	CL	103	2023-09-22 18:09:23.884787	2023-09-22 18:09:23.884787
263	Catania	CT	103	2023-09-22 18:09:23.884787	2023-09-22 18:09:23.884787
264	Enna	EN	103	2023-09-22 18:09:23.884787	2023-09-22 18:09:23.884787
265	Messina	ME	103	2023-09-22 18:09:23.884787	2023-09-22 18:09:23.884787
266	Palermo	PA	103	2023-09-22 18:09:23.884787	2023-09-22 18:09:23.884787
267	Ragusa	RG	103	2023-09-22 18:09:23.884787	2023-09-22 18:09:23.884787
268	Siracusa	SR	103	2023-09-22 18:09:23.884787	2023-09-22 18:09:23.884787
269	Trapani	TP	103	2023-09-22 18:09:23.884787	2023-09-22 18:09:23.884787
270	Cagliari	CA	103	2023-09-22 18:09:23.886904	2023-09-22 18:09:23.886904
271	Carbonia-Iglesias	CI	103	2023-09-22 18:09:23.886904	2023-09-22 18:09:23.886904
272	Nuoro	NU	103	2023-09-22 18:09:23.886904	2023-09-22 18:09:23.886904
273	Ogliastra	OG	103	2023-09-22 18:09:23.886904	2023-09-22 18:09:23.886904
274	Oristano	OR	103	2023-09-22 18:09:23.886904	2023-09-22 18:09:23.886904
275	Olbia-Tempio	OT	103	2023-09-22 18:09:23.886904	2023-09-22 18:09:23.886904
276	Sassari	SS	103	2023-09-22 18:09:23.886904	2023-09-22 18:09:23.886904
277	Medio Campidano	VS	103	2023-09-22 18:09:23.886904	2023-09-22 18:09:23.886904
278	Aguascalientes	AGU	150	2023-09-22 18:09:23.895879	2023-09-22 18:09:23.895879
279	Baja California	BCN	150	2023-09-22 18:09:23.901701	2023-09-22 18:09:23.901701
280	Baja California Sur	BCS	150	2023-09-22 18:09:23.907256	2023-09-22 18:09:23.907256
281	Campeche	CAM	150	2023-09-22 18:09:23.91378	2023-09-22 18:09:23.91378
282	Chihuahua	CHH	150	2023-09-22 18:09:23.919458	2023-09-22 18:09:23.919458
283	Chiapas	CHP	150	2023-09-22 18:09:23.927636	2023-09-22 18:09:23.927636
284	Ciudad de México	CMX	150	2023-09-22 18:09:23.936244	2023-09-22 18:09:23.936244
285	Coahuila de Zaragoza	COA	150	2023-09-22 18:09:23.943103	2023-09-22 18:09:23.943103
286	Colima	COL	150	2023-09-22 18:09:23.950229	2023-09-22 18:09:23.950229
287	Durango	DUR	150	2023-09-22 18:09:23.957317	2023-09-22 18:09:23.957317
288	Guerrero	GRO	150	2023-09-22 18:09:23.963166	2023-09-22 18:09:23.963166
289	Guanajuato	GUA	150	2023-09-22 18:09:23.968546	2023-09-22 18:09:23.968546
290	Hidalgo	HID	150	2023-09-22 18:09:23.974427	2023-09-22 18:09:23.974427
291	Jalisco	JAL	150	2023-09-22 18:09:23.980516	2023-09-22 18:09:23.980516
292	México	MEX	150	2023-09-22 18:09:23.987508	2023-09-22 18:09:23.987508
293	Michoacán de Ocampo	MIC	150	2023-09-22 18:09:23.993496	2023-09-22 18:09:23.993496
294	Morelos	MOR	150	2023-09-22 18:09:24.001337	2023-09-22 18:09:24.001337
295	Nayarit	NAY	150	2023-09-22 18:09:24.007096	2023-09-22 18:09:24.007096
296	Nuevo León	NLE	150	2023-09-22 18:09:24.015489	2023-09-22 18:09:24.015489
297	Oaxaca	OAX	150	2023-09-22 18:09:24.022938	2023-09-22 18:09:24.022938
298	Puebla	PUE	150	2023-09-22 18:09:24.029313	2023-09-22 18:09:24.029313
299	Querétaro	QUE	150	2023-09-22 18:09:24.036564	2023-09-22 18:09:24.036564
300	Quintana Roo	ROO	150	2023-09-22 18:09:24.043576	2023-09-22 18:09:24.043576
301	Sinaloa	SIN	150	2023-09-22 18:09:24.049611	2023-09-22 18:09:24.049611
302	San Luis Potosí	SLP	150	2023-09-22 18:09:24.055777	2023-09-22 18:09:24.055777
303	Sonora	SON	150	2023-09-22 18:09:24.062905	2023-09-22 18:09:24.062905
304	Tabasco	TAB	150	2023-09-22 18:09:24.069417	2023-09-22 18:09:24.069417
305	Tamaulipas	TAM	150	2023-09-22 18:09:24.075834	2023-09-22 18:09:24.075834
306	Tlaxcala	TLA	150	2023-09-22 18:09:24.08188	2023-09-22 18:09:24.08188
307	Veracruz de Ignacio de la Llave	VER	150	2023-09-22 18:09:24.088993	2023-09-22 18:09:24.088993
308	Yucatán	YUC	150	2023-09-22 18:09:24.094538	2023-09-22 18:09:24.094538
309	Zacatecas	ZAC	150	2023-09-22 18:09:24.103053	2023-09-22 18:09:24.103053
310	Johor	01	151	2023-09-22 18:09:24.113796	2023-09-22 18:09:24.113796
311	Kedah	02	151	2023-09-22 18:09:24.120084	2023-09-22 18:09:24.120084
312	Kelantan	03	151	2023-09-22 18:09:24.127111	2023-09-22 18:09:24.127111
313	Melaka	04	151	2023-09-22 18:09:24.13399	2023-09-22 18:09:24.13399
314	Negeri Sembilan	05	151	2023-09-22 18:09:24.140389	2023-09-22 18:09:24.140389
315	Pahang	06	151	2023-09-22 18:09:24.14693	2023-09-22 18:09:24.14693
316	Pulau Pinang	07	151	2023-09-22 18:09:24.153793	2023-09-22 18:09:24.153793
317	Perak	08	151	2023-09-22 18:09:24.16059	2023-09-22 18:09:24.16059
318	Perlis	09	151	2023-09-22 18:09:24.167223	2023-09-22 18:09:24.167223
319	Selangor	10	151	2023-09-22 18:09:24.173276	2023-09-22 18:09:24.173276
320	Terengganu	11	151	2023-09-22 18:09:24.180688	2023-09-22 18:09:24.180688
321	Sabah	12	151	2023-09-22 18:09:24.190012	2023-09-22 18:09:24.190012
322	Sarawak	13	151	2023-09-22 18:09:24.197066	2023-09-22 18:09:24.197066
323	Wilayah Persekutuan Kuala Lumpur	14	151	2023-09-22 18:09:24.203364	2023-09-22 18:09:24.203364
324	Wilayah Persekutuan Labuan	15	151	2023-09-22 18:09:24.209703	2023-09-22 18:09:24.209703
325	Wilayah Persekutuan Putrajaya	16	151	2023-09-22 18:09:24.216064	2023-09-22 18:09:24.216064
326	Chatham Islands Territory	CIT	164	2023-09-22 18:09:24.226366	2023-09-22 18:09:24.226366
327	Auckland	AUK	164	2023-09-22 18:09:24.232681	2023-09-22 18:09:24.232681
328	Bay of Plenty	BOP	164	2023-09-22 18:09:24.238651	2023-09-22 18:09:24.238651
329	Canterbury	CAN	164	2023-09-22 18:09:24.244932	2023-09-22 18:09:24.244932
330	Gisborne	GIS	164	2023-09-22 18:09:24.251765	2023-09-22 18:09:24.251765
331	Hawke's Bay	HKB	164	2023-09-22 18:09:24.258785	2023-09-22 18:09:24.258785
332	Manawatu-Wanganui	MWT	164	2023-09-22 18:09:24.264687	2023-09-22 18:09:24.264687
333	Marlborough	MBH	164	2023-09-22 18:09:24.271382	2023-09-22 18:09:24.271382
334	Nelson	NSN	164	2023-09-22 18:09:24.279308	2023-09-22 18:09:24.279308
335	Northland	NTL	164	2023-09-22 18:09:24.286554	2023-09-22 18:09:24.286554
336	Otago	OTA	164	2023-09-22 18:09:24.292876	2023-09-22 18:09:24.292876
337	Southland	STL	164	2023-09-22 18:09:24.299692	2023-09-22 18:09:24.299692
338	Taranaki	TKI	164	2023-09-22 18:09:24.305986	2023-09-22 18:09:24.305986
339	Tasman	TAS	164	2023-09-22 18:09:24.31182	2023-09-22 18:09:24.31182
340	Wellington	WGN	164	2023-09-22 18:09:24.317883	2023-09-22 18:09:24.317883
341	Waikato	WKO	164	2023-09-22 18:09:24.324575	2023-09-22 18:09:24.324575
342	West Coast	WTC	164	2023-09-22 18:09:24.330101	2023-09-22 18:09:24.330101
343	Aveiro	01	177	2023-09-22 18:09:24.345328	2023-09-22 18:09:24.345328
344	Beja	02	177	2023-09-22 18:09:24.352016	2023-09-22 18:09:24.352016
345	Braga	03	177	2023-09-22 18:09:24.360117	2023-09-22 18:09:24.360117
346	Bragança	04	177	2023-09-22 18:09:24.367323	2023-09-22 18:09:24.367323
347	Castelo Branco	05	177	2023-09-22 18:09:24.375763	2023-09-22 18:09:24.375763
348	Coimbra	06	177	2023-09-22 18:09:24.38246	2023-09-22 18:09:24.38246
349	Évora	07	177	2023-09-22 18:09:24.389585	2023-09-22 18:09:24.389585
350	Faro	08	177	2023-09-22 18:09:24.397625	2023-09-22 18:09:24.397625
351	Guarda	09	177	2023-09-22 18:09:24.405089	2023-09-22 18:09:24.405089
352	Leiria	10	177	2023-09-22 18:09:24.41087	2023-09-22 18:09:24.41087
353	Lisboa	11	177	2023-09-22 18:09:24.41677	2023-09-22 18:09:24.41677
354	Portalegre	12	177	2023-09-22 18:09:24.422555	2023-09-22 18:09:24.422555
355	Porto	13	177	2023-09-22 18:09:24.428138	2023-09-22 18:09:24.428138
356	Santarém	14	177	2023-09-22 18:09:24.433662	2023-09-22 18:09:24.433662
357	Setúbal	15	177	2023-09-22 18:09:24.43912	2023-09-22 18:09:24.43912
358	Viana do Castelo	16	177	2023-09-22 18:09:24.446635	2023-09-22 18:09:24.446635
359	Vila Real	17	177	2023-09-22 18:09:24.452458	2023-09-22 18:09:24.452458
360	Viseu	18	177	2023-09-22 18:09:24.460567	2023-09-22 18:09:24.460567
361	Região Autónoma dos Açores	20	177	2023-09-22 18:09:24.468863	2023-09-22 18:09:24.468863
362	Região Autónoma da Madeira	30	177	2023-09-22 18:09:24.476232	2023-09-22 18:09:24.476232
363	Alba	AB	182	2023-09-22 18:09:24.486292	2023-09-22 18:09:24.486292
364	Argeș	AG	182	2023-09-22 18:09:24.492273	2023-09-22 18:09:24.492273
365	Arad	AR	182	2023-09-22 18:09:24.498156	2023-09-22 18:09:24.498156
366	București	B	182	2023-09-22 18:09:24.504674	2023-09-22 18:09:24.504674
367	Bacău	BC	182	2023-09-22 18:09:24.510405	2023-09-22 18:09:24.510405
368	Bihor	BH	182	2023-09-22 18:09:24.516439	2023-09-22 18:09:24.516439
369	Bistrița-Năsăud	BN	182	2023-09-22 18:09:24.522474	2023-09-22 18:09:24.522474
370	Brăila	BR	182	2023-09-22 18:09:24.529692	2023-09-22 18:09:24.529692
371	Botoșani	BT	182	2023-09-22 18:09:24.537091	2023-09-22 18:09:24.537091
372	Brașov	BV	182	2023-09-22 18:09:24.544977	2023-09-22 18:09:24.544977
373	Buzău	BZ	182	2023-09-22 18:09:24.551819	2023-09-22 18:09:24.551819
374	Cluj	CJ	182	2023-09-22 18:09:24.55757	2023-09-22 18:09:24.55757
375	Călărași	CL	182	2023-09-22 18:09:24.565342	2023-09-22 18:09:24.565342
376	Caraș-Severin	CS	182	2023-09-22 18:09:24.571785	2023-09-22 18:09:24.571785
377	Constanța	CT	182	2023-09-22 18:09:24.578941	2023-09-22 18:09:24.578941
378	Covasna	CV	182	2023-09-22 18:09:24.585716	2023-09-22 18:09:24.585716
379	Dâmbovița	DB	182	2023-09-22 18:09:24.592681	2023-09-22 18:09:24.592681
380	Dolj	DJ	182	2023-09-22 18:09:24.598492	2023-09-22 18:09:24.598492
381	Gorj	GJ	182	2023-09-22 18:09:24.60664	2023-09-22 18:09:24.60664
382	Galați	GL	182	2023-09-22 18:09:24.613091	2023-09-22 18:09:24.613091
383	Giurgiu	GR	182	2023-09-22 18:09:24.619884	2023-09-22 18:09:24.619884
384	Hunedoara	HD	182	2023-09-22 18:09:24.627604	2023-09-22 18:09:24.627604
385	Harghita	HR	182	2023-09-22 18:09:24.635853	2023-09-22 18:09:24.635853
386	Ilfov	IF	182	2023-09-22 18:09:24.64267	2023-09-22 18:09:24.64267
387	Ialomița	IL	182	2023-09-22 18:09:24.648946	2023-09-22 18:09:24.648946
388	Iași	IS	182	2023-09-22 18:09:24.655505	2023-09-22 18:09:24.655505
389	Mehedinți	MH	182	2023-09-22 18:09:24.661451	2023-09-22 18:09:24.661451
390	Maramureș	MM	182	2023-09-22 18:09:24.667582	2023-09-22 18:09:24.667582
391	Mureș	MS	182	2023-09-22 18:09:24.67346	2023-09-22 18:09:24.67346
392	Neamț	NT	182	2023-09-22 18:09:24.67981	2023-09-22 18:09:24.67981
393	Olt	OT	182	2023-09-22 18:09:24.685874	2023-09-22 18:09:24.685874
394	Prahova	PH	182	2023-09-22 18:09:24.692608	2023-09-22 18:09:24.692608
395	Sibiu	SB	182	2023-09-22 18:09:24.699312	2023-09-22 18:09:24.699312
396	Sălaj	SJ	182	2023-09-22 18:09:24.706659	2023-09-22 18:09:24.706659
397	Satu Mare	SM	182	2023-09-22 18:09:24.714109	2023-09-22 18:09:24.714109
398	Suceava	SV	182	2023-09-22 18:09:24.722173	2023-09-22 18:09:24.722173
399	Tulcea	TL	182	2023-09-22 18:09:24.729615	2023-09-22 18:09:24.729615
400	Timiș	TM	182	2023-09-22 18:09:24.735974	2023-09-22 18:09:24.735974
401	Teleorman	TR	182	2023-09-22 18:09:24.742523	2023-09-22 18:09:24.742523
402	Vâlcea	VL	182	2023-09-22 18:09:24.748112	2023-09-22 18:09:24.748112
403	Vrancea	VN	182	2023-09-22 18:09:24.75425	2023-09-22 18:09:24.75425
404	Vaslui	VS	182	2023-09-22 18:09:24.760599	2023-09-22 18:09:24.760599
405	Krung Thep Maha Nakhon Bangkok	10	210	2023-09-22 18:09:24.770911	2023-09-22 18:09:24.770911
406	Samut Prakan	11	210	2023-09-22 18:09:24.777175	2023-09-22 18:09:24.777175
407	Nonthaburi	12	210	2023-09-22 18:09:24.782634	2023-09-22 18:09:24.782634
408	Pathum Thani	13	210	2023-09-22 18:09:24.787922	2023-09-22 18:09:24.787922
409	Phra Nakhon Si Ayutthaya	14	210	2023-09-22 18:09:24.794709	2023-09-22 18:09:24.794709
410	Ang Thong	15	210	2023-09-22 18:09:24.80069	2023-09-22 18:09:24.80069
411	Lop Buri	16	210	2023-09-22 18:09:24.809316	2023-09-22 18:09:24.809316
412	Sing Buri	17	210	2023-09-22 18:09:24.815949	2023-09-22 18:09:24.815949
413	Chai Nat	18	210	2023-09-22 18:09:24.822882	2023-09-22 18:09:24.822882
414	Saraburi	19	210	2023-09-22 18:09:24.829162	2023-09-22 18:09:24.829162
415	Chon Buri	20	210	2023-09-22 18:09:24.835083	2023-09-22 18:09:24.835083
416	Rayong	21	210	2023-09-22 18:09:24.841464	2023-09-22 18:09:24.841464
417	Chanthaburi	22	210	2023-09-22 18:09:24.8474	2023-09-22 18:09:24.8474
418	Trat	23	210	2023-09-22 18:09:24.852919	2023-09-22 18:09:24.852919
419	Chachoengsao	24	210	2023-09-22 18:09:24.858777	2023-09-22 18:09:24.858777
420	Prachin Buri	25	210	2023-09-22 18:09:24.864757	2023-09-22 18:09:24.864757
421	Nakhon Nayok	26	210	2023-09-22 18:09:24.871402	2023-09-22 18:09:24.871402
422	Sa Kaeo	27	210	2023-09-22 18:09:24.879145	2023-09-22 18:09:24.879145
423	Nakhon Ratchasima	30	210	2023-09-22 18:09:24.886718	2023-09-22 18:09:24.886718
424	Buri Ram	31	210	2023-09-22 18:09:24.894333	2023-09-22 18:09:24.894333
425	Surin	32	210	2023-09-22 18:09:24.901686	2023-09-22 18:09:24.901686
426	Si Sa Ket	33	210	2023-09-22 18:09:24.909316	2023-09-22 18:09:24.909316
427	Ubon Ratchathani	34	210	2023-09-22 18:09:24.918758	2023-09-22 18:09:24.918758
428	Yasothon	35	210	2023-09-22 18:09:24.929663	2023-09-22 18:09:24.929663
429	Chaiyaphum	36	210	2023-09-22 18:09:24.938729	2023-09-22 18:09:24.938729
430	Amnat Charoen	37	210	2023-09-22 18:09:24.948323	2023-09-22 18:09:24.948323
431	Nong Bua Lam Phu	39	210	2023-09-22 18:09:24.957068	2023-09-22 18:09:24.957068
432	Khon Kaen	40	210	2023-09-22 18:09:24.96488	2023-09-22 18:09:24.96488
433	Udon Thani	41	210	2023-09-22 18:09:24.97544	2023-09-22 18:09:24.97544
434	Loei	42	210	2023-09-22 18:09:24.985761	2023-09-22 18:09:24.985761
435	Nong Khai	43	210	2023-09-22 18:09:24.995989	2023-09-22 18:09:24.995989
436	Maha Sarakham	44	210	2023-09-22 18:09:25.006251	2023-09-22 18:09:25.006251
437	Roi Et	45	210	2023-09-22 18:09:25.016912	2023-09-22 18:09:25.016912
438	Kalasin	46	210	2023-09-22 18:09:25.027077	2023-09-22 18:09:25.027077
439	Sakon Nakhon	47	210	2023-09-22 18:09:25.036403	2023-09-22 18:09:25.036403
440	Nakhon Phanom	48	210	2023-09-22 18:09:25.044778	2023-09-22 18:09:25.044778
441	Mukdahan	49	210	2023-09-22 18:09:25.054916	2023-09-22 18:09:25.054916
442	Chiang Mai	50	210	2023-09-22 18:09:25.064875	2023-09-22 18:09:25.064875
443	Lamphun	51	210	2023-09-22 18:09:25.074693	2023-09-22 18:09:25.074693
444	Lampang	52	210	2023-09-22 18:09:25.082486	2023-09-22 18:09:25.082486
445	Uttaradit	53	210	2023-09-22 18:09:25.09132	2023-09-22 18:09:25.09132
446	Phrae	54	210	2023-09-22 18:09:25.097847	2023-09-22 18:09:25.097847
447	Nan	55	210	2023-09-22 18:09:25.104958	2023-09-22 18:09:25.104958
448	Phayao	56	210	2023-09-22 18:09:25.110873	2023-09-22 18:09:25.110873
449	Chiang Rai	57	210	2023-09-22 18:09:25.120244	2023-09-22 18:09:25.120244
450	Mae Hong Son	58	210	2023-09-22 18:09:25.130341	2023-09-22 18:09:25.130341
451	Nakhon Sawan	60	210	2023-09-22 18:09:25.138128	2023-09-22 18:09:25.138128
452	Uthai Thani	61	210	2023-09-22 18:09:25.14859	2023-09-22 18:09:25.14859
453	Kamphaeng Phet	62	210	2023-09-22 18:09:25.157079	2023-09-22 18:09:25.157079
454	Tak	63	210	2023-09-22 18:09:25.163771	2023-09-22 18:09:25.163771
455	Sukhothai	64	210	2023-09-22 18:09:25.170076	2023-09-22 18:09:25.170076
456	Phitsanulok	65	210	2023-09-22 18:09:25.175859	2023-09-22 18:09:25.175859
457	Phichit	66	210	2023-09-22 18:09:25.181662	2023-09-22 18:09:25.181662
458	Phetchabun	67	210	2023-09-22 18:09:25.18758	2023-09-22 18:09:25.18758
459	Ratchaburi	70	210	2023-09-22 18:09:25.193802	2023-09-22 18:09:25.193802
460	Kanchanaburi	71	210	2023-09-22 18:09:25.201459	2023-09-22 18:09:25.201459
461	Suphan Buri	72	210	2023-09-22 18:09:25.20725	2023-09-22 18:09:25.20725
462	Nakhon Pathom	73	210	2023-09-22 18:09:25.216313	2023-09-22 18:09:25.216313
463	Samut Sakhon	74	210	2023-09-22 18:09:25.224537	2023-09-22 18:09:25.224537
464	Samut Songkhram	75	210	2023-09-22 18:09:25.23103	2023-09-22 18:09:25.23103
465	Phetchaburi	76	210	2023-09-22 18:09:25.237391	2023-09-22 18:09:25.237391
466	Prachuap Khiri Khan	77	210	2023-09-22 18:09:25.243675	2023-09-22 18:09:25.243675
467	Nakhon Si Thammarat	80	210	2023-09-22 18:09:25.249376	2023-09-22 18:09:25.249376
468	Krabi	81	210	2023-09-22 18:09:25.254969	2023-09-22 18:09:25.254969
469	Phangnga	82	210	2023-09-22 18:09:25.261064	2023-09-22 18:09:25.261064
470	Phuket	83	210	2023-09-22 18:09:25.267054	2023-09-22 18:09:25.267054
471	Surat Thani	84	210	2023-09-22 18:09:25.2734	2023-09-22 18:09:25.2734
472	Ranong	85	210	2023-09-22 18:09:25.28031	2023-09-22 18:09:25.28031
473	Chumphon	86	210	2023-09-22 18:09:25.287882	2023-09-22 18:09:25.287882
474	Songkhla	90	210	2023-09-22 18:09:25.293554	2023-09-22 18:09:25.293554
475	Satun	91	210	2023-09-22 18:09:25.302653	2023-09-22 18:09:25.302653
476	Trang	92	210	2023-09-22 18:09:25.309962	2023-09-22 18:09:25.309962
477	Phatthalung	93	210	2023-09-22 18:09:25.317109	2023-09-22 18:09:25.317109
478	Pattani	94	210	2023-09-22 18:09:25.324115	2023-09-22 18:09:25.324115
479	Yala	95	210	2023-09-22 18:09:25.331051	2023-09-22 18:09:25.331051
480	Narathiwat	96	210	2023-09-22 18:09:25.337512	2023-09-22 18:09:25.337512
481	Phatthaya	S	210	2023-09-22 18:09:25.343928	2023-09-22 18:09:25.343928
482	Alaska	AK	224	2023-09-22 18:09:25.354474	2023-09-22 18:09:25.354474
483	Alabama	AL	224	2023-09-22 18:09:25.360917	2023-09-22 18:09:25.360917
484	Arkansas	AR	224	2023-09-22 18:09:25.366408	2023-09-22 18:09:25.366408
485	Arizona	AZ	224	2023-09-22 18:09:25.372046	2023-09-22 18:09:25.372046
486	California	CA	224	2023-09-22 18:09:25.378783	2023-09-22 18:09:25.378783
487	Colorado	CO	224	2023-09-22 18:09:25.386715	2023-09-22 18:09:25.386715
488	Connecticut	CT	224	2023-09-22 18:09:25.39381	2023-09-22 18:09:25.39381
489	District of Columbia	DC	224	2023-09-22 18:09:25.400387	2023-09-22 18:09:25.400387
490	Delaware	DE	224	2023-09-22 18:09:25.40718	2023-09-22 18:09:25.40718
491	Florida	FL	224	2023-09-22 18:09:25.41376	2023-09-22 18:09:25.41376
492	Georgia	GA	224	2023-09-22 18:09:25.420484	2023-09-22 18:09:25.420484
493	Hawaii	HI	224	2023-09-22 18:09:25.426821	2023-09-22 18:09:25.426821
494	Iowa	IA	224	2023-09-22 18:09:25.432634	2023-09-22 18:09:25.432634
495	Idaho	ID	224	2023-09-22 18:09:25.438434	2023-09-22 18:09:25.438434
496	Illinois	IL	224	2023-09-22 18:09:25.44444	2023-09-22 18:09:25.44444
497	Indiana	IN	224	2023-09-22 18:09:25.451174	2023-09-22 18:09:25.451174
498	Kansas	KS	224	2023-09-22 18:09:25.457946	2023-09-22 18:09:25.457946
499	Kentucky	KY	224	2023-09-22 18:09:25.467824	2023-09-22 18:09:25.467824
500	Louisiana	LA	224	2023-09-22 18:09:25.476819	2023-09-22 18:09:25.476819
501	Massachusetts	MA	224	2023-09-22 18:09:25.484013	2023-09-22 18:09:25.484013
502	Maryland	MD	224	2023-09-22 18:09:25.490314	2023-09-22 18:09:25.490314
503	Maine	ME	224	2023-09-22 18:09:25.496859	2023-09-22 18:09:25.496859
504	Michigan	MI	224	2023-09-22 18:09:25.503027	2023-09-22 18:09:25.503027
505	Minnesota	MN	224	2023-09-22 18:09:25.510137	2023-09-22 18:09:25.510137
506	Missouri	MO	224	2023-09-22 18:09:25.516165	2023-09-22 18:09:25.516165
507	Mississippi	MS	224	2023-09-22 18:09:25.522455	2023-09-22 18:09:25.522455
508	Montana	MT	224	2023-09-22 18:09:25.528691	2023-09-22 18:09:25.528691
509	North Carolina	NC	224	2023-09-22 18:09:25.534547	2023-09-22 18:09:25.534547
510	North Dakota	ND	224	2023-09-22 18:09:25.541589	2023-09-22 18:09:25.541589
511	Nebraska	NE	224	2023-09-22 18:09:25.548419	2023-09-22 18:09:25.548419
512	New Hampshire	NH	224	2023-09-22 18:09:25.555246	2023-09-22 18:09:25.555246
513	New Jersey	NJ	224	2023-09-22 18:09:25.564073	2023-09-22 18:09:25.564073
514	New Mexico	NM	224	2023-09-22 18:09:25.571183	2023-09-22 18:09:25.571183
515	Nevada	NV	224	2023-09-22 18:09:25.57811	2023-09-22 18:09:25.57811
516	New York	NY	224	2023-09-22 18:09:25.584921	2023-09-22 18:09:25.584921
517	Ohio	OH	224	2023-09-22 18:09:25.591399	2023-09-22 18:09:25.591399
518	Oklahoma	OK	224	2023-09-22 18:09:25.597539	2023-09-22 18:09:25.597539
519	Oregon	OR	224	2023-09-22 18:09:25.603712	2023-09-22 18:09:25.603712
520	Pennsylvania	PA	224	2023-09-22 18:09:25.609704	2023-09-22 18:09:25.609704
521	Rhode Island	RI	224	2023-09-22 18:09:25.615122	2023-09-22 18:09:25.615122
522	South Carolina	SC	224	2023-09-22 18:09:25.620613	2023-09-22 18:09:25.620613
523	South Dakota	SD	224	2023-09-22 18:09:25.626297	2023-09-22 18:09:25.626297
524	Tennessee	TN	224	2023-09-22 18:09:25.636405	2023-09-22 18:09:25.636405
525	Texas	TX	224	2023-09-22 18:09:25.642404	2023-09-22 18:09:25.642404
526	Utah	UT	224	2023-09-22 18:09:25.651432	2023-09-22 18:09:25.651432
527	Virginia	VA	224	2023-09-22 18:09:25.659091	2023-09-22 18:09:25.659091
528	Vermont	VT	224	2023-09-22 18:09:25.665661	2023-09-22 18:09:25.665661
529	Washington	WA	224	2023-09-22 18:09:25.672803	2023-09-22 18:09:25.672803
530	Wisconsin	WI	224	2023-09-22 18:09:25.679391	2023-09-22 18:09:25.679391
531	West Virginia	WV	224	2023-09-22 18:09:25.685231	2023-09-22 18:09:25.685231
532	Wyoming	WY	224	2023-09-22 18:09:25.69157	2023-09-22 18:09:25.69157
533	Armed Forces Americas (except Canada)	AA	224	2023-09-22 18:09:25.697482	2023-09-22 18:09:25.697482
534	Armed Forces Africa, Canada, Europe, Middle East	AE	224	2023-09-22 18:09:25.703203	2023-09-22 18:09:25.703203
535	Armed Forces Pacific	AP	224	2023-09-22 18:09:25.709245	2023-09-22 18:09:25.709245
536	Eastern Cape	EC	238	2023-09-22 18:09:25.718888	2023-09-22 18:09:25.718888
537	Free State	FS	238	2023-09-22 18:09:25.725955	2023-09-22 18:09:25.725955
538	Gauteng	GT	238	2023-09-22 18:09:25.731652	2023-09-22 18:09:25.731652
539	Limpopo	LP	238	2023-09-22 18:09:25.739961	2023-09-22 18:09:25.739961
540	Mpumalanga	MP	238	2023-09-22 18:09:25.74636	2023-09-22 18:09:25.74636
541	Northern Cape	NC	238	2023-09-22 18:09:25.752761	2023-09-22 18:09:25.752761
542	Kwazulu-Natal	NL	238	2023-09-22 18:09:25.758933	2023-09-22 18:09:25.758933
543	North-West (South Africa)	NW	238	2023-09-22 18:09:25.764815	2023-09-22 18:09:25.764815
544	Western Cape	WC	238	2023-09-22 18:09:25.770843	2023-09-22 18:09:25.770843
545	'Ajmān	AJ	2	2023-09-22 18:09:25.777125	2023-09-22 18:09:25.777125
546	Abū Ȥaby [Abu Dhabi]	AZ	2	2023-09-22 18:09:25.782829	2023-09-22 18:09:25.782829
547	Dubayy	DU	2	2023-09-22 18:09:25.788111	2023-09-22 18:09:25.788111
548	Al Fujayrah	FU	2	2023-09-22 18:09:25.793735	2023-09-22 18:09:25.793735
549	Ra’s al Khaymah	RK	2	2023-09-22 18:09:25.799203	2023-09-22 18:09:25.799203
550	Ash Shāriqah	SH	2	2023-09-22 18:09:25.806781	2023-09-22 18:09:25.806781
551	Umm al Qaywayn	UQ	2	2023-09-22 18:09:25.815119	2023-09-22 18:09:25.815119
552	Galway	G	96	2023-09-22 18:09:25.821872	2023-09-22 18:09:25.821872
553	Leitrim	LM	96	2023-09-22 18:09:25.821872	2023-09-22 18:09:25.821872
554	Mayo	MO	96	2023-09-22 18:09:25.821872	2023-09-22 18:09:25.821872
555	Roscommon	RN	96	2023-09-22 18:09:25.821872	2023-09-22 18:09:25.821872
556	Sligo	SO	96	2023-09-22 18:09:25.821872	2023-09-22 18:09:25.821872
557	Carlow	CW	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
558	Dublin	D	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
559	Kildare	KE	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
560	Kilkenny	KK	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
561	Longford	LD	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
562	Louth	LH	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
563	Laois	LS	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
564	Meath	MH	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
565	Offaly	OY	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
566	Westmeath	WH	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
567	Wicklow	WW	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
568	Wexford	WX	96	2023-09-22 18:09:25.824099	2023-09-22 18:09:25.824099
569	Clare	CE	96	2023-09-22 18:09:25.825752	2023-09-22 18:09:25.825752
570	Cork	CO	96	2023-09-22 18:09:25.825752	2023-09-22 18:09:25.825752
571	Kerry	KY	96	2023-09-22 18:09:25.825752	2023-09-22 18:09:25.825752
572	Limerick	LK	96	2023-09-22 18:09:25.825752	2023-09-22 18:09:25.825752
573	Tipperary	TA	96	2023-09-22 18:09:25.825752	2023-09-22 18:09:25.825752
574	Waterford	WD	96	2023-09-22 18:09:25.825752	2023-09-22 18:09:25.825752
575	Cavan	CN	96	2023-09-22 18:09:25.827624	2023-09-22 18:09:25.827624
576	Donegal	DL	96	2023-09-22 18:09:25.827624	2023-09-22 18:09:25.827624
577	Monaghan	MN	96	2023-09-22 18:09:25.827624	2023-09-22 18:09:25.827624
578	Almería	AL	64	2023-09-22 18:16:33.647456	2023-09-22 18:16:33.647456
579	Cádiz	CA	64	2023-09-22 18:16:33.647456	2023-09-22 18:16:33.647456
580	Córdoba	CO	64	2023-09-22 18:16:33.647456	2023-09-22 18:16:33.647456
581	Granada	GR	64	2023-09-22 18:16:33.647456	2023-09-22 18:16:33.647456
582	Huelva	H	64	2023-09-22 18:16:33.647456	2023-09-22 18:16:33.647456
583	Jaén	J	64	2023-09-22 18:16:33.647456	2023-09-22 18:16:33.647456
584	Málaga	MA	64	2023-09-22 18:16:33.647456	2023-09-22 18:16:33.647456
585	Sevilla	SE	64	2023-09-22 18:16:33.647456	2023-09-22 18:16:33.647456
586	Huesca	HU	64	2023-09-22 18:16:33.649341	2023-09-22 18:16:33.649341
587	Teruel	TE	64	2023-09-22 18:16:33.649341	2023-09-22 18:16:33.649341
588	Zaragoza	Z	64	2023-09-22 18:16:33.649341	2023-09-22 18:16:33.649341
589	Asturias	O	64	2023-09-22 18:16:33.650645	2023-09-22 18:16:33.650645
590	Cantabria	S	64	2023-09-22 18:16:33.651727	2023-09-22 18:16:33.651727
591	Ávila	AV	64	2023-09-22 18:16:33.654346	2023-09-22 18:16:33.654346
592	Burgos	BU	64	2023-09-22 18:16:33.654346	2023-09-22 18:16:33.654346
593	León	LE	64	2023-09-22 18:16:33.654346	2023-09-22 18:16:33.654346
594	Palencia	P	64	2023-09-22 18:16:33.654346	2023-09-22 18:16:33.654346
595	Salamanca	SA	64	2023-09-22 18:16:33.654346	2023-09-22 18:16:33.654346
596	Segovia	SG	64	2023-09-22 18:16:33.654346	2023-09-22 18:16:33.654346
597	Soria	SO	64	2023-09-22 18:16:33.654346	2023-09-22 18:16:33.654346
598	Valladolid	VA	64	2023-09-22 18:16:33.654346	2023-09-22 18:16:33.654346
599	Zamora	ZA	64	2023-09-22 18:16:33.654346	2023-09-22 18:16:33.654346
600	Albacete	AB	64	2023-09-22 18:16:33.655753	2023-09-22 18:16:33.655753
601	Ciudad Real	CR	64	2023-09-22 18:16:33.655753	2023-09-22 18:16:33.655753
602	Cuenca	CU	64	2023-09-22 18:16:33.655753	2023-09-22 18:16:33.655753
603	Guadalajara	GU	64	2023-09-22 18:16:33.655753	2023-09-22 18:16:33.655753
604	Toledo	TO	64	2023-09-22 18:16:33.655753	2023-09-22 18:16:33.655753
605	Las Palmas	GC	64	2023-09-22 18:16:33.657081	2023-09-22 18:16:33.657081
606	Santa Cruz de Tenerife	TF	64	2023-09-22 18:16:33.657081	2023-09-22 18:16:33.657081
607	Barcelona	B	64	2023-09-22 18:16:33.658461	2023-09-22 18:16:33.658461
608	Girona	GI	64	2023-09-22 18:16:33.658461	2023-09-22 18:16:33.658461
609	Lleida	L	64	2023-09-22 18:16:33.658461	2023-09-22 18:16:33.658461
610	Tarragona	T	64	2023-09-22 18:16:33.658461	2023-09-22 18:16:33.658461
611	Badajoz	BA	64	2023-09-22 18:16:33.65972	2023-09-22 18:16:33.65972
612	Cáceres	CC	64	2023-09-22 18:16:33.65972	2023-09-22 18:16:33.65972
613	A Coruña	C	64	2023-09-22 18:16:33.661102	2023-09-22 18:16:33.661102
614	Lugo	LU	64	2023-09-22 18:16:33.661102	2023-09-22 18:16:33.661102
615	Ourense	OR	64	2023-09-22 18:16:33.661102	2023-09-22 18:16:33.661102
616	Pontevedra	PO	64	2023-09-22 18:16:33.661102	2023-09-22 18:16:33.661102
617	Balears	PM	64	2023-09-22 18:16:33.6625	2023-09-22 18:16:33.6625
618	Murcia	MU	64	2023-09-22 18:16:33.663652	2023-09-22 18:16:33.663652
619	Madrid	M	64	2023-09-22 18:16:33.664824	2023-09-22 18:16:33.664824
620	Navarra / Nafarroa	NA	64	2023-09-22 18:16:33.667229	2023-09-22 18:16:33.667229
621	Vizcaya / Bizkaia	BI	64	2023-09-22 18:16:33.668518	2023-09-22 18:16:33.668518
622	Gipuzkoa	SS	64	2023-09-22 18:16:33.668518	2023-09-22 18:16:33.668518
623	Álava	VI	64	2023-09-22 18:16:33.668518	2023-09-22 18:16:33.668518
624	La Rioja	LO	64	2023-09-22 18:16:33.669928	2023-09-22 18:16:33.669928
625	Alicante	A	64	2023-09-22 18:16:33.671338	2023-09-22 18:16:33.671338
626	Castellón	CS	64	2023-09-22 18:16:33.671338	2023-09-22 18:16:33.671338
627	Valencia / València	V	64	2023-09-22 18:16:33.671338	2023-09-22 18:16:33.671338
628	Alessandria	AL	103	2023-09-22 18:16:33.705331	2023-09-22 18:16:33.705331
629	Asti	AT	103	2023-09-22 18:16:33.705331	2023-09-22 18:16:33.705331
630	Biella	BI	103	2023-09-22 18:16:33.705331	2023-09-22 18:16:33.705331
631	Cuneo	CN	103	2023-09-22 18:16:33.705331	2023-09-22 18:16:33.705331
632	Novara	NO	103	2023-09-22 18:16:33.705331	2023-09-22 18:16:33.705331
633	Torino	TO	103	2023-09-22 18:16:33.705331	2023-09-22 18:16:33.705331
634	Verbano-Cusio-Ossola	VB	103	2023-09-22 18:16:33.705331	2023-09-22 18:16:33.705331
635	Vercelli	VC	103	2023-09-22 18:16:33.705331	2023-09-22 18:16:33.705331
636	Aosta	AO	103	2023-09-22 18:16:33.706751	2023-09-22 18:16:33.706751
637	Bergamo	BG	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
638	Brescia	BS	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
639	Como	CO	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
640	Cremona	CR	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
641	Lecco	LC	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
642	Lodi	LO	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
643	Monza e Brianza	MB	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
644	Milano	MI	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
645	Mantova	MN	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
646	Pavia	PV	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
647	Sondrio	SO	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
648	Varese	VA	103	2023-09-22 18:16:33.708086	2023-09-22 18:16:33.708086
649	Bolzano	BZ	103	2023-09-22 18:16:33.709385	2023-09-22 18:16:33.709385
650	Trento	TN	103	2023-09-22 18:16:33.709385	2023-09-22 18:16:33.709385
651	Belluno	BL	103	2023-09-22 18:16:33.710711	2023-09-22 18:16:33.710711
652	Padova	PD	103	2023-09-22 18:16:33.710711	2023-09-22 18:16:33.710711
653	Rovigo	RO	103	2023-09-22 18:16:33.710711	2023-09-22 18:16:33.710711
654	Treviso	TV	103	2023-09-22 18:16:33.710711	2023-09-22 18:16:33.710711
655	Venezia	VE	103	2023-09-22 18:16:33.710711	2023-09-22 18:16:33.710711
656	Vicenza	VI	103	2023-09-22 18:16:33.710711	2023-09-22 18:16:33.710711
657	Verona	VR	103	2023-09-22 18:16:33.710711	2023-09-22 18:16:33.710711
658	Gorizia	GO	103	2023-09-22 18:16:33.712123	2023-09-22 18:16:33.712123
659	Pordenone	PN	103	2023-09-22 18:16:33.712123	2023-09-22 18:16:33.712123
660	Trieste	TS	103	2023-09-22 18:16:33.712123	2023-09-22 18:16:33.712123
661	Udine	UD	103	2023-09-22 18:16:33.712123	2023-09-22 18:16:33.712123
662	Genova	GE	103	2023-09-22 18:16:33.713365	2023-09-22 18:16:33.713365
663	Imperia	IM	103	2023-09-22 18:16:33.713365	2023-09-22 18:16:33.713365
664	La Spezia	SP	103	2023-09-22 18:16:33.713365	2023-09-22 18:16:33.713365
665	Savona	SV	103	2023-09-22 18:16:33.713365	2023-09-22 18:16:33.713365
666	Bologna	BO	103	2023-09-22 18:16:33.714751	2023-09-22 18:16:33.714751
667	Forlì-Cesena	FC	103	2023-09-22 18:16:33.714751	2023-09-22 18:16:33.714751
668	Ferrara	FE	103	2023-09-22 18:16:33.714751	2023-09-22 18:16:33.714751
669	Modena	MO	103	2023-09-22 18:16:33.714751	2023-09-22 18:16:33.714751
670	Piacenza	PC	103	2023-09-22 18:16:33.714751	2023-09-22 18:16:33.714751
671	Parma	PR	103	2023-09-22 18:16:33.714751	2023-09-22 18:16:33.714751
672	Ravenna	RA	103	2023-09-22 18:16:33.714751	2023-09-22 18:16:33.714751
673	Reggio Emilia	RE	103	2023-09-22 18:16:33.714751	2023-09-22 18:16:33.714751
674	Rimini	RN	103	2023-09-22 18:16:33.714751	2023-09-22 18:16:33.714751
675	Arezzo	AR	103	2023-09-22 18:16:33.716257	2023-09-22 18:16:33.716257
676	Firenze	FI	103	2023-09-22 18:16:33.716257	2023-09-22 18:16:33.716257
677	Grosseto	GR	103	2023-09-22 18:16:33.716257	2023-09-22 18:16:33.716257
678	Livorno	LI	103	2023-09-22 18:16:33.716257	2023-09-22 18:16:33.716257
679	Lucca	LU	103	2023-09-22 18:16:33.716257	2023-09-22 18:16:33.716257
680	Massa-Carrara	MS	103	2023-09-22 18:16:33.716257	2023-09-22 18:16:33.716257
681	Pisa	PI	103	2023-09-22 18:16:33.716257	2023-09-22 18:16:33.716257
682	Prato	PO	103	2023-09-22 18:16:33.716257	2023-09-22 18:16:33.716257
683	Pistoia	PT	103	2023-09-22 18:16:33.716257	2023-09-22 18:16:33.716257
684	Siena	SI	103	2023-09-22 18:16:33.716257	2023-09-22 18:16:33.716257
685	Perugia	PG	103	2023-09-22 18:16:33.720037	2023-09-22 18:16:33.720037
686	Terni	TR	103	2023-09-22 18:16:33.720037	2023-09-22 18:16:33.720037
687	Ancona	AN	103	2023-09-22 18:16:33.721657	2023-09-22 18:16:33.721657
688	Ascoli Piceno	AP	103	2023-09-22 18:16:33.721657	2023-09-22 18:16:33.721657
689	Fermo	FM	103	2023-09-22 18:16:33.721657	2023-09-22 18:16:33.721657
690	Macerata	MC	103	2023-09-22 18:16:33.721657	2023-09-22 18:16:33.721657
691	Pesaro e Urbino	PU	103	2023-09-22 18:16:33.721657	2023-09-22 18:16:33.721657
692	Frosinone	FR	103	2023-09-22 18:16:33.723087	2023-09-22 18:16:33.723087
693	Latina	LT	103	2023-09-22 18:16:33.723087	2023-09-22 18:16:33.723087
694	Rieti	RI	103	2023-09-22 18:16:33.723087	2023-09-22 18:16:33.723087
695	Roma	RM	103	2023-09-22 18:16:33.723087	2023-09-22 18:16:33.723087
696	Viterbo	VT	103	2023-09-22 18:16:33.723087	2023-09-22 18:16:33.723087
697	L'Aquila	AQ	103	2023-09-22 18:16:33.725111	2023-09-22 18:16:33.725111
698	Chieti	CH	103	2023-09-22 18:16:33.725111	2023-09-22 18:16:33.725111
699	Pescara	PE	103	2023-09-22 18:16:33.725111	2023-09-22 18:16:33.725111
700	Teramo	TE	103	2023-09-22 18:16:33.725111	2023-09-22 18:16:33.725111
701	Campobasso	CB	103	2023-09-22 18:16:33.72683	2023-09-22 18:16:33.72683
702	Isernia	IS	103	2023-09-22 18:16:33.72683	2023-09-22 18:16:33.72683
703	Avellino	AV	103	2023-09-22 18:16:33.728381	2023-09-22 18:16:33.728381
704	Benevento	BN	103	2023-09-22 18:16:33.728381	2023-09-22 18:16:33.728381
705	Caserta	CE	103	2023-09-22 18:16:33.728381	2023-09-22 18:16:33.728381
706	Napoli	NA	103	2023-09-22 18:16:33.728381	2023-09-22 18:16:33.728381
707	Salerno	SA	103	2023-09-22 18:16:33.728381	2023-09-22 18:16:33.728381
708	Bari	BA	103	2023-09-22 18:16:33.729893	2023-09-22 18:16:33.729893
709	Brindisi	BR	103	2023-09-22 18:16:33.729893	2023-09-22 18:16:33.729893
710	Barletta-Andria-Trani	BT	103	2023-09-22 18:16:33.729893	2023-09-22 18:16:33.729893
711	Foggia	FG	103	2023-09-22 18:16:33.729893	2023-09-22 18:16:33.729893
712	Lecce	LE	103	2023-09-22 18:16:33.729893	2023-09-22 18:16:33.729893
713	Taranto	TA	103	2023-09-22 18:16:33.729893	2023-09-22 18:16:33.729893
714	Matera	MT	103	2023-09-22 18:16:33.731109	2023-09-22 18:16:33.731109
715	Potenza	PZ	103	2023-09-22 18:16:33.731109	2023-09-22 18:16:33.731109
716	Cosenza	CS	103	2023-09-22 18:16:33.732502	2023-09-22 18:16:33.732502
717	Catanzaro	CZ	103	2023-09-22 18:16:33.732502	2023-09-22 18:16:33.732502
718	Crotone	KR	103	2023-09-22 18:16:33.732502	2023-09-22 18:16:33.732502
719	Reggio Calabria	RC	103	2023-09-22 18:16:33.732502	2023-09-22 18:16:33.732502
720	Vibo Valentia	VV	103	2023-09-22 18:16:33.732502	2023-09-22 18:16:33.732502
721	Agrigento	AG	103	2023-09-22 18:16:33.734084	2023-09-22 18:16:33.734084
722	Caltanissetta	CL	103	2023-09-22 18:16:33.734084	2023-09-22 18:16:33.734084
723	Catania	CT	103	2023-09-22 18:16:33.734084	2023-09-22 18:16:33.734084
724	Enna	EN	103	2023-09-22 18:16:33.734084	2023-09-22 18:16:33.734084
725	Messina	ME	103	2023-09-22 18:16:33.734084	2023-09-22 18:16:33.734084
726	Palermo	PA	103	2023-09-22 18:16:33.734084	2023-09-22 18:16:33.734084
727	Ragusa	RG	103	2023-09-22 18:16:33.734084	2023-09-22 18:16:33.734084
728	Siracusa	SR	103	2023-09-22 18:16:33.734084	2023-09-22 18:16:33.734084
729	Trapani	TP	103	2023-09-22 18:16:33.734084	2023-09-22 18:16:33.734084
730	Cagliari	CA	103	2023-09-22 18:16:33.73571	2023-09-22 18:16:33.73571
731	Carbonia-Iglesias	CI	103	2023-09-22 18:16:33.73571	2023-09-22 18:16:33.73571
732	Nuoro	NU	103	2023-09-22 18:16:33.73571	2023-09-22 18:16:33.73571
733	Ogliastra	OG	103	2023-09-22 18:16:33.73571	2023-09-22 18:16:33.73571
734	Oristano	OR	103	2023-09-22 18:16:33.73571	2023-09-22 18:16:33.73571
735	Olbia-Tempio	OT	103	2023-09-22 18:16:33.73571	2023-09-22 18:16:33.73571
736	Sassari	SS	103	2023-09-22 18:16:33.73571	2023-09-22 18:16:33.73571
737	Medio Campidano	VS	103	2023-09-22 18:16:33.73571	2023-09-22 18:16:33.73571
738	Galway	G	96	2023-09-22 18:16:33.990802	2023-09-22 18:16:33.990802
739	Leitrim	LM	96	2023-09-22 18:16:33.990802	2023-09-22 18:16:33.990802
740	Mayo	MO	96	2023-09-22 18:16:33.990802	2023-09-22 18:16:33.990802
741	Roscommon	RN	96	2023-09-22 18:16:33.990802	2023-09-22 18:16:33.990802
742	Sligo	SO	96	2023-09-22 18:16:33.990802	2023-09-22 18:16:33.990802
743	Carlow	CW	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
744	Dublin	D	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
745	Kildare	KE	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
746	Kilkenny	KK	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
747	Longford	LD	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
748	Louth	LH	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
749	Laois	LS	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
750	Meath	MH	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
751	Offaly	OY	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
752	Westmeath	WH	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
753	Wicklow	WW	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
754	Wexford	WX	96	2023-09-22 18:16:33.996735	2023-09-22 18:16:33.996735
755	Clare	CE	96	2023-09-22 18:16:33.998435	2023-09-22 18:16:33.998435
756	Cork	CO	96	2023-09-22 18:16:33.998435	2023-09-22 18:16:33.998435
757	Kerry	KY	96	2023-09-22 18:16:33.998435	2023-09-22 18:16:33.998435
758	Limerick	LK	96	2023-09-22 18:16:33.998435	2023-09-22 18:16:33.998435
759	Tipperary	TA	96	2023-09-22 18:16:33.998435	2023-09-22 18:16:33.998435
760	Waterford	WD	96	2023-09-22 18:16:33.998435	2023-09-22 18:16:33.998435
761	Cavan	CN	96	2023-09-22 18:16:33.999704	2023-09-22 18:16:33.999704
762	Donegal	DL	96	2023-09-22 18:16:33.999704	2023-09-22 18:16:33.999704
763	Monaghan	MN	96	2023-09-22 18:16:33.999704	2023-09-22 18:16:33.999704
764	Almería	AL	64	2023-09-22 18:17:02.643812	2023-09-22 18:17:02.643812
765	Cádiz	CA	64	2023-09-22 18:17:02.643812	2023-09-22 18:17:02.643812
766	Córdoba	CO	64	2023-09-22 18:17:02.643812	2023-09-22 18:17:02.643812
767	Granada	GR	64	2023-09-22 18:17:02.643812	2023-09-22 18:17:02.643812
768	Huelva	H	64	2023-09-22 18:17:02.643812	2023-09-22 18:17:02.643812
769	Jaén	J	64	2023-09-22 18:17:02.643812	2023-09-22 18:17:02.643812
770	Málaga	MA	64	2023-09-22 18:17:02.643812	2023-09-22 18:17:02.643812
771	Sevilla	SE	64	2023-09-22 18:17:02.643812	2023-09-22 18:17:02.643812
772	Huesca	HU	64	2023-09-22 18:17:02.649881	2023-09-22 18:17:02.649881
773	Teruel	TE	64	2023-09-22 18:17:02.649881	2023-09-22 18:17:02.649881
774	Zaragoza	Z	64	2023-09-22 18:17:02.649881	2023-09-22 18:17:02.649881
775	Asturias	O	64	2023-09-22 18:17:02.651309	2023-09-22 18:17:02.651309
776	Cantabria	S	64	2023-09-22 18:17:02.652647	2023-09-22 18:17:02.652647
777	Ávila	AV	64	2023-09-22 18:17:02.656266	2023-09-22 18:17:02.656266
778	Burgos	BU	64	2023-09-22 18:17:02.656266	2023-09-22 18:17:02.656266
779	León	LE	64	2023-09-22 18:17:02.656266	2023-09-22 18:17:02.656266
780	Palencia	P	64	2023-09-22 18:17:02.656266	2023-09-22 18:17:02.656266
781	Salamanca	SA	64	2023-09-22 18:17:02.656266	2023-09-22 18:17:02.656266
782	Segovia	SG	64	2023-09-22 18:17:02.656266	2023-09-22 18:17:02.656266
783	Soria	SO	64	2023-09-22 18:17:02.656266	2023-09-22 18:17:02.656266
784	Valladolid	VA	64	2023-09-22 18:17:02.656266	2023-09-22 18:17:02.656266
785	Zamora	ZA	64	2023-09-22 18:17:02.656266	2023-09-22 18:17:02.656266
786	Albacete	AB	64	2023-09-22 18:17:02.657902	2023-09-22 18:17:02.657902
787	Ciudad Real	CR	64	2023-09-22 18:17:02.657902	2023-09-22 18:17:02.657902
788	Cuenca	CU	64	2023-09-22 18:17:02.657902	2023-09-22 18:17:02.657902
789	Guadalajara	GU	64	2023-09-22 18:17:02.657902	2023-09-22 18:17:02.657902
790	Toledo	TO	64	2023-09-22 18:17:02.657902	2023-09-22 18:17:02.657902
791	Las Palmas	GC	64	2023-09-22 18:17:02.659144	2023-09-22 18:17:02.659144
792	Santa Cruz de Tenerife	TF	64	2023-09-22 18:17:02.659144	2023-09-22 18:17:02.659144
793	Barcelona	B	64	2023-09-22 18:17:02.66026	2023-09-22 18:17:02.66026
794	Girona	GI	64	2023-09-22 18:17:02.66026	2023-09-22 18:17:02.66026
795	Lleida	L	64	2023-09-22 18:17:02.66026	2023-09-22 18:17:02.66026
796	Tarragona	T	64	2023-09-22 18:17:02.66026	2023-09-22 18:17:02.66026
797	Badajoz	BA	64	2023-09-22 18:17:02.661361	2023-09-22 18:17:02.661361
798	Cáceres	CC	64	2023-09-22 18:17:02.661361	2023-09-22 18:17:02.661361
799	A Coruña	C	64	2023-09-22 18:17:02.664214	2023-09-22 18:17:02.664214
800	Lugo	LU	64	2023-09-22 18:17:02.664214	2023-09-22 18:17:02.664214
801	Ourense	OR	64	2023-09-22 18:17:02.664214	2023-09-22 18:17:02.664214
802	Pontevedra	PO	64	2023-09-22 18:17:02.664214	2023-09-22 18:17:02.664214
803	Balears	PM	64	2023-09-22 18:17:02.665692	2023-09-22 18:17:02.665692
804	Murcia	MU	64	2023-09-22 18:17:02.667167	2023-09-22 18:17:02.667167
805	Madrid	M	64	2023-09-22 18:17:02.669263	2023-09-22 18:17:02.669263
806	Navarra / Nafarroa	NA	64	2023-09-22 18:17:02.671733	2023-09-22 18:17:02.671733
807	Vizcaya / Bizkaia	BI	64	2023-09-22 18:17:02.673275	2023-09-22 18:17:02.673275
808	Gipuzkoa	SS	64	2023-09-22 18:17:02.673275	2023-09-22 18:17:02.673275
809	Álava	VI	64	2023-09-22 18:17:02.673275	2023-09-22 18:17:02.673275
810	La Rioja	LO	64	2023-09-22 18:17:02.674468	2023-09-22 18:17:02.674468
811	Alicante	A	64	2023-09-22 18:17:02.675522	2023-09-22 18:17:02.675522
812	Castellón	CS	64	2023-09-22 18:17:02.675522	2023-09-22 18:17:02.675522
813	Valencia / València	V	64	2023-09-22 18:17:02.675522	2023-09-22 18:17:02.675522
814	Alessandria	AL	103	2023-09-22 18:17:02.718042	2023-09-22 18:17:02.718042
815	Asti	AT	103	2023-09-22 18:17:02.718042	2023-09-22 18:17:02.718042
816	Biella	BI	103	2023-09-22 18:17:02.718042	2023-09-22 18:17:02.718042
817	Cuneo	CN	103	2023-09-22 18:17:02.718042	2023-09-22 18:17:02.718042
818	Novara	NO	103	2023-09-22 18:17:02.718042	2023-09-22 18:17:02.718042
819	Torino	TO	103	2023-09-22 18:17:02.718042	2023-09-22 18:17:02.718042
820	Verbano-Cusio-Ossola	VB	103	2023-09-22 18:17:02.718042	2023-09-22 18:17:02.718042
821	Vercelli	VC	103	2023-09-22 18:17:02.718042	2023-09-22 18:17:02.718042
822	Aosta	AO	103	2023-09-22 18:17:02.71982	2023-09-22 18:17:02.71982
823	Bergamo	BG	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
824	Brescia	BS	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
825	Como	CO	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
826	Cremona	CR	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
827	Lecco	LC	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
828	Lodi	LO	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
829	Monza e Brianza	MB	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
830	Milano	MI	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
831	Mantova	MN	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
832	Pavia	PV	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
833	Sondrio	SO	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
834	Varese	VA	103	2023-09-22 18:17:02.721648	2023-09-22 18:17:02.721648
835	Bolzano	BZ	103	2023-09-22 18:17:02.723219	2023-09-22 18:17:02.723219
836	Trento	TN	103	2023-09-22 18:17:02.723219	2023-09-22 18:17:02.723219
837	Belluno	BL	103	2023-09-22 18:17:02.724647	2023-09-22 18:17:02.724647
838	Padova	PD	103	2023-09-22 18:17:02.724647	2023-09-22 18:17:02.724647
839	Rovigo	RO	103	2023-09-22 18:17:02.724647	2023-09-22 18:17:02.724647
840	Treviso	TV	103	2023-09-22 18:17:02.724647	2023-09-22 18:17:02.724647
841	Venezia	VE	103	2023-09-22 18:17:02.724647	2023-09-22 18:17:02.724647
842	Vicenza	VI	103	2023-09-22 18:17:02.724647	2023-09-22 18:17:02.724647
843	Verona	VR	103	2023-09-22 18:17:02.724647	2023-09-22 18:17:02.724647
844	Gorizia	GO	103	2023-09-22 18:17:02.725853	2023-09-22 18:17:02.725853
845	Pordenone	PN	103	2023-09-22 18:17:02.725853	2023-09-22 18:17:02.725853
846	Trieste	TS	103	2023-09-22 18:17:02.725853	2023-09-22 18:17:02.725853
847	Udine	UD	103	2023-09-22 18:17:02.725853	2023-09-22 18:17:02.725853
848	Genova	GE	103	2023-09-22 18:17:02.726998	2023-09-22 18:17:02.726998
849	Imperia	IM	103	2023-09-22 18:17:02.726998	2023-09-22 18:17:02.726998
850	La Spezia	SP	103	2023-09-22 18:17:02.726998	2023-09-22 18:17:02.726998
851	Savona	SV	103	2023-09-22 18:17:02.726998	2023-09-22 18:17:02.726998
852	Bologna	BO	103	2023-09-22 18:17:02.728611	2023-09-22 18:17:02.728611
853	Forlì-Cesena	FC	103	2023-09-22 18:17:02.728611	2023-09-22 18:17:02.728611
854	Ferrara	FE	103	2023-09-22 18:17:02.728611	2023-09-22 18:17:02.728611
855	Modena	MO	103	2023-09-22 18:17:02.728611	2023-09-22 18:17:02.728611
856	Piacenza	PC	103	2023-09-22 18:17:02.728611	2023-09-22 18:17:02.728611
857	Parma	PR	103	2023-09-22 18:17:02.728611	2023-09-22 18:17:02.728611
858	Ravenna	RA	103	2023-09-22 18:17:02.728611	2023-09-22 18:17:02.728611
859	Reggio Emilia	RE	103	2023-09-22 18:17:02.728611	2023-09-22 18:17:02.728611
860	Rimini	RN	103	2023-09-22 18:17:02.728611	2023-09-22 18:17:02.728611
861	Arezzo	AR	103	2023-09-22 18:17:02.730128	2023-09-22 18:17:02.730128
862	Firenze	FI	103	2023-09-22 18:17:02.730128	2023-09-22 18:17:02.730128
863	Grosseto	GR	103	2023-09-22 18:17:02.730128	2023-09-22 18:17:02.730128
864	Livorno	LI	103	2023-09-22 18:17:02.730128	2023-09-22 18:17:02.730128
865	Lucca	LU	103	2023-09-22 18:17:02.730128	2023-09-22 18:17:02.730128
866	Massa-Carrara	MS	103	2023-09-22 18:17:02.730128	2023-09-22 18:17:02.730128
867	Pisa	PI	103	2023-09-22 18:17:02.730128	2023-09-22 18:17:02.730128
868	Prato	PO	103	2023-09-22 18:17:02.730128	2023-09-22 18:17:02.730128
869	Pistoia	PT	103	2023-09-22 18:17:02.730128	2023-09-22 18:17:02.730128
870	Siena	SI	103	2023-09-22 18:17:02.730128	2023-09-22 18:17:02.730128
871	Perugia	PG	103	2023-09-22 18:17:02.73135	2023-09-22 18:17:02.73135
872	Terni	TR	103	2023-09-22 18:17:02.73135	2023-09-22 18:17:02.73135
873	Ancona	AN	103	2023-09-22 18:17:02.732764	2023-09-22 18:17:02.732764
874	Ascoli Piceno	AP	103	2023-09-22 18:17:02.732764	2023-09-22 18:17:02.732764
875	Fermo	FM	103	2023-09-22 18:17:02.732764	2023-09-22 18:17:02.732764
876	Macerata	MC	103	2023-09-22 18:17:02.732764	2023-09-22 18:17:02.732764
877	Pesaro e Urbino	PU	103	2023-09-22 18:17:02.732764	2023-09-22 18:17:02.732764
878	Frosinone	FR	103	2023-09-22 18:17:02.734291	2023-09-22 18:17:02.734291
879	Latina	LT	103	2023-09-22 18:17:02.734291	2023-09-22 18:17:02.734291
880	Rieti	RI	103	2023-09-22 18:17:02.734291	2023-09-22 18:17:02.734291
881	Roma	RM	103	2023-09-22 18:17:02.734291	2023-09-22 18:17:02.734291
882	Viterbo	VT	103	2023-09-22 18:17:02.734291	2023-09-22 18:17:02.734291
883	L'Aquila	AQ	103	2023-09-22 18:17:02.735603	2023-09-22 18:17:02.735603
884	Chieti	CH	103	2023-09-22 18:17:02.735603	2023-09-22 18:17:02.735603
885	Pescara	PE	103	2023-09-22 18:17:02.735603	2023-09-22 18:17:02.735603
886	Teramo	TE	103	2023-09-22 18:17:02.735603	2023-09-22 18:17:02.735603
887	Campobasso	CB	103	2023-09-22 18:17:02.736862	2023-09-22 18:17:02.736862
888	Isernia	IS	103	2023-09-22 18:17:02.736862	2023-09-22 18:17:02.736862
889	Avellino	AV	103	2023-09-22 18:17:02.738069	2023-09-22 18:17:02.738069
890	Benevento	BN	103	2023-09-22 18:17:02.738069	2023-09-22 18:17:02.738069
891	Caserta	CE	103	2023-09-22 18:17:02.738069	2023-09-22 18:17:02.738069
892	Napoli	NA	103	2023-09-22 18:17:02.738069	2023-09-22 18:17:02.738069
893	Salerno	SA	103	2023-09-22 18:17:02.738069	2023-09-22 18:17:02.738069
894	Bari	BA	103	2023-09-22 18:17:02.739322	2023-09-22 18:17:02.739322
895	Brindisi	BR	103	2023-09-22 18:17:02.739322	2023-09-22 18:17:02.739322
896	Barletta-Andria-Trani	BT	103	2023-09-22 18:17:02.739322	2023-09-22 18:17:02.739322
897	Foggia	FG	103	2023-09-22 18:17:02.739322	2023-09-22 18:17:02.739322
898	Lecce	LE	103	2023-09-22 18:17:02.739322	2023-09-22 18:17:02.739322
899	Taranto	TA	103	2023-09-22 18:17:02.739322	2023-09-22 18:17:02.739322
900	Matera	MT	103	2023-09-22 18:17:02.74078	2023-09-22 18:17:02.74078
901	Potenza	PZ	103	2023-09-22 18:17:02.74078	2023-09-22 18:17:02.74078
902	Cosenza	CS	103	2023-09-22 18:17:02.742051	2023-09-22 18:17:02.742051
903	Catanzaro	CZ	103	2023-09-22 18:17:02.742051	2023-09-22 18:17:02.742051
904	Crotone	KR	103	2023-09-22 18:17:02.742051	2023-09-22 18:17:02.742051
905	Reggio Calabria	RC	103	2023-09-22 18:17:02.742051	2023-09-22 18:17:02.742051
906	Vibo Valentia	VV	103	2023-09-22 18:17:02.742051	2023-09-22 18:17:02.742051
907	Agrigento	AG	103	2023-09-22 18:17:02.743243	2023-09-22 18:17:02.743243
908	Caltanissetta	CL	103	2023-09-22 18:17:02.743243	2023-09-22 18:17:02.743243
909	Catania	CT	103	2023-09-22 18:17:02.743243	2023-09-22 18:17:02.743243
910	Enna	EN	103	2023-09-22 18:17:02.743243	2023-09-22 18:17:02.743243
911	Messina	ME	103	2023-09-22 18:17:02.743243	2023-09-22 18:17:02.743243
912	Palermo	PA	103	2023-09-22 18:17:02.743243	2023-09-22 18:17:02.743243
913	Ragusa	RG	103	2023-09-22 18:17:02.743243	2023-09-22 18:17:02.743243
914	Siracusa	SR	103	2023-09-22 18:17:02.743243	2023-09-22 18:17:02.743243
915	Trapani	TP	103	2023-09-22 18:17:02.743243	2023-09-22 18:17:02.743243
916	Cagliari	CA	103	2023-09-22 18:17:02.744623	2023-09-22 18:17:02.744623
917	Carbonia-Iglesias	CI	103	2023-09-22 18:17:02.744623	2023-09-22 18:17:02.744623
918	Nuoro	NU	103	2023-09-22 18:17:02.744623	2023-09-22 18:17:02.744623
919	Ogliastra	OG	103	2023-09-22 18:17:02.744623	2023-09-22 18:17:02.744623
920	Oristano	OR	103	2023-09-22 18:17:02.744623	2023-09-22 18:17:02.744623
921	Olbia-Tempio	OT	103	2023-09-22 18:17:02.744623	2023-09-22 18:17:02.744623
922	Sassari	SS	103	2023-09-22 18:17:02.744623	2023-09-22 18:17:02.744623
923	Medio Campidano	VS	103	2023-09-22 18:17:02.744623	2023-09-22 18:17:02.744623
924	Galway	G	96	2023-09-22 18:17:03.033301	2023-09-22 18:17:03.033301
925	Leitrim	LM	96	2023-09-22 18:17:03.033301	2023-09-22 18:17:03.033301
926	Mayo	MO	96	2023-09-22 18:17:03.033301	2023-09-22 18:17:03.033301
927	Roscommon	RN	96	2023-09-22 18:17:03.033301	2023-09-22 18:17:03.033301
928	Sligo	SO	96	2023-09-22 18:17:03.033301	2023-09-22 18:17:03.033301
929	Carlow	CW	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
930	Dublin	D	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
931	Kildare	KE	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
932	Kilkenny	KK	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
933	Longford	LD	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
934	Louth	LH	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
935	Laois	LS	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
936	Meath	MH	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
937	Offaly	OY	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
938	Westmeath	WH	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
939	Wicklow	WW	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
940	Wexford	WX	96	2023-09-22 18:17:03.048466	2023-09-22 18:17:03.048466
941	Clare	CE	96	2023-09-22 18:17:03.050591	2023-09-22 18:17:03.050591
942	Cork	CO	96	2023-09-22 18:17:03.050591	2023-09-22 18:17:03.050591
943	Kerry	KY	96	2023-09-22 18:17:03.050591	2023-09-22 18:17:03.050591
944	Limerick	LK	96	2023-09-22 18:17:03.050591	2023-09-22 18:17:03.050591
945	Tipperary	TA	96	2023-09-22 18:17:03.050591	2023-09-22 18:17:03.050591
946	Waterford	WD	96	2023-09-22 18:17:03.050591	2023-09-22 18:17:03.050591
947	Cavan	CN	96	2023-09-22 18:17:03.052248	2023-09-22 18:17:03.052248
948	Donegal	DL	96	2023-09-22 18:17:03.052248	2023-09-22 18:17:03.052248
949	Monaghan	MN	96	2023-09-22 18:17:03.052248	2023-09-22 18:17:03.052248
\.


--
-- Name: spree_states_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_states_id_seq', 949, true);


--
-- Data for Name: spree_stock_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_stock_items (id, stock_location_id, variant_id, count_on_hand, created_at, updated_at, backorderable, deleted_at, public_metadata, private_metadata) FROM stdin;
87	1	146	41	2023-09-22 18:18:20.542151	2023-09-22 18:18:22.824572	f	\N	\N	\N
86	1	147	30	2023-09-22 18:18:20.542147	2023-09-22 18:18:22.889418	f	\N	\N	\N
85	1	148	49	2023-09-22 18:18:20.542143	2023-09-22 18:18:22.957122	f	\N	\N	\N
84	1	149	20	2023-09-22 18:18:20.542139	2023-09-22 18:18:23.022223	f	\N	\N	\N
83	1	150	31	2023-09-22 18:18:20.542135	2023-09-22 18:18:23.080345	f	\N	\N	\N
82	1	151	47	2023-09-22 18:18:20.542131	2023-09-22 18:18:23.143931	f	\N	\N	\N
81	1	152	50	2023-09-22 18:18:20.542127	2023-09-22 18:18:23.212521	f	\N	\N	\N
80	1	153	43	2023-09-22 18:18:20.542123	2023-09-22 18:18:23.276446	f	\N	\N	\N
79	1	154	46	2023-09-22 18:18:20.54212	2023-09-22 18:18:23.336097	f	\N	\N	\N
78	1	155	25	2023-09-22 18:18:20.542116	2023-09-22 18:18:23.399865	f	\N	\N	\N
77	1	156	39	2023-09-22 18:18:20.542112	2023-09-22 18:18:23.466471	f	\N	\N	\N
76	1	157	45	2023-09-22 18:18:20.542108	2023-09-22 18:18:23.527918	f	\N	\N	\N
75	1	158	40	2023-09-22 18:18:20.542105	2023-09-22 18:18:23.587724	f	\N	\N	\N
74	1	159	32	2023-09-22 18:18:20.542101	2023-09-22 18:18:23.6522	f	\N	\N	\N
73	1	160	37	2023-09-22 18:18:20.542097	2023-09-22 18:18:23.719036	f	\N	\N	\N
72	1	161	21	2023-09-22 18:18:20.542093	2023-09-22 18:18:23.781739	f	\N	\N	\N
71	1	162	34	2023-09-22 18:18:20.54209	2023-09-22 18:18:23.845947	f	\N	\N	\N
70	1	163	26	2023-09-22 18:18:20.542086	2023-09-22 18:18:23.913165	f	\N	\N	\N
68	1	165	46	2023-09-22 18:18:20.542078	2023-09-22 18:18:24.047688	f	\N	\N	\N
67	1	166	31	2023-09-22 18:18:20.542074	2023-09-22 18:18:24.107149	f	\N	\N	\N
66	1	167	36	2023-09-22 18:18:20.54207	2023-09-22 18:18:24.177573	f	\N	\N	\N
65	1	168	24	2023-09-22 18:18:20.542067	2023-09-22 18:18:24.236463	f	\N	\N	\N
64	1	169	34	2023-09-22 18:18:20.542062	2023-09-22 18:18:24.292176	f	\N	\N	\N
63	1	170	47	2023-09-22 18:18:20.542059	2023-09-22 18:18:24.363798	f	\N	\N	\N
62	1	171	21	2023-09-22 18:18:20.542054	2023-09-22 18:18:24.428508	f	\N	\N	\N
61	1	172	36	2023-09-22 18:18:20.542051	2023-09-22 18:18:24.48811	f	\N	\N	\N
60	1	173	49	2023-09-22 18:18:20.542047	2023-09-22 18:18:24.549795	f	\N	\N	\N
59	1	174	27	2023-09-22 18:18:20.542043	2023-09-22 18:18:24.617726	f	\N	\N	\N
58	1	175	39	2023-09-22 18:18:20.542039	2023-09-22 18:18:24.679513	f	\N	\N	\N
57	1	176	29	2023-09-22 18:18:20.542035	2023-09-22 18:18:24.735611	f	\N	\N	\N
55	1	178	50	2023-09-22 18:18:20.542027	2023-09-22 18:18:24.796928	f	\N	\N	\N
54	1	179	42	2023-09-22 18:18:20.542023	2023-09-22 18:18:24.869032	f	\N	\N	\N
53	1	180	25	2023-09-22 18:18:20.542019	2023-09-22 18:18:24.929639	f	\N	\N	\N
52	1	181	31	2023-09-22 18:18:20.542016	2023-09-22 18:18:24.989133	f	\N	\N	\N
51	1	182	22	2023-09-22 18:18:20.542012	2023-09-22 18:18:25.053323	f	\N	\N	\N
50	1	183	32	2023-09-22 18:18:20.542008	2023-09-22 18:18:25.118911	f	\N	\N	\N
49	1	184	44	2023-09-22 18:18:20.542004	2023-09-22 18:18:25.179872	f	\N	\N	\N
48	1	185	34	2023-09-22 18:18:20.542	2023-09-22 18:18:25.237584	f	\N	\N	\N
47	1	186	46	2023-09-22 18:18:20.541996	2023-09-22 18:18:25.302966	f	\N	\N	\N
46	1	187	45	2023-09-22 18:18:20.541993	2023-09-22 18:18:25.363796	f	\N	\N	\N
44	1	189	23	2023-09-22 18:18:20.541985	2023-09-22 18:18:25.484102	f	\N	\N	\N
43	1	190	50	2023-09-22 18:18:20.541981	2023-09-22 18:18:25.556159	f	\N	\N	\N
42	1	191	37	2023-09-22 18:18:20.541977	2023-09-22 18:18:25.619802	f	\N	\N	\N
41	1	192	21	2023-09-22 18:18:20.541973	2023-09-22 18:18:25.679474	f	\N	\N	\N
40	1	193	43	2023-09-22 18:18:20.54197	2023-09-22 18:18:25.745406	f	\N	\N	\N
39	1	194	25	2023-09-22 18:18:20.541965	2023-09-22 18:18:25.807495	f	\N	\N	\N
38	1	195	50	2023-09-22 18:18:20.541961	2023-09-22 18:18:25.865601	f	\N	\N	\N
37	1	196	31	2023-09-22 18:18:20.541957	2023-09-22 18:18:25.930934	f	\N	\N	\N
36	1	197	39	2023-09-22 18:18:20.541954	2023-09-22 18:18:25.994605	f	\N	\N	\N
35	1	198	46	2023-09-22 18:18:20.54195	2023-09-22 18:18:26.059458	f	\N	\N	\N
34	1	199	23	2023-09-22 18:18:20.541947	2023-09-22 18:18:26.120248	f	\N	\N	\N
33	1	200	43	2023-09-22 18:18:20.541943	2023-09-22 18:18:26.187432	f	\N	\N	\N
32	1	201	34	2023-09-22 18:18:20.54194	2023-09-22 18:18:26.250662	f	\N	\N	\N
31	1	202	44	2023-09-22 18:18:20.541936	2023-09-22 18:18:26.308491	f	\N	\N	\N
30	1	203	21	2023-09-22 18:18:20.541932	2023-09-22 18:18:26.368253	f	\N	\N	\N
29	1	204	37	2023-09-22 18:18:20.541928	2023-09-22 18:18:26.43561	f	\N	\N	\N
28	1	205	32	2023-09-22 18:18:20.541925	2023-09-22 18:18:26.497217	f	\N	\N	\N
27	1	206	39	2023-09-22 18:18:20.541921	2023-09-22 18:18:26.558992	f	\N	\N	\N
26	1	207	21	2023-09-22 18:18:20.541918	2023-09-22 18:18:26.621843	f	\N	\N	\N
25	1	208	27	2023-09-22 18:18:20.541914	2023-09-22 18:18:26.685947	f	\N	\N	\N
24	1	209	26	2023-09-22 18:18:20.541911	2023-09-22 18:18:26.747515	f	\N	\N	\N
23	1	210	43	2023-09-22 18:18:20.541907	2023-09-22 18:18:26.808629	f	\N	\N	\N
21	1	212	30	2023-09-22 18:18:20.5419	2023-09-22 18:18:26.941991	f	\N	\N	\N
20	1	213	21	2023-09-22 18:18:20.541897	2023-09-22 18:18:27.003739	f	\N	\N	\N
19	1	214	22	2023-09-22 18:18:20.541893	2023-09-22 18:18:27.067617	f	\N	\N	\N
18	1	215	50	2023-09-22 18:18:20.541889	2023-09-22 18:18:27.135883	f	\N	\N	\N
17	1	216	33	2023-09-22 18:18:20.541886	2023-09-22 18:18:27.196321	f	\N	\N	\N
16	1	217	43	2023-09-22 18:18:20.541882	2023-09-22 18:18:27.260963	f	\N	\N	\N
15	1	218	42	2023-09-22 18:18:20.541879	2023-09-22 18:18:27.324373	f	\N	\N	\N
14	1	219	41	2023-09-22 18:18:20.541875	2023-09-22 18:18:27.389835	f	\N	\N	\N
13	1	220	48	2023-09-22 18:18:20.541872	2023-09-22 18:18:27.45259	f	\N	\N	\N
12	1	221	37	2023-09-22 18:18:20.541869	2023-09-22 18:18:27.512816	f	\N	\N	\N
11	1	222	50	2023-09-22 18:18:20.541865	2023-09-22 18:18:27.58572	f	\N	\N	\N
10	1	223	49	2023-09-22 18:18:20.541861	2023-09-22 18:18:27.65241	f	\N	\N	\N
9	1	224	48	2023-09-22 18:18:20.541858	2023-09-22 18:18:27.71389	f	\N	\N	\N
8	1	225	41	2023-09-22 18:18:20.541854	2023-09-22 18:18:27.77588	f	\N	\N	\N
7	1	226	32	2023-09-22 18:18:20.541851	2023-09-22 18:18:27.846819	f	\N	\N	\N
1	1	232	31	2023-09-22 18:18:20.541815	2023-09-22 18:18:27.906975	f	\N	\N	\N
2	1	231	47	2023-09-22 18:18:20.541832	2023-09-22 18:18:27.96787	f	\N	\N	\N
3	1	230	23	2023-09-22 18:18:20.541837	2023-09-22 18:18:28.032274	f	\N	\N	\N
4	1	229	29	2023-09-22 18:18:20.54184	2023-09-22 18:18:28.095449	f	\N	\N	\N
5	1	228	28	2023-09-22 18:18:20.541844	2023-09-22 18:18:28.160613	f	\N	\N	\N
6	1	227	50	2023-09-22 18:18:20.541847	2023-09-22 18:18:28.221956	f	\N	\N	\N
56	1	177	28	2023-09-22 18:18:20.542031	2023-09-22 18:18:28.288905	f	\N	\N	\N
117	1	116	0	2023-09-22 18:18:20.542631	2023-09-22 18:18:20.542632	f	\N	\N	\N
118	1	115	0	2023-09-22 18:18:20.542634	2023-09-22 18:18:20.542635	f	\N	\N	\N
119	1	114	0	2023-09-22 18:18:20.542637	2023-09-22 18:18:20.542638	f	\N	\N	\N
120	1	113	0	2023-09-22 18:18:20.54264	2023-09-22 18:18:20.542641	f	\N	\N	\N
121	1	112	0	2023-09-22 18:18:20.542643	2023-09-22 18:18:20.542644	f	\N	\N	\N
122	1	111	0	2023-09-22 18:18:20.542646	2023-09-22 18:18:20.542647	f	\N	\N	\N
123	1	110	0	2023-09-22 18:18:20.542649	2023-09-22 18:18:20.54265	f	\N	\N	\N
124	1	109	0	2023-09-22 18:18:20.542652	2023-09-22 18:18:20.542653	f	\N	\N	\N
125	1	108	0	2023-09-22 18:18:20.542655	2023-09-22 18:18:20.542656	f	\N	\N	\N
126	1	107	0	2023-09-22 18:18:20.542658	2023-09-22 18:18:20.542659	f	\N	\N	\N
127	1	106	0	2023-09-22 18:18:20.542661	2023-09-22 18:18:20.542662	f	\N	\N	\N
128	1	105	0	2023-09-22 18:18:20.542664	2023-09-22 18:18:20.542665	f	\N	\N	\N
129	1	104	0	2023-09-22 18:18:20.542667	2023-09-22 18:18:20.542668	f	\N	\N	\N
130	1	103	0	2023-09-22 18:18:20.54267	2023-09-22 18:18:20.542671	f	\N	\N	\N
131	1	102	0	2023-09-22 18:18:20.542673	2023-09-22 18:18:20.542674	f	\N	\N	\N
132	1	101	0	2023-09-22 18:18:20.542676	2023-09-22 18:18:20.542677	f	\N	\N	\N
133	1	100	0	2023-09-22 18:18:20.542679	2023-09-22 18:18:20.54268	f	\N	\N	\N
134	1	99	0	2023-09-22 18:18:20.542682	2023-09-22 18:18:20.542683	f	\N	\N	\N
135	1	98	0	2023-09-22 18:18:20.542685	2023-09-22 18:18:20.542686	f	\N	\N	\N
136	1	97	0	2023-09-22 18:18:20.542688	2023-09-22 18:18:20.542689	f	\N	\N	\N
137	1	96	0	2023-09-22 18:18:20.542691	2023-09-22 18:18:20.542692	f	\N	\N	\N
138	1	95	0	2023-09-22 18:18:20.542694	2023-09-22 18:18:20.542695	f	\N	\N	\N
139	1	94	0	2023-09-22 18:18:20.542697	2023-09-22 18:18:20.542698	f	\N	\N	\N
140	1	93	0	2023-09-22 18:18:20.5427	2023-09-22 18:18:20.542701	f	\N	\N	\N
141	1	92	0	2023-09-22 18:18:20.542703	2023-09-22 18:18:20.542704	f	\N	\N	\N
142	1	91	0	2023-09-22 18:18:20.542706	2023-09-22 18:18:20.542707	f	\N	\N	\N
143	1	90	0	2023-09-22 18:18:20.542709	2023-09-22 18:18:20.54271	f	\N	\N	\N
144	1	89	0	2023-09-22 18:18:20.542712	2023-09-22 18:18:20.542713	f	\N	\N	\N
145	1	88	0	2023-09-22 18:18:20.542715	2023-09-22 18:18:20.542716	f	\N	\N	\N
146	1	87	0	2023-09-22 18:18:20.542718	2023-09-22 18:18:20.542719	f	\N	\N	\N
147	1	86	0	2023-09-22 18:18:20.542721	2023-09-22 18:18:20.542722	f	\N	\N	\N
148	1	85	0	2023-09-22 18:18:20.542724	2023-09-22 18:18:20.542725	f	\N	\N	\N
149	1	84	0	2023-09-22 18:18:20.542727	2023-09-22 18:18:20.542728	f	\N	\N	\N
150	1	83	0	2023-09-22 18:18:20.54273	2023-09-22 18:18:20.542731	f	\N	\N	\N
151	1	82	0	2023-09-22 18:18:20.542733	2023-09-22 18:18:20.542734	f	\N	\N	\N
152	1	81	0	2023-09-22 18:18:20.542736	2023-09-22 18:18:20.542737	f	\N	\N	\N
153	1	80	0	2023-09-22 18:18:20.542739	2023-09-22 18:18:20.54274	f	\N	\N	\N
154	1	79	0	2023-09-22 18:18:20.542742	2023-09-22 18:18:20.542743	f	\N	\N	\N
155	1	78	0	2023-09-22 18:18:20.542745	2023-09-22 18:18:20.542746	f	\N	\N	\N
156	1	77	0	2023-09-22 18:18:20.542748	2023-09-22 18:18:20.542749	f	\N	\N	\N
157	1	76	0	2023-09-22 18:18:20.542751	2023-09-22 18:18:20.542753	f	\N	\N	\N
158	1	75	0	2023-09-22 18:18:20.542755	2023-09-22 18:18:20.542756	f	\N	\N	\N
159	1	74	0	2023-09-22 18:18:20.542757	2023-09-22 18:18:20.542759	f	\N	\N	\N
160	1	73	0	2023-09-22 18:18:20.542761	2023-09-22 18:18:20.542762	f	\N	\N	\N
161	1	72	0	2023-09-22 18:18:20.542764	2023-09-22 18:18:20.542765	f	\N	\N	\N
162	1	71	0	2023-09-22 18:18:20.542766	2023-09-22 18:18:20.542768	f	\N	\N	\N
163	1	70	0	2023-09-22 18:18:20.542769	2023-09-22 18:18:20.542771	f	\N	\N	\N
164	1	69	0	2023-09-22 18:18:20.542772	2023-09-22 18:18:20.542773	f	\N	\N	\N
165	1	68	0	2023-09-22 18:18:20.542775	2023-09-22 18:18:20.542777	f	\N	\N	\N
166	1	67	0	2023-09-22 18:18:20.542778	2023-09-22 18:18:20.542779	f	\N	\N	\N
167	1	66	0	2023-09-22 18:18:20.542781	2023-09-22 18:18:20.542783	f	\N	\N	\N
168	1	65	0	2023-09-22 18:18:20.542784	2023-09-22 18:18:20.542786	f	\N	\N	\N
169	1	64	0	2023-09-22 18:18:20.542787	2023-09-22 18:18:20.542788	f	\N	\N	\N
170	1	63	0	2023-09-22 18:18:20.54279	2023-09-22 18:18:20.542792	f	\N	\N	\N
171	1	62	0	2023-09-22 18:18:20.542794	2023-09-22 18:18:20.542795	f	\N	\N	\N
172	1	61	0	2023-09-22 18:18:20.542797	2023-09-22 18:18:20.542798	f	\N	\N	\N
173	1	60	0	2023-09-22 18:18:20.5428	2023-09-22 18:18:20.542801	f	\N	\N	\N
174	1	59	0	2023-09-22 18:18:20.542803	2023-09-22 18:18:20.542804	f	\N	\N	\N
175	1	58	0	2023-09-22 18:18:20.542806	2023-09-22 18:18:20.542807	f	\N	\N	\N
176	1	57	0	2023-09-22 18:18:20.542809	2023-09-22 18:18:20.54281	f	\N	\N	\N
115	1	118	39	2023-09-22 18:18:20.542625	2023-09-22 18:18:21.003116	f	\N	\N	\N
114	1	119	44	2023-09-22 18:18:20.542622	2023-09-22 18:18:21.071816	f	\N	\N	\N
113	1	120	48	2023-09-22 18:18:20.542619	2023-09-22 18:18:21.136035	f	\N	\N	\N
112	1	121	37	2023-09-22 18:18:20.542616	2023-09-22 18:18:21.196925	f	\N	\N	\N
111	1	122	34	2023-09-22 18:18:20.542613	2023-09-22 18:18:21.264615	f	\N	\N	\N
110	1	123	36	2023-09-22 18:18:20.54261	2023-09-22 18:18:21.331394	f	\N	\N	\N
109	1	124	49	2023-09-22 18:18:20.542607	2023-09-22 18:18:21.391074	f	\N	\N	\N
108	1	125	48	2023-09-22 18:18:20.542604	2023-09-22 18:18:21.45219	f	\N	\N	\N
106	1	127	35	2023-09-22 18:18:20.542598	2023-09-22 18:18:21.517125	f	\N	\N	\N
105	1	128	31	2023-09-22 18:18:20.542595	2023-09-22 18:18:21.576374	f	\N	\N	\N
104	1	129	22	2023-09-22 18:18:20.542592	2023-09-22 18:18:21.636311	f	\N	\N	\N
103	1	130	36	2023-09-22 18:18:20.542589	2023-09-22 18:18:21.700816	f	\N	\N	\N
102	1	131	38	2023-09-22 18:18:20.542586	2023-09-22 18:18:21.766206	f	\N	\N	\N
101	1	132	29	2023-09-22 18:18:20.542583	2023-09-22 18:18:21.826383	f	\N	\N	\N
100	1	133	23	2023-09-22 18:18:20.54258	2023-09-22 18:18:21.886807	f	\N	\N	\N
99	1	134	33	2023-09-22 18:18:20.542577	2023-09-22 18:18:21.952716	f	\N	\N	\N
98	1	135	45	2023-09-22 18:18:20.542574	2023-09-22 18:18:22.015983	f	\N	\N	\N
97	1	136	41	2023-09-22 18:18:20.54257	2023-09-22 18:18:22.07589	f	\N	\N	\N
95	1	138	41	2023-09-22 18:18:20.542564	2023-09-22 18:18:22.20616	f	\N	\N	\N
94	1	139	37	2023-09-22 18:18:20.542561	2023-09-22 18:18:22.265708	f	\N	\N	\N
93	1	140	39	2023-09-22 18:18:20.542551	2023-09-22 18:18:22.356251	f	\N	\N	\N
92	1	141	39	2023-09-22 18:18:20.54217	2023-09-22 18:18:22.49853	f	\N	\N	\N
91	1	142	21	2023-09-22 18:18:20.542167	2023-09-22 18:18:22.565591	f	\N	\N	\N
90	1	143	32	2023-09-22 18:18:20.542162	2023-09-22 18:18:22.624968	f	\N	\N	\N
89	1	144	32	2023-09-22 18:18:20.542159	2023-09-22 18:18:22.693471	f	\N	\N	\N
107	1	126	39	2023-09-22 18:18:20.542601	2023-09-22 18:18:28.349545	f	\N	\N	\N
177	1	56	0	2023-09-22 18:18:20.542812	2023-09-22 18:18:20.542813	f	\N	\N	\N
178	1	55	0	2023-09-22 18:18:20.542815	2023-09-22 18:18:20.542816	f	\N	\N	\N
179	1	54	0	2023-09-22 18:18:20.542818	2023-09-22 18:18:20.542819	f	\N	\N	\N
180	1	53	0	2023-09-22 18:18:20.542821	2023-09-22 18:18:20.542822	f	\N	\N	\N
181	1	52	0	2023-09-22 18:18:20.542824	2023-09-22 18:18:20.542825	f	\N	\N	\N
182	1	51	0	2023-09-22 18:18:20.542827	2023-09-22 18:18:20.542828	f	\N	\N	\N
183	1	50	0	2023-09-22 18:18:20.54283	2023-09-22 18:18:20.542831	f	\N	\N	\N
184	1	49	0	2023-09-22 18:18:20.542833	2023-09-22 18:18:20.542834	f	\N	\N	\N
185	1	48	0	2023-09-22 18:18:20.542837	2023-09-22 18:18:20.542838	f	\N	\N	\N
186	1	47	0	2023-09-22 18:18:20.54284	2023-09-22 18:18:20.542841	f	\N	\N	\N
187	1	46	0	2023-09-22 18:18:20.542843	2023-09-22 18:18:20.542844	f	\N	\N	\N
188	1	45	0	2023-09-22 18:18:20.542846	2023-09-22 18:18:20.542847	f	\N	\N	\N
189	1	44	0	2023-09-22 18:18:20.542849	2023-09-22 18:18:20.54285	f	\N	\N	\N
190	1	43	0	2023-09-22 18:18:20.542852	2023-09-22 18:18:20.542853	f	\N	\N	\N
191	1	42	0	2023-09-22 18:18:20.542855	2023-09-22 18:18:20.542856	f	\N	\N	\N
192	1	41	0	2023-09-22 18:18:20.542858	2023-09-22 18:18:20.542859	f	\N	\N	\N
193	1	40	0	2023-09-22 18:18:20.542861	2023-09-22 18:18:20.542862	f	\N	\N	\N
194	1	39	0	2023-09-22 18:18:20.542864	2023-09-22 18:18:20.542865	f	\N	\N	\N
195	1	38	0	2023-09-22 18:18:20.542867	2023-09-22 18:18:20.542868	f	\N	\N	\N
196	1	37	0	2023-09-22 18:18:20.54287	2023-09-22 18:18:20.542871	f	\N	\N	\N
197	1	36	0	2023-09-22 18:18:20.542873	2023-09-22 18:18:20.542874	f	\N	\N	\N
198	1	35	0	2023-09-22 18:18:20.542876	2023-09-22 18:18:20.542877	f	\N	\N	\N
199	1	34	0	2023-09-22 18:18:20.542879	2023-09-22 18:18:20.54288	f	\N	\N	\N
200	1	33	0	2023-09-22 18:18:20.542882	2023-09-22 18:18:20.542883	f	\N	\N	\N
201	1	32	0	2023-09-22 18:18:20.542885	2023-09-22 18:18:20.542886	f	\N	\N	\N
202	1	31	0	2023-09-22 18:18:20.542888	2023-09-22 18:18:20.542889	f	\N	\N	\N
203	1	30	0	2023-09-22 18:18:20.542891	2023-09-22 18:18:20.542892	f	\N	\N	\N
204	1	29	0	2023-09-22 18:18:20.542894	2023-09-22 18:18:20.542895	f	\N	\N	\N
205	1	28	0	2023-09-22 18:18:20.542897	2023-09-22 18:18:20.542898	f	\N	\N	\N
206	1	27	0	2023-09-22 18:18:20.5429	2023-09-22 18:18:20.542901	f	\N	\N	\N
207	1	26	0	2023-09-22 18:18:20.542903	2023-09-22 18:18:20.542904	f	\N	\N	\N
208	1	25	0	2023-09-22 18:18:20.542906	2023-09-22 18:18:20.542907	f	\N	\N	\N
209	1	24	0	2023-09-22 18:18:20.542909	2023-09-22 18:18:20.54291	f	\N	\N	\N
210	1	23	0	2023-09-22 18:18:20.542912	2023-09-22 18:18:20.542913	f	\N	\N	\N
211	1	22	0	2023-09-22 18:18:20.542915	2023-09-22 18:18:20.542916	f	\N	\N	\N
212	1	21	0	2023-09-22 18:18:20.542918	2023-09-22 18:18:20.542919	f	\N	\N	\N
213	1	20	0	2023-09-22 18:18:20.542921	2023-09-22 18:18:20.542922	f	\N	\N	\N
214	1	19	0	2023-09-22 18:18:20.542924	2023-09-22 18:18:20.542925	f	\N	\N	\N
215	1	18	0	2023-09-22 18:18:20.542927	2023-09-22 18:18:20.542928	f	\N	\N	\N
216	1	17	0	2023-09-22 18:18:20.54293	2023-09-22 18:18:20.542931	f	\N	\N	\N
217	1	16	0	2023-09-22 18:18:20.542933	2023-09-22 18:18:20.542934	f	\N	\N	\N
218	1	15	0	2023-09-22 18:18:20.542936	2023-09-22 18:18:20.542937	f	\N	\N	\N
219	1	14	0	2023-09-22 18:18:20.542939	2023-09-22 18:18:20.54294	f	\N	\N	\N
220	1	13	0	2023-09-22 18:18:20.542942	2023-09-22 18:18:20.542943	f	\N	\N	\N
221	1	12	0	2023-09-22 18:18:20.542945	2023-09-22 18:18:20.542946	f	\N	\N	\N
222	1	11	0	2023-09-22 18:18:20.542948	2023-09-22 18:18:20.542949	f	\N	\N	\N
223	1	10	0	2023-09-22 18:18:20.542951	2023-09-22 18:18:20.542952	f	\N	\N	\N
224	1	9	0	2023-09-22 18:18:20.542954	2023-09-22 18:18:20.542955	f	\N	\N	\N
225	1	8	0	2023-09-22 18:18:20.542957	2023-09-22 18:18:20.542958	f	\N	\N	\N
226	1	7	0	2023-09-22 18:18:20.54296	2023-09-22 18:18:20.542961	f	\N	\N	\N
227	1	6	0	2023-09-22 18:18:20.542963	2023-09-22 18:18:20.542964	f	\N	\N	\N
228	1	5	0	2023-09-22 18:18:20.542966	2023-09-22 18:18:20.542967	f	\N	\N	\N
229	1	4	0	2023-09-22 18:18:20.542969	2023-09-22 18:18:20.54297	f	\N	\N	\N
230	1	3	0	2023-09-22 18:18:20.542972	2023-09-22 18:18:20.542973	f	\N	\N	\N
232	1	1	1	2023-09-22 18:18:20.542978	2023-09-22 18:18:20.600863	f	\N	\N	\N
231	1	2	1	2023-09-22 18:18:20.542975	2023-09-22 18:18:20.633744	f	\N	\N	\N
116	1	117	34	2023-09-22 18:18:20.542628	2023-09-22 18:18:20.952498	f	\N	\N	\N
96	1	137	37	2023-09-22 18:18:20.542567	2023-09-22 18:18:22.142546	f	\N	\N	\N
88	1	145	26	2023-09-22 18:18:20.542155	2023-09-22 18:18:22.761968	f	\N	\N	\N
69	1	164	26	2023-09-22 18:18:20.542082	2023-09-22 18:18:23.982097	f	\N	\N	\N
45	1	188	24	2023-09-22 18:18:20.541988	2023-09-22 18:18:25.42298	f	\N	\N	\N
22	1	211	22	2023-09-22 18:18:20.541903	2023-09-22 18:18:26.87442	f	\N	\N	\N
\.


--
-- Name: spree_stock_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_stock_items_id_seq', 232, true);


--
-- Data for Name: spree_stock_locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_stock_locations (id, name, created_at, updated_at, "default", address1, address2, city, state_id, state_name, country_id, zipcode, phone, active, backorderable_default, propagate_all_variants, admin_name) FROM stdin;
1	default	2023-09-22 18:09:27.963052	2023-09-22 18:18:20.533056	t	Example Street	\N	City	483	\N	224	12345	\N	t	f	f	\N
\.


--
-- Name: spree_stock_locations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_stock_locations_id_seq', 1, true);


--
-- Data for Name: spree_stock_movements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_stock_movements (id, stock_item_id, quantity, action, created_at, updated_at, originator_type, originator_id) FROM stdin;
1	116	34	\N	2023-09-22 18:18:20.917968	2023-09-22 18:18:20.917968	\N	\N
2	115	39	\N	2023-09-22 18:18:20.986741	2023-09-22 18:18:20.986741	\N	\N
3	114	44	\N	2023-09-22 18:18:21.049995	2023-09-22 18:18:21.049995	\N	\N
4	113	48	\N	2023-09-22 18:18:21.115774	2023-09-22 18:18:21.115774	\N	\N
5	112	37	\N	2023-09-22 18:18:21.178411	2023-09-22 18:18:21.178411	\N	\N
6	111	34	\N	2023-09-22 18:18:21.239092	2023-09-22 18:18:21.239092	\N	\N
7	110	36	\N	2023-09-22 18:18:21.309764	2023-09-22 18:18:21.309764	\N	\N
8	109	49	\N	2023-09-22 18:18:21.370752	2023-09-22 18:18:21.370752	\N	\N
9	108	48	\N	2023-09-22 18:18:21.430544	2023-09-22 18:18:21.430544	\N	\N
10	106	35	\N	2023-09-22 18:18:21.495988	2023-09-22 18:18:21.495988	\N	\N
11	105	31	\N	2023-09-22 18:18:21.55712	2023-09-22 18:18:21.55712	\N	\N
12	104	22	\N	2023-09-22 18:18:21.616116	2023-09-22 18:18:21.616116	\N	\N
13	103	36	\N	2023-09-22 18:18:21.677774	2023-09-22 18:18:21.677774	\N	\N
14	102	38	\N	2023-09-22 18:18:21.745334	2023-09-22 18:18:21.745334	\N	\N
15	101	29	\N	2023-09-22 18:18:21.807235	2023-09-22 18:18:21.807235	\N	\N
16	100	23	\N	2023-09-22 18:18:21.866048	2023-09-22 18:18:21.866048	\N	\N
17	99	33	\N	2023-09-22 18:18:21.932165	2023-09-22 18:18:21.932165	\N	\N
18	98	45	\N	2023-09-22 18:18:21.99581	2023-09-22 18:18:21.99581	\N	\N
19	97	41	\N	2023-09-22 18:18:22.056784	2023-09-22 18:18:22.056784	\N	\N
20	96	37	\N	2023-09-22 18:18:22.117181	2023-09-22 18:18:22.117181	\N	\N
21	95	41	\N	2023-09-22 18:18:22.186003	2023-09-22 18:18:22.186003	\N	\N
22	94	37	\N	2023-09-22 18:18:22.245334	2023-09-22 18:18:22.245334	\N	\N
23	93	39	\N	2023-09-22 18:18:22.305554	2023-09-22 18:18:22.305554	\N	\N
24	92	39	\N	2023-09-22 18:18:22.472905	2023-09-22 18:18:22.472905	\N	\N
25	91	21	\N	2023-09-22 18:18:22.545758	2023-09-22 18:18:22.545758	\N	\N
26	90	32	\N	2023-09-22 18:18:22.605185	2023-09-22 18:18:22.605185	\N	\N
27	89	32	\N	2023-09-22 18:18:22.673706	2023-09-22 18:18:22.673706	\N	\N
28	88	26	\N	2023-09-22 18:18:22.739845	2023-09-22 18:18:22.739845	\N	\N
29	87	41	\N	2023-09-22 18:18:22.804109	2023-09-22 18:18:22.804109	\N	\N
30	86	30	\N	2023-09-22 18:18:22.869605	2023-09-22 18:18:22.869605	\N	\N
31	85	49	\N	2023-09-22 18:18:22.933432	2023-09-22 18:18:22.933432	\N	\N
32	84	20	\N	2023-09-22 18:18:23.000772	2023-09-22 18:18:23.000772	\N	\N
33	83	31	\N	2023-09-22 18:18:23.061872	2023-09-22 18:18:23.061872	\N	\N
34	82	47	\N	2023-09-22 18:18:23.121403	2023-09-22 18:18:23.121403	\N	\N
35	81	50	\N	2023-09-22 18:18:23.190909	2023-09-22 18:18:23.190909	\N	\N
36	80	43	\N	2023-09-22 18:18:23.257205	2023-09-22 18:18:23.257205	\N	\N
37	79	46	\N	2023-09-22 18:18:23.316787	2023-09-22 18:18:23.316787	\N	\N
38	78	25	\N	2023-09-22 18:18:23.379402	2023-09-22 18:18:23.379402	\N	\N
39	77	39	\N	2023-09-22 18:18:23.445079	2023-09-22 18:18:23.445079	\N	\N
40	76	45	\N	2023-09-22 18:18:23.507401	2023-09-22 18:18:23.507401	\N	\N
41	75	40	\N	2023-09-22 18:18:23.568254	2023-09-22 18:18:23.568254	\N	\N
42	74	32	\N	2023-09-22 18:18:23.628804	2023-09-22 18:18:23.628804	\N	\N
43	73	37	\N	2023-09-22 18:18:23.699358	2023-09-22 18:18:23.699358	\N	\N
44	72	21	\N	2023-09-22 18:18:23.761937	2023-09-22 18:18:23.761937	\N	\N
45	71	34	\N	2023-09-22 18:18:23.824319	2023-09-22 18:18:23.824319	\N	\N
46	70	26	\N	2023-09-22 18:18:23.890071	2023-09-22 18:18:23.890071	\N	\N
47	69	26	\N	2023-09-22 18:18:23.958684	2023-09-22 18:18:23.958684	\N	\N
48	68	46	\N	2023-09-22 18:18:24.0277	2023-09-22 18:18:24.0277	\N	\N
49	67	31	\N	2023-09-22 18:18:24.090569	2023-09-22 18:18:24.090569	\N	\N
50	66	36	\N	2023-09-22 18:18:24.156506	2023-09-22 18:18:24.156506	\N	\N
51	65	24	\N	2023-09-22 18:18:24.217304	2023-09-22 18:18:24.217304	\N	\N
52	64	34	\N	2023-09-22 18:18:24.272967	2023-09-22 18:18:24.272967	\N	\N
53	63	47	\N	2023-09-22 18:18:24.33864	2023-09-22 18:18:24.33864	\N	\N
54	62	21	\N	2023-09-22 18:18:24.408225	2023-09-22 18:18:24.408225	\N	\N
55	61	36	\N	2023-09-22 18:18:24.469376	2023-09-22 18:18:24.469376	\N	\N
56	60	49	\N	2023-09-22 18:18:24.527081	2023-09-22 18:18:24.527081	\N	\N
57	59	27	\N	2023-09-22 18:18:24.594681	2023-09-22 18:18:24.594681	\N	\N
58	58	39	\N	2023-09-22 18:18:24.660646	2023-09-22 18:18:24.660646	\N	\N
59	57	29	\N	2023-09-22 18:18:24.716755	2023-09-22 18:18:24.716755	\N	\N
60	55	50	\N	2023-09-22 18:18:24.776045	2023-09-22 18:18:24.776045	\N	\N
61	54	42	\N	2023-09-22 18:18:24.847908	2023-09-22 18:18:24.847908	\N	\N
62	53	25	\N	2023-09-22 18:18:24.909869	2023-09-22 18:18:24.909869	\N	\N
63	52	31	\N	2023-09-22 18:18:24.969225	2023-09-22 18:18:24.969225	\N	\N
64	51	22	\N	2023-09-22 18:18:25.029961	2023-09-22 18:18:25.029961	\N	\N
65	50	32	\N	2023-09-22 18:18:25.098178	2023-09-22 18:18:25.098178	\N	\N
66	49	44	\N	2023-09-22 18:18:25.160153	2023-09-22 18:18:25.160153	\N	\N
67	48	34	\N	2023-09-22 18:18:25.217142	2023-09-22 18:18:25.217142	\N	\N
68	47	46	\N	2023-09-22 18:18:25.281424	2023-09-22 18:18:25.281424	\N	\N
69	46	45	\N	2023-09-22 18:18:25.343755	2023-09-22 18:18:25.343755	\N	\N
70	45	24	\N	2023-09-22 18:18:25.402273	2023-09-22 18:18:25.402273	\N	\N
71	44	23	\N	2023-09-22 18:18:25.464431	2023-09-22 18:18:25.464431	\N	\N
72	43	50	\N	2023-09-22 18:18:25.533973	2023-09-22 18:18:25.533973	\N	\N
73	42	37	\N	2023-09-22 18:18:25.598818	2023-09-22 18:18:25.598818	\N	\N
74	41	21	\N	2023-09-22 18:18:25.659305	2023-09-22 18:18:25.659305	\N	\N
75	40	43	\N	2023-09-22 18:18:25.721018	2023-09-22 18:18:25.721018	\N	\N
76	39	25	\N	2023-09-22 18:18:25.787563	2023-09-22 18:18:25.787563	\N	\N
77	38	50	\N	2023-09-22 18:18:25.846714	2023-09-22 18:18:25.846714	\N	\N
78	37	31	\N	2023-09-22 18:18:25.909697	2023-09-22 18:18:25.909697	\N	\N
79	36	39	\N	2023-09-22 18:18:25.972937	2023-09-22 18:18:25.972937	\N	\N
80	35	46	\N	2023-09-22 18:18:26.039353	2023-09-22 18:18:26.039353	\N	\N
81	34	23	\N	2023-09-22 18:18:26.100513	2023-09-22 18:18:26.100513	\N	\N
82	33	43	\N	2023-09-22 18:18:26.167684	2023-09-22 18:18:26.167684	\N	\N
83	32	34	\N	2023-09-22 18:18:26.230458	2023-09-22 18:18:26.230458	\N	\N
84	31	44	\N	2023-09-22 18:18:26.289777	2023-09-22 18:18:26.289777	\N	\N
85	30	21	\N	2023-09-22 18:18:26.347549	2023-09-22 18:18:26.347549	\N	\N
86	29	37	\N	2023-09-22 18:18:26.410985	2023-09-22 18:18:26.410985	\N	\N
87	28	32	\N	2023-09-22 18:18:26.476873	2023-09-22 18:18:26.476873	\N	\N
88	27	39	\N	2023-09-22 18:18:26.539561	2023-09-22 18:18:26.539561	\N	\N
89	26	21	\N	2023-09-22 18:18:26.599776	2023-09-22 18:18:26.599776	\N	\N
90	25	27	\N	2023-09-22 18:18:26.665681	2023-09-22 18:18:26.665681	\N	\N
91	24	26	\N	2023-09-22 18:18:26.727051	2023-09-22 18:18:26.727051	\N	\N
92	23	43	\N	2023-09-22 18:18:26.788614	2023-09-22 18:18:26.788614	\N	\N
93	22	22	\N	2023-09-22 18:18:26.852142	2023-09-22 18:18:26.852142	\N	\N
94	21	30	\N	2023-09-22 18:18:26.920085	2023-09-22 18:18:26.920085	\N	\N
95	20	21	\N	2023-09-22 18:18:26.984924	2023-09-22 18:18:26.984924	\N	\N
96	19	22	\N	2023-09-22 18:18:27.047287	2023-09-22 18:18:27.047287	\N	\N
97	18	50	\N	2023-09-22 18:18:27.114002	2023-09-22 18:18:27.114002	\N	\N
98	17	33	\N	2023-09-22 18:18:27.176228	2023-09-22 18:18:27.176228	\N	\N
99	16	43	\N	2023-09-22 18:18:27.241566	2023-09-22 18:18:27.241566	\N	\N
100	15	42	\N	2023-09-22 18:18:27.303706	2023-09-22 18:18:27.303706	\N	\N
101	14	41	\N	2023-09-22 18:18:27.368263	2023-09-22 18:18:27.368263	\N	\N
102	13	48	\N	2023-09-22 18:18:27.433414	2023-09-22 18:18:27.433414	\N	\N
103	12	37	\N	2023-09-22 18:18:27.492854	2023-09-22 18:18:27.492854	\N	\N
104	11	50	\N	2023-09-22 18:18:27.563141	2023-09-22 18:18:27.563141	\N	\N
105	10	49	\N	2023-09-22 18:18:27.63229	2023-09-22 18:18:27.63229	\N	\N
106	9	48	\N	2023-09-22 18:18:27.694858	2023-09-22 18:18:27.694858	\N	\N
107	8	41	\N	2023-09-22 18:18:27.755595	2023-09-22 18:18:27.755595	\N	\N
108	7	32	\N	2023-09-22 18:18:27.825328	2023-09-22 18:18:27.825328	\N	\N
109	1	31	\N	2023-09-22 18:18:27.887121	2023-09-22 18:18:27.887121	\N	\N
110	2	47	\N	2023-09-22 18:18:27.948869	2023-09-22 18:18:27.948869	\N	\N
111	3	23	\N	2023-09-22 18:18:28.00831	2023-09-22 18:18:28.00831	\N	\N
112	4	29	\N	2023-09-22 18:18:28.074424	2023-09-22 18:18:28.074424	\N	\N
113	5	28	\N	2023-09-22 18:18:28.140661	2023-09-22 18:18:28.140661	\N	\N
114	6	50	\N	2023-09-22 18:18:28.200609	2023-09-22 18:18:28.200609	\N	\N
115	56	28	\N	2023-09-22 18:18:28.268011	2023-09-22 18:18:28.268011	\N	\N
116	107	39	\N	2023-09-22 18:18:28.329745	2023-09-22 18:18:28.329745	\N	\N
\.


--
-- Name: spree_stock_movements_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_stock_movements_id_seq', 116, true);


--
-- Data for Name: spree_stock_transfers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_stock_transfers (id, type, reference, source_location_id, destination_location_id, created_at, updated_at, number, public_metadata, private_metadata) FROM stdin;
\.


--
-- Name: spree_stock_transfers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_stock_transfers_id_seq', 1, false);


--
-- Data for Name: spree_store_credit_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_store_credit_categories (id, name, created_at, updated_at) FROM stdin;
1	Default	2023-09-22 18:09:27.16026	2023-09-22 18:09:27.16026
2	Non-expiring	2023-09-22 18:09:27.166836	2023-09-22 18:09:27.166836
3	Expiring	2023-09-22 18:09:27.175652	2023-09-22 18:09:27.175652
\.


--
-- Name: spree_store_credit_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_store_credit_categories_id_seq', 3, true);


--
-- Data for Name: spree_store_credit_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_store_credit_events (id, store_credit_id, action, amount, authorization_code, user_total_amount, originator_id, originator_type, deleted_at, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_store_credit_events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_store_credit_events_id_seq', 1, false);


--
-- Data for Name: spree_store_credit_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_store_credit_types (id, name, priority, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_store_credit_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_store_credit_types_id_seq', 1, false);


--
-- Data for Name: spree_store_credits; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_store_credits (id, user_id, category_id, created_by_id, amount, amount_used, memo, deleted_at, currency, amount_authorized, originator_id, originator_type, type_id, created_at, updated_at, store_id, public_metadata, private_metadata) FROM stdin;
\.


--
-- Name: spree_store_credits_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_store_credits_id_seq', 1, false);


--
-- Data for Name: spree_store_translations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_store_translations (id, name, meta_description, meta_keywords, seo_title, facebook, twitter, instagram, customer_support_email, description, address, contact_phone, new_order_notifications_email, locale, spree_store_id, created_at, updated_at, deleted_at) FROM stdin;
1	Spree Demo Site	This is the new Spree UX DEMO | OVERVIEW: http://bit.ly/new-spree-ux | DOCS: http://bit.ly/spree-ux-customization-docs | CONTACT: https://spreecommerce.org/contact/	\N	Spree Commerce Demo Shop	spreecommerce	spreecommerce	spreecommerce	support@example.com	\N	\N	\N	\N	en	1	2023-09-22 18:09:27.936771	2023-09-22 18:09:27.936771	\N
2	EU Store	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	en	2	2023-09-22 18:17:13.019317	2023-09-22 18:17:13.019317	\N
3	UK Store	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	en	3	2023-09-22 18:17:13.031201	2023-09-22 18:17:13.031201	\N
\.


--
-- Name: spree_store_translations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_store_translations_id_seq', 3, true);


--
-- Data for Name: spree_stores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_stores (id, name, url, meta_description, meta_keywords, seo_title, mail_from_address, default_currency, code, "default", created_at, updated_at, supported_currencies, facebook, twitter, instagram, default_locale, customer_support_email, default_country_id, description, address, contact_phone, new_order_notifications_email, checkout_zone_id, seo_robots, supported_locales, deleted_at, settings) FROM stdin;
1	\N	localhost:4000	\N	\N	\N	no-reply@example.com	USD	spree	t	2023-09-22 18:09:27.93476	2023-09-22 18:18:35.612404	CAD,USD	\N	\N	\N	en	\N	224	\N	\N	\N	\N	3	\N	en,fr	\N	{"limit_digital_download_days": true, "limit_digital_download_count": true, "digital_asset_authorized_days": 7, "digital_asset_link_expire_time": 300, "digital_asset_authorized_clicks": 5}
3	\N	uk.lvh.me:4000	\N	\N	\N	ukstore@example.com	GBP	ukstore	f	2023-09-22 18:17:13.029917	2023-09-22 18:18:43.628918	GBP	\N	\N	\N	en	\N	73	\N	\N	\N	\N	2	\N	en	\N	{"limit_digital_download_days": true, "limit_digital_download_count": true, "digital_asset_authorized_days": 7, "digital_asset_link_expire_time": 300, "digital_asset_authorized_clicks": 5}
2	\N	eu.lvh.me:4000	\N	\N	\N	eustore@example.com	EUR	eustore	f	2023-09-22 18:17:13.0178	2023-09-22 18:18:41.653049	EUR	\N	\N	\N	de	\N	54	\N	\N	\N	\N	1	\N	de,fr,es	\N	{"limit_digital_download_days": true, "limit_digital_download_count": true, "digital_asset_authorized_days": 7, "digital_asset_link_expire_time": 300, "digital_asset_authorized_clicks": 5}
\.


--
-- Name: spree_stores_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_stores_id_seq', 3, true);


--
-- Data for Name: spree_tax_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_tax_categories (id, name, description, is_default, deleted_at, created_at, updated_at, tax_code) FROM stdin;
1	Clothing	\N	f	\N	2023-09-22 18:17:13.607673	2023-09-22 18:17:13.607673	\N
\.


--
-- Name: spree_tax_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_tax_categories_id_seq', 1, true);


--
-- Data for Name: spree_tax_rates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_tax_rates (id, amount, zone_id, tax_category_id, included_in_price, created_at, updated_at, name, show_rate_in_label, deleted_at, public_metadata, private_metadata) FROM stdin;
1	0.10000	7	1	f	2023-09-22 18:17:13.639366	2023-09-22 18:17:13.639366	California	t	\N	\N	\N
\.


--
-- Name: spree_tax_rates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_tax_rates_id_seq', 1, true);


--
-- Data for Name: spree_taxon_translations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_taxon_translations (id, name, description, locale, spree_taxon_id, created_at, updated_at, meta_title, meta_description, meta_keywords, permalink) FROM stdin;
1	Categories	\N	en	1	2023-09-22 18:17:13.909967	2023-09-22 18:17:13.909967	\N	\N	\N	categories
2	Men	\N	en	2	2023-09-22 18:17:14.961135	2023-09-22 18:17:14.961135	\N	\N	\N	categories/men
3	Women	\N	en	3	2023-09-22 18:17:15.110348	2023-09-22 18:17:15.110348	\N	\N	\N	categories/women
4	Sportswear	\N	en	4	2023-09-22 18:17:15.359126	2023-09-22 18:17:15.359126	\N	\N	\N	categories/sportswear
5	Shirts	\N	en	5	2023-09-22 18:17:15.489317	2023-09-22 18:17:15.489317	\N	\N	\N	categories/men/shirts
6	T-shirts	\N	en	6	2023-09-22 18:17:15.545539	2023-09-22 18:17:15.545539	\N	\N	\N	categories/men/t-shirts
7	Sweaters	\N	en	7	2023-09-22 18:17:15.612267	2023-09-22 18:17:15.612267	\N	\N	\N	categories/men/sweaters
8	Jackets and Coats	\N	en	8	2023-09-22 18:17:15.677106	2023-09-22 18:17:15.677106	\N	\N	\N	categories/men/jackets-and-coats
9	Skirts	\N	en	9	2023-09-22 18:17:15.742223	2023-09-22 18:17:15.742223	\N	\N	\N	categories/women/skirts
10	Dresses	\N	en	10	2023-09-22 18:17:15.807104	2023-09-22 18:17:15.807104	\N	\N	\N	categories/women/dresses
11	Shirts and Blouses	\N	en	11	2023-09-22 18:17:15.867253	2023-09-22 18:17:15.867253	\N	\N	\N	categories/women/shirts-and-blouses
12	Sweaters	\N	en	12	2023-09-22 18:17:15.931524	2023-09-22 18:17:15.931524	\N	\N	\N	categories/women/sweaters
13	Tops and T-shirts	\N	en	13	2023-09-22 18:17:15.995267	2023-09-22 18:17:15.995267	\N	\N	\N	categories/women/tops-and-t-shirts
14	Jackets and Coats	\N	en	14	2023-09-22 18:17:16.059858	2023-09-22 18:17:16.059858	\N	\N	\N	categories/women/jackets-and-coats
15	Tops	\N	en	15	2023-09-22 18:17:16.122998	2023-09-22 18:17:16.122998	\N	\N	\N	categories/sportswear/tops
16	Sweatshirts	\N	en	16	2023-09-22 18:17:16.18964	2023-09-22 18:17:16.18964	\N	\N	\N	categories/sportswear/sweatshirts
17	Pants	\N	en	17	2023-09-22 18:17:16.248927	2023-09-22 18:17:16.248927	\N	\N	\N	categories/sportswear/pants
18	New	\N	en	18	2023-09-22 18:17:16.303555	2023-09-22 18:17:16.303555	\N	\N	\N	categories/new
19	Bestsellers	\N	en	19	2023-09-22 18:17:16.360163	2023-09-22 18:17:16.360163	\N	\N	\N	categories/bestsellers
20	Trending	\N	en	20	2023-09-22 18:17:16.417267	2023-09-22 18:17:16.417267	\N	\N	\N	categories/trending
21	Streetstyle	\N	en	21	2023-09-22 18:17:16.480449	2023-09-22 18:17:16.480449	\N	\N	\N	categories/streetstyle
22	Summer Sale	\N	en	22	2023-09-22 18:17:16.537115	2023-09-22 18:17:16.537115	\N	\N	\N	categories/summer-sale
23	New Collection	\N	en	23	2023-09-22 18:17:16.599695	2023-09-22 18:17:16.599695	\N	\N	\N	categories/new-collection
24	Summer 2023	\N	en	24	2023-09-22 18:17:16.661069	2023-09-22 18:17:16.661069	\N	\N	\N	categories/new-collection/summer-2023
25	Special Offers	\N	en	25	2023-09-22 18:17:16.721145	2023-09-22 18:17:16.721145	\N	\N	\N	categories/special-offers
26	30% Off	\N	en	26	2023-09-22 18:17:16.777535	2023-09-22 18:17:16.777535	\N	\N	\N	categories/special-offers/30-percent-off
\.


--
-- Name: spree_taxon_translations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_taxon_translations_id_seq', 26, true);


--
-- Data for Name: spree_taxonomies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_taxonomies (id, name, created_at, updated_at, "position", store_id, public_metadata, private_metadata) FROM stdin;
1	\N	2023-09-22 18:17:13.714086	2023-09-22 18:18:28.371347	1	1	\N	\N
\.


--
-- Name: spree_taxonomies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_taxonomies_id_seq', 1, true);


--
-- Data for Name: spree_taxonomy_translations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_taxonomy_translations (id, name, locale, spree_taxonomy_id, created_at, updated_at) FROM stdin;
1	Categories	en	1	2023-09-22 18:17:13.716916	2023-09-22 18:17:13.716916
\.


--
-- Name: spree_taxonomy_translations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_taxonomy_translations_id_seq', 1, true);


--
-- Data for Name: spree_taxons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_taxons (id, parent_id, "position", name, permalink, taxonomy_id, lft, rgt, description, created_at, updated_at, meta_title, meta_description, meta_keywords, depth, hide_from_nav, public_metadata, private_metadata) FROM stdin;
17	4	0	\N	\N	1	31	32	\N	2023-09-22 18:17:16.242834	2023-09-22 18:18:28.247238	\N	\N	\N	2	f	\N	\N
21	1	0	\N	\N	1	40	41	\N	2023-09-22 18:17:16.475407	2023-09-22 18:18:28.311838	\N	\N	\N	1	f	\N	\N
5	2	0	\N	\N	1	3	4	\N	2023-09-22 18:17:15.482947	2023-09-22 18:18:28.370228	\N	\N	\N	2	f	\N	\N
13	3	0	\N	\N	1	21	22	\N	2023-09-22 18:17:15.989247	2023-09-22 18:18:26.210727	\N	\N	\N	2	f	\N	\N
11	3	0	\N	\N	1	17	18	\N	2023-09-22 18:17:15.862321	2023-09-22 18:18:28.311838	\N	\N	\N	2	f	\N	\N
6	2	0	\N	\N	1	5	6	\N	2023-09-22 18:17:15.539884	2023-09-22 18:18:22.037906	\N	\N	\N	2	f	\N	\N
15	4	0	\N	\N	1	27	28	\N	2023-09-22 18:17:16.116883	2023-09-22 18:18:27.472856	\N	\N	\N	2	f	\N	\N
4	1	0	\N	\N	1	26	33	\N	2023-09-22 18:17:15.350022	2023-09-22 18:18:28.247238	\N	\N	\N	1	f	\N	\N
8	2	0	\N	\N	1	9	10	\N	2023-09-22 18:17:15.670983	2023-09-22 18:18:23.169623	\N	\N	\N	2	f	\N	\N
12	3	0	\N	\N	1	19	20	\N	2023-09-22 18:17:15.925726	2023-09-22 18:18:25.639408	\N	\N	\N	2	f	\N	\N
9	3	0	\N	\N	1	13	14	\N	2023-09-22 18:17:15.736893	2023-09-22 18:18:23.805827	\N	\N	\N	2	f	\N	\N
14	3	0	\N	\N	1	23	24	\N	2023-09-22 18:17:16.054748	2023-09-22 18:18:26.966543	\N	\N	\N	2	f	\N	\N
10	3	0	\N	\N	1	15	16	\N	2023-09-22 18:17:15.80166	2023-09-22 18:18:24.569718	\N	\N	\N	2	f	\N	\N
7	2	0	\N	\N	1	7	8	\N	2023-09-22 18:17:15.606681	2023-09-22 18:18:22.647017	\N	\N	\N	2	f	\N	\N
16	4	0	\N	\N	1	29	30	\N	2023-09-22 18:17:16.18191	2023-09-22 18:18:27.804898	\N	\N	\N	2	f	\N	\N
22	1	0	\N	\N	1	42	43	\N	2023-09-22 18:17:16.532371	2023-09-22 18:18:28.247238	\N	\N	\N	1	f	\N	\N
3	1	0	\N	\N	1	12	25	\N	2023-09-22 18:17:15.099592	2023-09-22 18:18:28.311838	\N	\N	\N	1	f	\N	\N
26	25	0	\N	\N	1	49	50	\N	2023-09-22 18:17:16.772151	2023-09-22 18:18:28.311838	\N	\N	\N	2	f	\N	\N
25	1	0	\N	\N	1	48	51	\N	2023-09-22 18:17:16.716531	2023-09-22 18:18:28.311838	\N	\N	\N	1	f	\N	\N
24	23	0	\N	\N	1	45	46	\N	2023-09-22 18:17:16.655302	2023-09-22 18:18:28.370228	\N	\N	\N	2	f	\N	\N
23	1	0	\N	\N	1	44	47	\N	2023-09-22 18:17:16.594142	2023-09-22 18:18:28.370228	\N	\N	\N	1	f	\N	\N
1	\N	0	\N	\N	1	1	52	\N	2023-09-22 18:17:13.90521	2023-09-22 18:18:28.370228	\N	\N	\N	0	f	\N	\N
2	1	0	\N	\N	1	2	11	\N	2023-09-22 18:17:14.952737	2023-09-22 18:18:28.370228	\N	\N	\N	1	f	\N	\N
20	1	0	\N	\N	1	38	39	\N	2023-09-22 18:17:16.411775	2023-09-22 18:18:28.119882	\N	\N	\N	1	f	\N	\N
19	1	0	\N	\N	1	36	37	\N	2023-09-22 18:17:16.354373	2023-09-22 18:18:28.181697	\N	\N	\N	1	f	\N	\N
18	1	0	\N	\N	1	34	35	\N	2023-09-22 18:17:16.298994	2023-09-22 18:18:28.181697	\N	\N	\N	1	f	\N	\N
\.


--
-- Name: spree_taxons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_taxons_id_seq', 26, true);


--
-- Data for Name: spree_trackers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_trackers (id, analytics_id, active, created_at, updated_at, engine) FROM stdin;
\.


--
-- Name: spree_trackers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_trackers_id_seq', 1, false);


--
-- Data for Name: spree_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_users (id, encrypted_password, password_salt, email, remember_token, persistence_token, reset_password_token, perishable_token, sign_in_count, failed_attempts, last_request_at, current_sign_in_at, last_sign_in_at, current_sign_in_ip, last_sign_in_ip, login, ship_address_id, bill_address_id, authentication_token, unlock_token, locked_at, reset_password_sent_at, created_at, updated_at, public_metadata, private_metadata, first_name, last_name, selected_locale, spree_api_key, remember_created_at, deleted_at, confirmation_token, confirmed_at, confirmation_sent_at) FROM stdin;
1	e76690c575308af87ce0b548bad49c1fa645fd670ec64e64df9e3cb7bafec2867fef398ba07e5be3b2feb0630da3c5a0e0ee645442864b76fedb38c1b765bc56	-g_UXS3U-zXmL88dnfBD	spree@example.com	\N	\N	\N	\N	0	0	\N	\N	\N	\N	\N	spree@example.com	\N	\N	\N	\N	\N	\N	2023-09-22 18:09:49.09738	2023-09-22 18:09:49.122303	\N	\N	\N	\N	\N	14604e1218afcff6ebdedfd7e3da9aac1e69148c9df2b1ef	\N	\N	\N	\N	\N
\.


--
-- Name: spree_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_users_id_seq', 1, true);


--
-- Data for Name: spree_variants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_variants (id, sku, weight, height, width, depth, deleted_at, is_master, product_id, cost_price, "position", cost_currency, track_inventory, tax_category_id, updated_at, discontinue_on, created_at, public_metadata, private_metadata, barcode) FROM stdin;
133	T-shirts_v-neckt-shirt_45.99_grey_xs	0.00	\N	\N	\N	\N	f	17	45.99	2	USD	t	1	2023-09-22 18:18:21.8916	\N	2023-09-22 18:18:12.656366	\N	\N	\N
142	Sweaters_zippedhighnecksweater_96.99_green_xs	0.00	\N	\N	\N	\N	f	26	96.99	2	USD	t	1	2023-09-22 18:18:22.571359	\N	2023-09-22 18:18:13.338864	\N	\N	\N
180	ShirtsandBlouses_blousewithwideflouncedsleeve_27.99_pink_xs	0.00	\N	\N	\N	\N	f	64	27.99	2	USD	t	1	2023-09-22 18:18:24.935061	\N	2023-09-22 18:18:16.762352	\N	\N	\N
126	Shirts_linenshirt_87.99_light_blue_xs	0.00	\N	\N	\N	\N	f	10	87.99	2	USD	t	1	2023-09-22 18:18:28.354421	\N	2023-09-22 18:18:12.139903	\N	\N	\N
177	ShirtsandBlouses_printedwrappedblouse_25.99_white_xs	0.00	\N	\N	\N	\N	f	61	25.99	2	USD	t	1	2023-09-22 18:18:28.294814	\N	2023-09-22 18:18:16.55702	\N	\N	\N
227	Pants_shortpants_66.99_black_xs	0.00	\N	\N	\N	\N	f	111	66.99	2	USD	t	1	2023-09-22 18:18:28.226511	\N	2023-09-22 18:18:20.116684	\N	\N	\N
187	Sweaters_oversizedknittedsweater_94.99_red_xs	0.00	\N	\N	\N	\N	f	71	94.99	2	USD	t	1	2023-09-22 18:18:25.368651	\N	2023-09-22 18:18:17.288231	\N	\N	\N
188	Sweaters_oversizedsweatshirt_19.99_brown_xs	0.00	\N	\N	\N	\N	f	72	19.99	2	USD	t	1	2023-09-22 18:18:25.428328	\N	2023-09-22 18:18:17.354346	\N	\N	\N
189	Sweaters_knittedhighnecksweater_82.99_blue_xs	0.00	\N	\N	\N	\N	f	73	82.99	2	USD	t	1	2023-09-22 18:18:25.492289	\N	2023-09-22 18:18:17.415135	\N	\N	\N
190	Sweaters_knittedv-necksweater_29.99_blue_xs	0.00	\N	\N	\N	\N	f	74	29.99	2	USD	t	1	2023-09-22 18:18:25.562368	\N	2023-09-22 18:18:17.50299	\N	\N	\N
229	Pants_pants_49.99_black_xs	0.00	\N	\N	\N	\N	f	113	49.99	2	USD	t	1	2023-09-22 18:18:28.101144	\N	2023-09-22 18:18:20.253807	\N	\N	\N
228	Pants_printedpantswithholes_46.99_black_xs	0.00	\N	\N	\N	\N	f	112	46.99	2	USD	t	1	2023-09-22 18:18:28.16616	\N	2023-09-22 18:18:20.180495	\N	\N	\N
191	Sweaters_croppedfittedsweater_42.99_red_xs	0.00	\N	\N	\N	\N	f	75	42.99	2	USD	t	1	2023-09-22 18:18:25.6251	\N	2023-09-22 18:18:17.599745	\N	\N	\N
192	TopsandT-shirts_croptopwithtie_21.99_red_xs	0.00	\N	\N	\N	\N	f	76	21.99	2	USD	t	1	2023-09-22 18:18:25.684559	\N	2023-09-22 18:18:17.672053	\N	\N	\N
193	TopsandT-shirts_printedt-shirt_69.99_white_xs	0.00	\N	\N	\N	\N	f	77	69.99	2	USD	t	1	2023-09-22 18:18:25.751298	\N	2023-09-22 18:18:17.738706	\N	\N	\N
194	TopsandT-shirts_scrappytop_22.99_black_xs	0.00	\N	\N	\N	\N	f	78	22.99	2	USD	t	1	2023-09-22 18:18:25.812919	\N	2023-09-22 18:18:17.812751	\N	\N	\N
195	TopsandT-shirts_pleatedsleevet-shirt_38.99_beige_xs	0.00	\N	\N	\N	\N	f	79	38.99	2	USD	t	1	2023-09-22 18:18:25.870692	\N	2023-09-22 18:18:17.875057	\N	\N	\N
196	TopsandT-shirts_scrappycroptopwithtie_69.99_grey_xs	0.00	\N	\N	\N	\N	f	80	69.99	2	USD	t	1	2023-09-22 18:18:25.936415	\N	2023-09-22 18:18:17.952263	\N	\N	\N
197	TopsandT-shirts_croptop_16.99_black_xs	0.00	\N	\N	\N	\N	f	81	16.99	2	USD	t	1	2023-09-22 18:18:26.001103	\N	2023-09-22 18:18:18.021843	\N	\N	\N
198	TopsandT-shirts_looset-shirtwithpocketimitation_86.99_white_xs	0.00	\N	\N	\N	\N	f	82	86.99	2	USD	t	1	2023-09-22 18:18:26.065172	\N	2023-09-22 18:18:18.087626	\N	\N	\N
199	TopsandT-shirts_sleevelessloosetop_49.99_white_xs	0.00	\N	\N	\N	\N	f	83	49.99	2	USD	t	1	2023-09-22 18:18:26.126021	\N	2023-09-22 18:18:18.14876	\N	\N	\N
200	TopsandT-shirts_basiclooset-shirt_45.99_green_xs	0.00	\N	\N	\N	\N	f	84	45.99	2	USD	t	1	2023-09-22 18:18:26.193315	\N	2023-09-22 18:18:18.215409	\N	\N	\N
201	JacketsandCoats_coatwithpockets_15.99_pink_xs	0.00	\N	\N	\N	\N	f	85	15.99	2	USD	t	1	2023-09-22 18:18:26.256126	\N	2023-09-22 18:18:18.345869	\N	\N	\N
202	JacketsandCoats_longwool-blendcoatwithbelt_92.99_dark_blue_xs	0.00	\N	\N	\N	\N	f	86	92.99	2	USD	t	1	2023-09-22 18:18:26.313551	\N	2023-09-22 18:18:18.424962	\N	\N	\N
203	JacketsandCoats_asymmetriccoat_38.99_white_xs	0.00	\N	\N	\N	\N	f	87	38.99	2	USD	t	1	2023-09-22 18:18:26.373991	\N	2023-09-22 18:18:18.504621	\N	\N	\N
204	JacketsandCoats_longcoatwithbelt_40.99_beige_xs	0.00	\N	\N	\N	\N	f	88	40.99	2	USD	t	1	2023-09-22 18:18:26.441045	\N	2023-09-22 18:18:18.564	\N	\N	\N
205	JacketsandCoats_downjacket_75.99_white_xs	0.00	\N	\N	\N	\N	f	89	75.99	2	USD	t	1	2023-09-22 18:18:26.502932	\N	2023-09-22 18:18:18.62568	\N	\N	\N
206	JacketsandCoats_zippedjacket_42.99_blue_xs	0.00	\N	\N	\N	\N	f	90	42.99	2	USD	t	1	2023-09-22 18:18:26.563965	\N	2023-09-22 18:18:18.693109	\N	\N	\N
207	JacketsandCoats_loose-fittedjacket_10.99_light_blue_xs	0.00	\N	\N	\N	\N	f	91	10.99	2	USD	t	1	2023-09-22 18:18:26.626654	\N	2023-09-22 18:18:18.756914	\N	\N	\N
208	JacketsandCoats_double-breastedjacket_70.99_white_xs	0.00	\N	\N	\N	\N	f	92	70.99	2	USD	t	1	2023-09-22 18:18:26.691549	\N	2023-09-22 18:18:18.815504	\N	\N	\N
209	JacketsandCoats_leatherbikerjacket_77.99_black_xs	0.00	\N	\N	\N	\N	f	93	77.99	2	USD	t	1	2023-09-22 18:18:26.752908	\N	2023-09-22 18:18:18.878113	\N	\N	\N
210	JacketsandCoats_wool-blendcoatwithbelt_30.99_burgundy_xs	0.00	\N	\N	\N	\N	f	94	30.99	2	USD	t	1	2023-09-22 18:18:26.813926	\N	2023-09-22 18:18:18.943619	\N	\N	\N
211	JacketsandCoats_denimhoodedjacket_51.99_blue_xs	0.00	\N	\N	\N	\N	f	95	51.99	2	USD	t	1	2023-09-22 18:18:26.880941	\N	2023-09-22 18:18:19.01415	\N	\N	\N
212	JacketsandCoats_bomberjacket_26.99_khaki_xs	0.00	\N	\N	\N	\N	f	96	26.99	2	USD	t	1	2023-09-22 18:18:26.947695	\N	2023-09-22 18:18:19.07355	\N	\N	\N
213	Tops_sportsbralowsupport_19.99_grey_xs	0.00	\N	\N	\N	\N	f	97	19.99	2	USD	t	1	2023-09-22 18:18:27.009293	\N	2023-09-22 18:18:19.146655	\N	\N	\N
214	Tops_longsleevesyogacroptop_85.99_mint_xs	0.00	\N	\N	\N	\N	f	98	85.99	2	USD	t	1	2023-09-22 18:18:27.074188	\N	2023-09-22 18:18:19.2164	\N	\N	\N
215	Tops_oversizet-shirtwrappedonback_60.99_pink_xs	0.00	\N	\N	\N	\N	f	99	60.99	2	USD	t	1	2023-09-22 18:18:27.141677	\N	2023-09-22 18:18:19.292825	\N	\N	\N
216	Tops_longsleevescroptop_99.99_black_xs	0.00	\N	\N	\N	\N	f	100	99.99	2	USD	t	1	2023-09-22 18:18:27.202117	\N	2023-09-22 18:18:19.361334	\N	\N	\N
217	Tops_lacedcroptop_95.99_black_xs	0.00	\N	\N	\N	\N	f	101	95.99	2	USD	t	1	2023-09-22 18:18:27.266324	\N	2023-09-22 18:18:19.423284	\N	\N	\N
218	Tops_sportsbramediumsupport_29.99_black_xs	0.00	\N	\N	\N	\N	f	102	29.99	2	USD	t	1	2023-09-22 18:18:27.331066	\N	2023-09-22 18:18:19.482052	\N	\N	\N
219	Tops_sportsbra_76.99_green_xs	0.00	\N	\N	\N	\N	f	103	76.99	2	USD	t	1	2023-09-22 18:18:27.395155	\N	2023-09-22 18:18:19.547895	\N	\N	\N
220	Tops_sportcropptop_71.99_burgundy_xs	0.00	\N	\N	\N	\N	f	104	71.99	2	USD	t	1	2023-09-22 18:18:27.45836	\N	2023-09-22 18:18:19.634069	\N	\N	\N
221	Sweatshirts_runningsweatshirt_95.99_light_blue_xs	0.00	\N	\N	\N	\N	f	105	95.99	2	USD	t	1	2023-09-22 18:18:27.518573	\N	2023-09-22 18:18:19.69406	\N	\N	\N
222	Sweatshirts_lightweightrunningjacket_19.99_grey_xs	0.00	\N	\N	\N	\N	f	106	19.99	2	USD	t	1	2023-09-22 18:18:27.592029	\N	2023-09-22 18:18:19.764387	\N	\N	\N
223	Sweatshirts_oversizesweatshirt_94.99_pink_xs	0.00	\N	\N	\N	\N	f	107	94.99	2	USD	t	1	2023-09-22 18:18:27.658107	\N	2023-09-22 18:18:19.831447	\N	\N	\N
224	Sweatshirts_sportwindproofjacket_89.99_blue_xs	0.00	\N	\N	\N	\N	f	108	89.99	2	USD	t	1	2023-09-22 18:18:27.719363	\N	2023-09-22 18:18:19.898449	\N	\N	\N
225	Sweatshirts_sportwaistcoat_58.99_purple_xs	0.00	\N	\N	\N	\N	f	109	58.99	2	USD	t	1	2023-09-22 18:18:27.783412	\N	2023-09-22 18:18:19.962476	\N	\N	\N
226	Pants_shinedpants_64.99_light_blue_xs	0.00	\N	\N	\N	\N	f	110	64.99	2	USD	t	1	2023-09-22 18:18:27.852719	\N	2023-09-22 18:18:20.033934	\N	\N	\N
232	Pants_highwaistpants_19.99_blue_xs	0.00	\N	\N	\N	\N	f	116	19.99	2	USD	t	1	2023-09-22 18:18:27.912605	\N	2023-09-22 18:18:20.463353	\N	\N	\N
231	Pants_highwaistpantswithpockets_67.99_pink_xs	0.00	\N	\N	\N	\N	f	115	67.99	2	USD	t	1	2023-09-22 18:18:27.973344	\N	2023-09-22 18:18:20.385768	\N	\N	\N
230	Pants_printedpants_88.99_grey_xs	0.00	\N	\N	\N	\N	f	114	88.99	2	USD	t	1	2023-09-22 18:18:28.037966	\N	2023-09-22 18:18:20.322225	\N	\N	\N
134	T-shirts_tanktop_50.99_pink_xs	0.00	\N	\N	\N	\N	f	18	50.99	2	USD	t	1	2023-09-22 18:18:21.95833	\N	2023-09-22 18:18:12.732266	\N	\N	\N
135	T-shirts_basict-shirt_50.99_grey_xs	0.00	\N	\N	\N	\N	f	19	50.99	2	USD	t	1	2023-09-22 18:18:22.021355	\N	2023-09-22 18:18:12.799448	\N	\N	\N
136	Sweaters_highnecksweater_42.99_black_xs	0.00	\N	\N	\N	\N	f	20	42.99	2	USD	t	1	2023-09-22 18:18:22.081685	\N	2023-09-22 18:18:12.912587	\N	\N	\N
137	Sweaters_strippedjumper_70.99_brown_xs	0.00	\N	\N	\N	\N	f	21	70.99	2	USD	t	1	2023-09-22 18:18:22.148949	\N	2023-09-22 18:18:12.979101	\N	\N	\N
138	Sweaters_longsleevejumperwithpocket_36.99_ecru_xs	0.00	\N	\N	\N	\N	f	22	36.99	2	USD	t	1	2023-09-22 18:18:22.21179	\N	2023-09-22 18:18:13.040017	\N	\N	\N
139	Sweaters_jumper_85.99_grey_xs	0.00	\N	\N	\N	\N	f	23	85.99	2	USD	t	1	2023-09-22 18:18:22.271042	\N	2023-09-22 18:18:13.11228	\N	\N	\N
140	Sweaters_longsleevesweatshirt_77.99_mint_xs	0.00	\N	\N	\N	\N	f	24	77.99	2	USD	t	1	2023-09-22 18:18:22.378297	\N	2023-09-22 18:18:13.177988	\N	\N	\N
141	Sweaters_hoodie_50.99_grey_xs	0.00	\N	\N	\N	\N	f	25	50.99	2	USD	t	1	2023-09-22 18:18:22.505558	\N	2023-09-22 18:18:13.26795	\N	\N	\N
143	Sweaters_longsleevejumper_39.99_dark_blue_xs	0.00	\N	\N	\N	\N	f	27	39.99	2	USD	t	1	2023-09-22 18:18:22.630475	\N	2023-09-22 18:18:13.404071	\N	\N	\N
144	JacketsandCoats_suedebikerjacket_31.99_brown_xs	0.00	\N	\N	\N	\N	f	28	31.99	2	USD	t	1	2023-09-22 18:18:22.700278	\N	2023-09-22 18:18:13.476883	\N	\N	\N
145	JacketsandCoats_hoodedjacket_14.99_beige_xs	0.00	\N	\N	\N	\N	f	29	14.99	2	USD	t	1	2023-09-22 18:18:22.767572	\N	2023-09-22 18:18:13.547517	\N	\N	\N
146	JacketsandCoats_anorakwithhood_39.99_yellow_xs	0.00	\N	\N	\N	\N	f	30	39.99	2	USD	t	1	2023-09-22 18:18:22.829989	\N	2023-09-22 18:18:13.623326	\N	\N	\N
147	JacketsandCoats_denimjacket_24.99_light_blue_xs	0.00	\N	\N	\N	\N	f	31	24.99	2	USD	t	1	2023-09-22 18:18:22.895238	\N	2023-09-22 18:18:13.699811	\N	\N	\N
148	JacketsandCoats_wool-blendshortcoat_84.99_brown_xs	0.00	\N	\N	\N	\N	f	32	84.99	2	USD	t	1	2023-09-22 18:18:22.963071	\N	2023-09-22 18:18:13.765822	\N	\N	\N
149	JacketsandCoats_downjacketwithhood_27.99_dark_blue_xs	0.00	\N	\N	\N	\N	f	33	27.99	2	USD	t	1	2023-09-22 18:18:23.02787	\N	2023-09-22 18:18:13.838166	\N	\N	\N
150	JacketsandCoats_wool-blendcoat_11.99_beige_xs	0.00	\N	\N	\N	\N	f	34	11.99	2	USD	t	1	2023-09-22 18:18:23.085184	\N	2023-09-22 18:18:13.940003	\N	\N	\N
151	JacketsandCoats_jacketwithliner_31.99_black_xs	0.00	\N	\N	\N	\N	f	35	31.99	2	USD	t	1	2023-09-22 18:18:23.148842	\N	2023-09-22 18:18:14.006657	\N	\N	\N
152	Skirts_flaredmidiskirt_94.99_burgundy_mini_xs	0.00	\N	\N	\N	\N	f	36	94.99	2	USD	t	1	2023-09-22 18:18:23.218114	\N	2023-09-22 18:18:14.086214	\N	\N	\N
153	Skirts_midiskirtwithbottoms_76.99_green_mini_xs	0.00	\N	\N	\N	\N	f	37	76.99	2	USD	t	1	2023-09-22 18:18:23.281767	\N	2023-09-22 18:18:14.167534	\N	\N	\N
154	Skirts_fittedskirt_19.99_orange_mini_xs	0.00	\N	\N	\N	\N	f	38	19.99	2	USD	t	1	2023-09-22 18:18:23.341145	\N	2023-09-22 18:18:14.291595	\N	\N	\N
155	Skirts_a-linesuedeskirt_77.99_dark_blue_mini_xs	0.00	\N	\N	\N	\N	f	39	77.99	2	USD	t	1	2023-09-22 18:18:23.406766	\N	2023-09-22 18:18:14.376428	\N	\N	\N
156	Skirts_leatherskirtwithlacing_51.99_black_mini_xs	0.00	\N	\N	\N	\N	f	40	51.99	2	USD	t	1	2023-09-22 18:18:23.472371	\N	2023-09-22 18:18:14.478998	\N	\N	\N
157	Skirts_flaredskirt_70.99_orange_mini_xs	0.00	\N	\N	\N	\N	f	41	70.99	2	USD	t	1	2023-09-22 18:18:23.533431	\N	2023-09-22 18:18:14.569466	\N	\N	\N
158	Skirts_skaterskirt_81.99_brown_mini_xs	0.00	\N	\N	\N	\N	f	42	81.99	2	USD	t	1	2023-09-22 18:18:23.592919	\N	2023-09-22 18:18:14.643202	\N	\N	\N
159	Skirts_skatershortskirt_85.99_white_mini_xs	0.00	\N	\N	\N	\N	f	43	85.99	2	USD	t	1	2023-09-22 18:18:23.65858	\N	2023-09-22 18:18:14.722161	\N	\N	\N
160	Skirts_floralflaredskirt_62.99_light_blue_mini_xs	0.00	\N	\N	\N	\N	f	44	62.99	2	USD	t	1	2023-09-22 18:18:23.7248	\N	2023-09-22 18:18:14.812016	\N	\N	\N
161	Skirts_pleatedskirt2_81.99_green_mini_xs	0.00	\N	\N	\N	\N	f	45	81.99	2	USD	t	1	2023-09-22 18:18:23.787684	\N	2023-09-22 18:18:14.913174	\N	\N	\N
162	Dresses_floralwrapdress_51.99_black_mini_xs	0.00	\N	\N	\N	\N	f	46	51.99	2	USD	t	1	2023-09-22 18:18:23.850991	\N	2023-09-22 18:18:15.095494	\N	\N	\N
163	Dresses_v-neckfloralmaxidress_23.99_pink_mini_xs	0.00	\N	\N	\N	\N	f	47	23.99	2	USD	t	1	2023-09-22 18:18:23.918415	\N	2023-09-22 18:18:15.172923	\N	\N	\N
164	Dresses_flareddress_16.99_red_mini_xs	0.00	\N	\N	\N	\N	f	48	16.99	2	USD	t	1	2023-09-22 18:18:23.988716	\N	2023-09-22 18:18:15.298895	\N	\N	\N
165	Dresses_elegantflareddress_20.99_black_mini_xs	0.00	\N	\N	\N	\N	f	49	20.99	2	USD	t	1	2023-09-22 18:18:24.053466	\N	2023-09-22 18:18:15.399309	\N	\N	\N
166	Dresses_longsleeveknitteddress_89.99_grey_mini_xs	0.00	\N	\N	\N	\N	f	50	89.99	2	USD	t	1	2023-09-22 18:18:24.116276	\N	2023-09-22 18:18:15.501573	\N	\N	\N
167	Dresses_stripedshirtdress_18.99_light_blue_mini_xs	0.00	\N	\N	\N	\N	f	51	18.99	2	USD	t	1	2023-09-22 18:18:24.183044	\N	2023-09-22 18:18:15.617347	\N	\N	\N
168	Dresses_printeddress_54.99_light_blue_mini_xs	0.00	\N	\N	\N	\N	f	52	54.99	2	USD	t	1	2023-09-22 18:18:24.241827	\N	2023-09-22 18:18:15.721145	\N	\N	\N
169	Dresses_printedslit-sleevesdress_62.99_light_blue_mini_xs	0.00	\N	\N	\N	\N	f	53	62.99	2	USD	t	1	2023-09-22 18:18:24.297309	\N	2023-09-22 18:18:15.813369	\N	\N	\N
170	Dresses_dresswithbelt_82.99_red_mini_xs	0.00	\N	\N	\N	\N	f	54	82.99	2	USD	t	1	2023-09-22 18:18:24.37002	\N	2023-09-22 18:18:15.946338	\N	\N	\N
171	Dresses_v-neckfloraldress_54.99_light_blue_mini_xs	0.00	\N	\N	\N	\N	f	55	54.99	2	USD	t	1	2023-09-22 18:18:24.433467	\N	2023-09-22 18:18:16.045211	\N	\N	\N
172	Dresses_flounceddress_35.99_beige_mini_xs	0.00	\N	\N	\N	\N	f	56	35.99	2	USD	t	1	2023-09-22 18:18:24.493532	\N	2023-09-22 18:18:16.173594	\N	\N	\N
173	Dresses_slitmaxidress_41.99_red_mini_xs	0.00	\N	\N	\N	\N	f	57	41.99	2	USD	t	1	2023-09-22 18:18:24.55483	\N	2023-09-22 18:18:16.252183	\N	\N	\N
174	ShirtsandBlouses_semi-sheershirtwithfloralcuffs_90.99_brown_xs	0.00	\N	\N	\N	\N	f	58	90.99	2	USD	t	1	2023-09-22 18:18:24.623608	\N	2023-09-22 18:18:16.325897	\N	\N	\N
175	ShirtsandBlouses_stripedshirt_81.99_blue_xs	0.00	\N	\N	\N	\N	f	59	81.99	2	USD	t	1	2023-09-22 18:18:24.685022	\N	2023-09-22 18:18:16.407875	\N	\N	\N
176	ShirtsandBlouses_v-neckwideshirt_24.99_dark_blue_xs	0.00	\N	\N	\N	\N	f	60	24.99	2	USD	t	1	2023-09-22 18:18:24.740991	\N	2023-09-22 18:18:16.479281	\N	\N	\N
178	ShirtsandBlouses_pleatedsleevev-neckshirt_60.99_orange_xs	0.00	\N	\N	\N	\N	f	62	60.99	2	USD	t	1	2023-09-22 18:18:24.804791	\N	2023-09-22 18:18:16.631966	\N	\N	\N
179	ShirtsandBlouses_cottonshirt_64.99_light_blue_xs	0.00	\N	\N	\N	\N	f	63	64.99	2	USD	t	1	2023-09-22 18:18:24.874298	\N	2023-09-22 18:18:16.698144	\N	\N	\N
181	ShirtsandBlouses_elegantblousewithchocker_23.99_mint_xs	0.00	\N	\N	\N	\N	f	65	23.99	2	USD	t	1	2023-09-22 18:18:24.994475	\N	2023-09-22 18:18:16.829331	\N	\N	\N
182	ShirtsandBlouses_floralshirt_14.99_pink_xs	0.00	\N	\N	\N	\N	f	66	14.99	2	USD	t	1	2023-09-22 18:18:25.059084	\N	2023-09-22 18:18:16.912644	\N	\N	\N
183	ShirtsandBlouses_semi-sheershirtwithpockets_25.99_white_xs	0.00	\N	\N	\N	\N	f	67	25.99	2	USD	t	1	2023-09-22 18:18:25.124136	\N	2023-09-22 18:18:16.987414	\N	\N	\N
184	ShirtsandBlouses_v-neckshirt_48.99_pink_xs	0.00	\N	\N	\N	\N	f	68	48.99	2	USD	t	1	2023-09-22 18:18:25.184867	\N	2023-09-22 18:18:17.053586	\N	\N	\N
185	ShirtsandBlouses_printedshirt_65.99_green_xs	0.00	\N	\N	\N	\N	f	69	65.99	2	USD	t	1	2023-09-22 18:18:25.244056	\N	2023-09-22 18:18:17.136305	\N	\N	\N
186	Sweaters_asymmetricsweaterwithwidesleeves_68.99_blue_xs	0.00	\N	\N	\N	\N	f	70	68.99	2	USD	t	1	2023-09-22 18:18:25.308945	\N	2023-09-22 18:18:17.200035	\N	\N	\N
123	Shirts_regularshirt_48.99_blue_xs	0.00	\N	\N	\N	\N	f	7	48.99	2	USD	t	1	2023-09-22 18:18:21.337005	\N	2023-09-22 18:18:11.937588	\N	\N	\N
116	Pants_highwaistpants_19.99	0.00	\N	\N	\N	\N	t	116	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:38.215093	\N	\N	\N
115	Pants_highwaistpantswithpockets_67.99	0.00	\N	\N	\N	\N	t	115	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:37.962179	\N	\N	\N
114	Pants_printedpants_88.99	0.00	\N	\N	\N	\N	t	114	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:37.789623	\N	\N	\N
113	Pants_pants_49.99	0.00	\N	\N	\N	\N	t	113	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:37.620747	\N	\N	\N
112	Pants_printedpantswithholes_46.99	0.00	\N	\N	\N	\N	t	112	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:37.446359	\N	\N	\N
111	Pants_shortpants_66.99	0.00	\N	\N	\N	\N	t	111	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:37.269274	\N	\N	\N
110	Pants_shinedpants_64.99	0.00	\N	\N	\N	\N	t	110	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:37.089995	\N	\N	\N
109	Sweatshirts_sportwaistcoat_58.99	0.00	\N	\N	\N	\N	t	109	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:36.915985	\N	\N	\N
108	Sweatshirts_sportwindproofjacket_89.99	0.00	\N	\N	\N	\N	t	108	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:36.742921	\N	\N	\N
107	Sweatshirts_oversizesweatshirt_94.99	0.00	\N	\N	\N	\N	t	107	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:36.564122	\N	\N	\N
106	Sweatshirts_lightweightrunningjacket_19.99	0.00	\N	\N	\N	\N	t	106	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:36.382132	\N	\N	\N
105	Sweatshirts_runningsweatshirt_95.99	0.00	\N	\N	\N	\N	t	105	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:36.121986	\N	\N	\N
104	Tops_sportcropptop_71.99	0.00	\N	\N	\N	\N	t	104	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:35.9432	\N	\N	\N
103	Tops_sportsbra_76.99	0.00	\N	\N	\N	\N	t	103	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:35.764559	\N	\N	\N
102	Tops_sportsbramediumsupport_29.99	0.00	\N	\N	\N	\N	t	102	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:35.590728	\N	\N	\N
101	Tops_lacedcroptop_95.99	0.00	\N	\N	\N	\N	t	101	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:35.41607	\N	\N	\N
100	Tops_longsleevescroptop_99.99	0.00	\N	\N	\N	\N	t	100	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:35.234176	\N	\N	\N
99	Tops_oversizet-shirtwrappedonback_60.99	0.00	\N	\N	\N	\N	t	99	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:35.052727	\N	\N	\N
98	Tops_longsleevesyogacroptop_85.99	0.00	\N	\N	\N	\N	t	98	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:34.875802	\N	\N	\N
97	Tops_sportsbralowsupport_19.99	0.00	\N	\N	\N	\N	t	97	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:34.699179	\N	\N	\N
96	JacketsandCoats_bomberjacket_26.99	0.00	\N	\N	\N	\N	t	96	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:34.51942	\N	\N	\N
95	JacketsandCoats_denimhoodedjacket_51.99	0.00	\N	\N	\N	\N	t	95	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:34.262032	\N	\N	\N
94	JacketsandCoats_wool-blendcoatwithbelt_30.99	0.00	\N	\N	\N	\N	t	94	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:34.086333	\N	\N	\N
93	JacketsandCoats_leatherbikerjacket_77.99	0.00	\N	\N	\N	\N	t	93	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:33.914155	\N	\N	\N
92	JacketsandCoats_double-breastedjacket_70.99	0.00	\N	\N	\N	\N	t	92	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:33.746019	\N	\N	\N
91	JacketsandCoats_loose-fittedjacket_10.99	0.00	\N	\N	\N	\N	t	91	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:33.57379	\N	\N	\N
90	JacketsandCoats_zippedjacket_42.99	0.00	\N	\N	\N	\N	t	90	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:33.405382	\N	\N	\N
89	JacketsandCoats_downjacket_75.99	0.00	\N	\N	\N	\N	t	89	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:33.231731	\N	\N	\N
88	JacketsandCoats_longcoatwithbelt_40.99	0.00	\N	\N	\N	\N	t	88	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:33.059026	\N	\N	\N
87	JacketsandCoats_asymmetriccoat_38.99	0.00	\N	\N	\N	\N	t	87	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:32.886686	\N	\N	\N
86	JacketsandCoats_longwool-blendcoatwithbelt_92.99	0.00	\N	\N	\N	\N	t	86	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:32.712756	\N	\N	\N
85	JacketsandCoats_coatwithpockets_15.99	0.00	\N	\N	\N	\N	t	85	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:32.460732	\N	\N	\N
84	TopsandT-shirts_basiclooset-shirt_45.99	0.00	\N	\N	\N	\N	t	84	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:32.280123	\N	\N	\N
83	TopsandT-shirts_sleevelessloosetop_49.99	0.00	\N	\N	\N	\N	t	83	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:32.103555	\N	\N	\N
82	TopsandT-shirts_looset-shirtwithpocketimitation_86.99	0.00	\N	\N	\N	\N	t	82	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:31.93138	\N	\N	\N
81	TopsandT-shirts_croptop_16.99	0.00	\N	\N	\N	\N	t	81	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:31.759367	\N	\N	\N
80	TopsandT-shirts_scrappycroptopwithtie_69.99	0.00	\N	\N	\N	\N	t	80	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:31.580073	\N	\N	\N
79	TopsandT-shirts_pleatedsleevet-shirt_38.99	0.00	\N	\N	\N	\N	t	79	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:31.404971	\N	\N	\N
78	TopsandT-shirts_scrappytop_22.99	0.00	\N	\N	\N	\N	t	78	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:31.23235	\N	\N	\N
77	TopsandT-shirts_printedt-shirt_69.99	0.00	\N	\N	\N	\N	t	77	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:31.060812	\N	\N	\N
76	TopsandT-shirts_croptopwithtie_21.99	0.00	\N	\N	\N	\N	t	76	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:30.889619	\N	\N	\N
75	Sweaters_croppedfittedsweater_42.99	0.00	\N	\N	\N	\N	t	75	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:30.638947	\N	\N	\N
74	Sweaters_knittedv-necksweater_29.99	0.00	\N	\N	\N	\N	t	74	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:30.456607	\N	\N	\N
73	Sweaters_knittedhighnecksweater_82.99	0.00	\N	\N	\N	\N	t	73	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:30.280517	\N	\N	\N
72	Sweaters_oversizedsweatshirt_19.99	0.00	\N	\N	\N	\N	t	72	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:30.108673	\N	\N	\N
71	Sweaters_oversizedknittedsweater_94.99	0.00	\N	\N	\N	\N	t	71	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:29.939961	\N	\N	\N
118	Shirts_checkedshirt_73.99_red_xs	0.00	\N	\N	\N	\N	f	2	73.99	2	USD	t	1	2023-09-22 18:18:21.005967	\N	2023-09-22 18:18:11.535244	\N	\N	\N
119	Shirts_coveredplacketshirt_40.99_dark_blue_xs	0.00	\N	\N	\N	\N	f	3	40.99	2	USD	t	1	2023-09-22 18:18:21.077764	\N	2023-09-22 18:18:11.61232	\N	\N	\N
120	Shirts_slimfitshirt_95.99_dark_blue_xs	0.00	\N	\N	\N	\N	f	4	95.99	2	USD	t	1	2023-09-22 18:18:21.14119	\N	2023-09-22 18:18:11.697459	\N	\N	\N
121	Shirts_shortsleeveshirt_12.99_burgundy_xs	0.00	\N	\N	\N	\N	f	5	12.99	2	USD	t	1	2023-09-22 18:18:21.202185	\N	2023-09-22 18:18:11.794111	\N	\N	\N
122	Shirts_printedshortsleeveshirt_15.99_brown_xs	0.00	\N	\N	\N	\N	f	6	15.99	2	USD	t	1	2023-09-22 18:18:21.270937	\N	2023-09-22 18:18:11.866393	\N	\N	\N
124	Shirts_checkedslimfitshirt_41.99_black_xs	0.00	\N	\N	\N	\N	f	8	41.99	2	USD	t	1	2023-09-22 18:18:21.396101	\N	2023-09-22 18:18:12.001402	\N	\N	\N
125	Shirts_dottedshirt_38.99_white_xs	0.00	\N	\N	\N	\N	f	9	38.99	2	USD	t	1	2023-09-22 18:18:21.457021	\N	2023-09-22 18:18:12.063822	\N	\N	\N
127	Shirts_regularshirtwithrolledupsleeves_11.99_light_blue_xs	0.00	\N	\N	\N	\N	f	11	11.99	2	USD	t	1	2023-09-22 18:18:21.522646	\N	2023-09-22 18:18:12.217287	\N	\N	\N
128	T-shirts_polot-shirt_49.99_light_blue_xs	0.00	\N	\N	\N	\N	f	12	49.99	2	USD	t	1	2023-09-22 18:18:21.581939	\N	2023-09-22 18:18:12.28023	\N	\N	\N
129	T-shirts_longsleevet-shirt_69.99_grey_xs	0.00	\N	\N	\N	\N	f	13	69.99	2	USD	t	1	2023-09-22 18:18:21.64159	\N	2023-09-22 18:18:12.378588	\N	\N	\N
130	T-shirts_3_4sleevet-shirt_24.99_white_xs	0.00	\N	\N	\N	\N	f	14	24.99	2	USD	t	1	2023-09-22 18:18:21.706921	\N	2023-09-22 18:18:12.447694	\N	\N	\N
131	T-shirts_t-shirtwithholes_64.99_grey_xs	0.00	\N	\N	\N	\N	f	15	64.99	2	USD	t	1	2023-09-22 18:18:21.771554	\N	2023-09-22 18:18:12.513511	\N	\N	\N
132	T-shirts_raw-edget-shirt_48.99_brown_xs	0.00	\N	\N	\N	\N	f	16	48.99	2	USD	t	1	2023-09-22 18:18:21.83176	\N	2023-09-22 18:18:12.583918	\N	\N	\N
70	Sweaters_asymmetricsweaterwithwidesleeves_68.99	0.00	\N	\N	\N	\N	t	70	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:29.765843	\N	\N	\N
69	ShirtsandBlouses_printedshirt_65.99	0.00	\N	\N	\N	\N	t	69	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:29.592682	\N	\N	\N
68	ShirtsandBlouses_v-neckshirt_48.99	0.00	\N	\N	\N	\N	t	68	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:29.418693	\N	\N	\N
67	ShirtsandBlouses_semi-sheershirtwithpockets_25.99	0.00	\N	\N	\N	\N	t	67	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:29.244466	\N	\N	\N
66	ShirtsandBlouses_floralshirt_14.99	0.00	\N	\N	\N	\N	t	66	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:29.069117	\N	\N	\N
65	ShirtsandBlouses_elegantblousewithchocker_23.99	0.00	\N	\N	\N	\N	t	65	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:28.822688	\N	\N	\N
64	ShirtsandBlouses_blousewithwideflouncedsleeve_27.99	0.00	\N	\N	\N	\N	t	64	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:28.651205	\N	\N	\N
63	ShirtsandBlouses_cottonshirt_64.99	0.00	\N	\N	\N	\N	t	63	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:28.472646	\N	\N	\N
62	ShirtsandBlouses_pleatedsleevev-neckshirt_60.99	0.00	\N	\N	\N	\N	t	62	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:28.296514	\N	\N	\N
61	ShirtsandBlouses_printedwrappedblouse_25.99	0.00	\N	\N	\N	\N	t	61	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:28.124743	\N	\N	\N
60	ShirtsandBlouses_v-neckwideshirt_24.99	0.00	\N	\N	\N	\N	t	60	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:27.952027	\N	\N	\N
59	ShirtsandBlouses_stripedshirt_81.99	0.00	\N	\N	\N	\N	t	59	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:27.777318	\N	\N	\N
58	ShirtsandBlouses_semi-sheershirtwithfloralcuffs_90.99	0.00	\N	\N	\N	\N	t	58	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:27.605405	\N	\N	\N
57	Dresses_slitmaxidress_41.99	0.00	\N	\N	\N	\N	t	57	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:27.427019	\N	\N	\N
56	Dresses_flounceddress_35.99	0.00	\N	\N	\N	\N	t	56	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:27.24742	\N	\N	\N
55	Dresses_v-neckfloraldress_54.99	0.00	\N	\N	\N	\N	t	55	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:26.997653	\N	\N	\N
54	Dresses_dresswithbelt_82.99	0.00	\N	\N	\N	\N	t	54	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:26.822882	\N	\N	\N
53	Dresses_printedslit-sleevesdress_62.99	0.00	\N	\N	\N	\N	t	53	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:26.647061	\N	\N	\N
52	Dresses_printeddress_54.99	0.00	\N	\N	\N	\N	t	52	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:26.468685	\N	\N	\N
51	Dresses_stripedshirtdress_18.99	0.00	\N	\N	\N	\N	t	51	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:26.261977	\N	\N	\N
50	Dresses_longsleeveknitteddress_89.99	0.00	\N	\N	\N	\N	t	50	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:26.084961	\N	\N	\N
49	Dresses_elegantflareddress_20.99	0.00	\N	\N	\N	\N	t	49	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:25.897921	\N	\N	\N
48	Dresses_flareddress_16.99	0.00	\N	\N	\N	\N	t	48	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:25.714023	\N	\N	\N
47	Dresses_v-neckfloralmaxidress_23.99	0.00	\N	\N	\N	\N	t	47	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:25.53758	\N	\N	\N
46	Dresses_floralwrapdress_51.99	0.00	\N	\N	\N	\N	t	46	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:25.360755	\N	\N	\N
45	Skirts_pleatedskirt2_81.99	0.00	\N	\N	\N	\N	t	45	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:25.097272	\N	\N	\N
44	Skirts_floralflaredskirt_62.99	0.00	\N	\N	\N	\N	t	44	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:24.91985	\N	\N	\N
43	Skirts_skatershortskirt_85.99	0.00	\N	\N	\N	\N	t	43	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:24.73889	\N	\N	\N
42	Skirts_skaterskirt_81.99	0.00	\N	\N	\N	\N	t	42	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:24.557732	\N	\N	\N
41	Skirts_flaredskirt_70.99	0.00	\N	\N	\N	\N	t	41	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:24.375286	\N	\N	\N
40	Skirts_leatherskirtwithlacing_51.99	0.00	\N	\N	\N	\N	t	40	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:24.194623	\N	\N	\N
39	Skirts_a-linesuedeskirt_77.99	0.00	\N	\N	\N	\N	t	39	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:24.011165	\N	\N	\N
38	Skirts_fittedskirt_19.99	0.00	\N	\N	\N	\N	t	38	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:23.829249	\N	\N	\N
37	Skirts_midiskirtwithbottoms_76.99	0.00	\N	\N	\N	\N	t	37	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:23.649718	\N	\N	\N
36	Skirts_flaredmidiskirt_94.99	0.00	\N	\N	\N	\N	t	36	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:23.466046	\N	\N	\N
35	JacketsandCoats_jacketwithliner_31.99	0.00	\N	\N	\N	\N	t	35	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:23.203003	\N	\N	\N
34	JacketsandCoats_wool-blendcoat_11.99	0.00	\N	\N	\N	\N	t	34	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:23.025603	\N	\N	\N
33	JacketsandCoats_downjacketwithhood_27.99	0.00	\N	\N	\N	\N	t	33	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:22.851188	\N	\N	\N
32	JacketsandCoats_wool-blendshortcoat_84.99	0.00	\N	\N	\N	\N	t	32	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:22.679163	\N	\N	\N
31	JacketsandCoats_denimjacket_24.99	0.00	\N	\N	\N	\N	t	31	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:22.503125	\N	\N	\N
30	JacketsandCoats_anorakwithhood_39.99	0.00	\N	\N	\N	\N	t	30	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:22.328726	\N	\N	\N
29	JacketsandCoats_hoodedjacket_14.99	0.00	\N	\N	\N	\N	t	29	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:22.151527	\N	\N	\N
28	JacketsandCoats_suedebikerjacket_31.99	0.00	\N	\N	\N	\N	t	28	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:21.970112	\N	\N	\N
27	Sweaters_longsleevejumper_39.99	0.00	\N	\N	\N	\N	t	27	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:21.791859	\N	\N	\N
26	Sweaters_zippedhighnecksweater_96.99	0.00	\N	\N	\N	\N	t	26	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:21.610178	\N	\N	\N
25	Sweaters_hoodie_50.99	0.00	\N	\N	\N	\N	t	25	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:21.35543	\N	\N	\N
24	Sweaters_longsleevesweatshirt_77.99	0.00	\N	\N	\N	\N	t	24	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:21.180523	\N	\N	\N
23	Sweaters_jumper_85.99	0.00	\N	\N	\N	\N	t	23	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:20.999164	\N	\N	\N
22	Sweaters_longsleevejumperwithpocket_36.99	0.00	\N	\N	\N	\N	t	22	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:20.82356	\N	\N	\N
21	Sweaters_strippedjumper_70.99	0.00	\N	\N	\N	\N	t	21	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:20.654508	\N	\N	\N
20	Sweaters_highnecksweater_42.99	0.00	\N	\N	\N	\N	t	20	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:20.476833	\N	\N	\N
19	T-shirts_basict-shirt_50.99	0.00	\N	\N	\N	\N	t	19	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:20.29857	\N	\N	\N
18	T-shirts_tanktop_50.99	0.00	\N	\N	\N	\N	t	18	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:20.125606	\N	\N	\N
17	T-shirts_v-neckt-shirt_45.99	0.00	\N	\N	\N	\N	t	17	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:19.952321	\N	\N	\N
16	T-shirts_raw-edget-shirt_48.99	0.00	\N	\N	\N	\N	t	16	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:19.776076	\N	\N	\N
15	T-shirts_t-shirtwithholes_64.99	0.00	\N	\N	\N	\N	t	15	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:19.528475	\N	\N	\N
14	T-shirts_3_4sleevet-shirt_24.99	0.00	\N	\N	\N	\N	t	14	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:19.360035	\N	\N	\N
13	T-shirts_longsleevet-shirt_69.99	0.00	\N	\N	\N	\N	t	13	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:19.187679	\N	\N	\N
12	T-shirts_polot-shirt_49.99	0.00	\N	\N	\N	\N	t	12	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:19.013201	\N	\N	\N
11	Shirts_regularshirtwithrolledupsleeves_11.99	0.00	\N	\N	\N	\N	t	11	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:18.841729	\N	\N	\N
10	Shirts_linenshirt_87.99	0.00	\N	\N	\N	\N	t	10	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:18.668242	\N	\N	\N
9	Shirts_dottedshirt_38.99	0.00	\N	\N	\N	\N	t	9	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:18.495948	\N	\N	\N
8	Shirts_checkedslimfitshirt_41.99	0.00	\N	\N	\N	\N	t	8	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:18.314344	\N	\N	\N
7	Shirts_regularshirt_48.99	0.00	\N	\N	\N	\N	t	7	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:18.136993	\N	\N	\N
6	Shirts_printedshortsleeveshirt_15.99	0.00	\N	\N	\N	\N	t	6	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:17.957822	\N	\N	\N
5	Shirts_shortsleeveshirt_12.99	0.00	\N	\N	\N	\N	t	5	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:17.709852	\N	\N	\N
4	Shirts_slimfitshirt_95.99	0.00	\N	\N	\N	\N	t	4	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:17.535534	\N	\N	\N
3	Shirts_coveredplacketshirt_40.99	0.00	\N	\N	\N	\N	t	3	\N	1	USD	t	\N	2023-09-22 18:18:20.569188	\N	2023-09-22 18:17:17.352534	\N	\N	\N
1	Shirts_denimshirt_52.99	0.00	\N	\N	\N	\N	t	1	\N	1	USD	t	\N	2023-09-22 18:18:20.605418	\N	2023-09-22 18:17:16.980021	\N	\N	\N
2	Shirts_checkedshirt_73.99	0.00	\N	\N	\N	\N	t	2	\N	1	USD	t	\N	2023-09-22 18:18:20.638662	\N	2023-09-22 18:17:17.171556	\N	\N	\N
117	Shirts_denimshirt_52.99_blue_xs	0.00	\N	\N	\N	\N	f	1	52.99	2	USD	t	1	2023-09-22 18:18:20.955753	\N	2023-09-22 18:18:11.450737	\N	\N	\N
\.


--
-- Name: spree_variants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_variants_id_seq', 232, true);


--
-- Data for Name: spree_webhooks_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_webhooks_events (id, execution_time, name, request_errors, response_code, subscriber_id, success, url, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_webhooks_events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_webhooks_events_id_seq', 1, false);


--
-- Data for Name: spree_webhooks_subscribers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_webhooks_subscribers (id, url, active, subscriptions, created_at, updated_at, secret_key) FROM stdin;
\.


--
-- Name: spree_webhooks_subscribers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_webhooks_subscribers_id_seq', 1, false);


--
-- Data for Name: spree_wished_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_wished_items (id, variant_id, wishlist_id, quantity, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_wished_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_wished_items_id_seq', 1, false);


--
-- Data for Name: spree_wishlists; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_wishlists (id, user_id, store_id, name, token, is_private, is_default, created_at, updated_at) FROM stdin;
\.


--
-- Name: spree_wishlists_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_wishlists_id_seq', 1, false);


--
-- Data for Name: spree_zone_members; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_zone_members (id, zoneable_type, zoneable_id, zone_id, created_at, updated_at) FROM stdin;
1	Spree::Country	172	1	2023-09-22 18:09:25.895401	2023-09-22 18:09:25.895401
2	Spree::Country	66	1	2023-09-22 18:09:25.905811	2023-09-22 18:09:25.905811
3	Spree::Country	177	1	2023-09-22 18:09:25.91481	2023-09-22 18:09:25.91481
4	Spree::Country	182	1	2023-09-22 18:09:25.929423	2023-09-22 18:09:25.929423
5	Spree::Country	54	1	2023-09-22 18:09:25.93947	2023-09-22 18:09:25.93947
6	Spree::Country	71	1	2023-09-22 18:09:25.950658	2023-09-22 18:09:25.950658
7	Spree::Country	195	1	2023-09-22 18:09:25.958957	2023-09-22 18:09:25.958957
8	Spree::Country	94	1	2023-09-22 18:09:25.965686	2023-09-22 18:09:25.965686
9	Spree::Country	193	1	2023-09-22 18:09:25.974233	2023-09-22 18:09:25.974233
10	Spree::Country	96	1	2023-09-22 18:09:25.982271	2023-09-22 18:09:25.982271
11	Spree::Country	11	1	2023-09-22 18:09:25.98931	2023-09-22 18:09:25.98931
12	Spree::Country	64	1	2023-09-22 18:09:25.996851	2023-09-22 18:09:25.996851
13	Spree::Country	103	1	2023-09-22 18:09:26.003529	2023-09-22 18:09:26.003529
14	Spree::Country	18	1	2023-09-22 18:09:26.011216	2023-09-22 18:09:26.011216
15	Spree::Country	190	1	2023-09-22 18:09:26.017885	2023-09-22 18:09:26.017885
16	Spree::Country	128	1	2023-09-22 18:09:26.025483	2023-09-22 18:09:26.025483
17	Spree::Country	20	1	2023-09-22 18:09:26.036841	2023-09-22 18:09:26.036841
18	Spree::Country	126	1	2023-09-22 18:09:26.048028	2023-09-22 18:09:26.048028
19	Spree::Country	52	1	2023-09-22 18:09:26.056318	2023-09-22 18:09:26.056318
20	Spree::Country	127	1	2023-09-22 18:09:26.06647	2023-09-22 18:09:26.06647
21	Spree::Country	146	1	2023-09-22 18:09:26.077022	2023-09-22 18:09:26.077022
22	Spree::Country	56	1	2023-09-22 18:09:26.086198	2023-09-22 18:09:26.086198
23	Spree::Country	159	1	2023-09-22 18:09:26.096834	2023-09-22 18:09:26.096834
24	Spree::Country	61	1	2023-09-22 18:09:26.108117	2023-09-22 18:09:26.108117
25	Spree::Country	92	1	2023-09-22 18:09:26.119822	2023-09-22 18:09:26.119822
26	Spree::Country	53	1	2023-09-22 18:09:26.131857	2023-09-22 18:09:26.131857
27	Spree::Country	85	1	2023-09-22 18:09:26.142616	2023-09-22 18:09:26.142616
28	Spree::Country	73	2	2023-09-22 18:09:26.156288	2023-09-22 18:09:26.156288
29	Spree::Country	224	3	2023-09-22 18:09:26.16881	2023-09-22 18:09:26.16881
30	Spree::Country	35	3	2023-09-22 18:09:26.185561	2023-09-22 18:09:26.185561
31	Spree::Country	21	5	2023-09-22 18:09:26.197562	2023-09-22 18:09:26.197562
32	Spree::Country	52	5	2023-09-22 18:09:26.211142	2023-09-22 18:09:26.211142
33	Spree::Country	62	5	2023-09-22 18:09:26.223582	2023-09-22 18:09:26.223582
34	Spree::Country	101	5	2023-09-22 18:09:26.234644	2023-09-22 18:09:26.234644
35	Spree::Country	100	5	2023-09-22 18:09:26.246432	2023-09-22 18:09:26.246432
36	Spree::Country	97	5	2023-09-22 18:09:26.256654	2023-09-22 18:09:26.256654
37	Spree::Country	106	5	2023-09-22 18:09:26.265355	2023-09-22 18:09:26.265355
38	Spree::Country	116	5	2023-09-22 18:09:26.27619	2023-09-22 18:09:26.27619
39	Spree::Country	120	5	2023-09-22 18:09:26.287319	2023-09-22 18:09:26.287319
40	Spree::Country	165	5	2023-09-22 18:09:26.298349	2023-09-22 18:09:26.298349
41	Spree::Country	180	5	2023-09-22 18:09:26.311212	2023-09-22 18:09:26.311212
42	Spree::Country	186	5	2023-09-22 18:09:26.322153	2023-09-22 18:09:26.322153
43	Spree::Country	205	5	2023-09-22 18:09:26.331522	2023-09-22 18:09:26.331522
44	Spree::Country	217	5	2023-09-22 18:09:26.342535	2023-09-22 18:09:26.342535
45	Spree::Country	2	5	2023-09-22 18:09:26.35356	2023-09-22 18:09:26.35356
46	Spree::Country	236	5	2023-09-22 18:09:26.363307	2023-09-22 18:09:26.363307
47	Spree::Country	3	6	2023-09-22 18:09:26.373857	2023-09-22 18:09:26.373857
48	Spree::Country	7	6	2023-09-22 18:09:26.384246	2023-09-22 18:09:26.384246
49	Spree::Country	14	6	2023-09-22 18:09:26.394836	2023-09-22 18:09:26.394836
50	Spree::Country	21	6	2023-09-22 18:09:26.410101	2023-09-22 18:09:26.410101
51	Spree::Country	17	6	2023-09-22 18:09:26.42215	2023-09-22 18:09:26.42215
52	Spree::Country	31	6	2023-09-22 18:09:26.432981	2023-09-22 18:09:26.432981
53	Spree::Country	26	6	2023-09-22 18:09:26.442042	2023-09-22 18:09:26.442042
54	Spree::Country	110	6	2023-09-22 18:09:26.449991	2023-09-22 18:09:26.449991
55	Spree::Country	45	6	2023-09-22 18:09:26.457635	2023-09-22 18:09:26.457635
56	Spree::Country	51	6	2023-09-22 18:09:26.465515	2023-09-22 18:09:26.465515
57	Spree::Country	36	6	2023-09-22 18:09:26.473036	2023-09-22 18:09:26.473036
58	Spree::Country	75	6	2023-09-22 18:09:26.481304	2023-09-22 18:09:26.481304
59	Spree::Country	90	6	2023-09-22 18:09:26.489545	2023-09-22 18:09:26.489545
60	Spree::Country	99	6	2023-09-22 18:09:26.496843	2023-09-22 18:09:26.496843
61	Spree::Country	95	6	2023-09-22 18:09:26.504048	2023-09-22 18:09:26.504048
62	Spree::Country	101	6	2023-09-22 18:09:26.511539	2023-09-22 18:09:26.511539
63	Spree::Country	100	6	2023-09-22 18:09:26.519446	2023-09-22 18:09:26.519446
64	Spree::Country	97	6	2023-09-22 18:09:26.52648	2023-09-22 18:09:26.52648
65	Spree::Country	107	6	2023-09-22 18:09:26.535634	2023-09-22 18:09:26.535634
66	Spree::Country	106	6	2023-09-22 18:09:26.542389	2023-09-22 18:09:26.542389
67	Spree::Country	118	6	2023-09-22 18:09:26.549462	2023-09-22 18:09:26.549462
68	Spree::Country	116	6	2023-09-22 18:09:26.556312	2023-09-22 18:09:26.556312
69	Spree::Country	109	6	2023-09-22 18:09:26.563088	2023-09-22 18:09:26.563088
70	Spree::Country	119	6	2023-09-22 18:09:26.569756	2023-09-22 18:09:26.569756
71	Spree::Country	120	6	2023-09-22 18:09:26.57626	2023-09-22 18:09:26.57626
72	Spree::Country	141	6	2023-09-22 18:09:26.583106	2023-09-22 18:09:26.583106
73	Spree::Country	151	6	2023-09-22 18:09:26.590215	2023-09-22 18:09:26.590215
74	Spree::Country	148	6	2023-09-22 18:09:26.597144	2023-09-22 18:09:26.597144
75	Spree::Country	140	6	2023-09-22 18:09:26.621324	2023-09-22 18:09:26.621324
76	Spree::Country	139	6	2023-09-22 18:09:26.672589	2023-09-22 18:09:26.672589
77	Spree::Country	161	6	2023-09-22 18:09:26.680788	2023-09-22 18:09:26.680788
78	Spree::Country	114	6	2023-09-22 18:09:26.687649	2023-09-22 18:09:26.687649
79	Spree::Country	165	6	2023-09-22 18:09:26.69488	2023-09-22 18:09:26.69488
80	Spree::Country	171	6	2023-09-22 18:09:26.701732	2023-09-22 18:09:26.701732
81	Spree::Country	176	6	2023-09-22 18:09:26.708404	2023-09-22 18:09:26.708404
82	Spree::Country	170	6	2023-09-22 18:09:26.714933	2023-09-22 18:09:26.714933
83	Spree::Country	180	6	2023-09-22 18:09:26.721716	2023-09-22 18:09:26.721716
84	Spree::Country	186	6	2023-09-22 18:09:26.728528	2023-09-22 18:09:26.728528
85	Spree::Country	191	6	2023-09-22 18:09:26.73613	2023-09-22 18:09:26.73613
86	Spree::Country	115	6	2023-09-22 18:09:26.746285	2023-09-22 18:09:26.746285
87	Spree::Country	123	6	2023-09-22 18:09:26.753566	2023-09-22 18:09:26.753566
88	Spree::Country	205	6	2023-09-22 18:09:26.763145	2023-09-22 18:09:26.763145
89	Spree::Country	220	6	2023-09-22 18:09:26.771224	2023-09-22 18:09:26.771224
90	Spree::Country	211	6	2023-09-22 18:09:26.779043	2023-09-22 18:09:26.779043
91	Spree::Country	210	6	2023-09-22 18:09:26.791836	2023-09-22 18:09:26.791836
92	Spree::Country	217	6	2023-09-22 18:09:26.80384	2023-09-22 18:09:26.80384
93	Spree::Country	214	6	2023-09-22 18:09:26.81313	2023-09-22 18:09:26.81313
94	Spree::Country	2	6	2023-09-22 18:09:26.824495	2023-09-22 18:09:26.824495
95	Spree::Country	226	6	2023-09-22 18:09:26.835193	2023-09-22 18:09:26.835193
96	Spree::Country	232	6	2023-09-22 18:09:26.843385	2023-09-22 18:09:26.843385
97	Spree::Country	236	6	2023-09-22 18:09:26.851964	2023-09-22 18:09:26.851964
98	Spree::Country	9	4	2023-09-22 18:09:26.865867	2023-09-22 18:09:26.865867
99	Spree::Country	27	4	2023-09-22 18:09:26.878219	2023-09-22 18:09:26.878219
100	Spree::Country	29	4	2023-09-22 18:09:26.897395	2023-09-22 18:09:26.897395
101	Spree::Country	43	4	2023-09-22 18:09:26.909025	2023-09-22 18:09:26.909025
102	Spree::Country	46	4	2023-09-22 18:09:26.920051	2023-09-22 18:09:26.920051
103	Spree::Country	60	4	2023-09-22 18:09:26.93287	2023-09-22 18:09:26.93287
104	Spree::Country	68	4	2023-09-22 18:09:26.940949	2023-09-22 18:09:26.940949
105	Spree::Country	76	4	2023-09-22 18:09:26.95316	2023-09-22 18:09:26.95316
106	Spree::Country	89	4	2023-09-22 18:09:26.974692	2023-09-22 18:09:26.974692
107	Spree::Country	179	4	2023-09-22 18:09:26.987359	2023-09-22 18:09:26.987359
108	Spree::Country	167	4	2023-09-22 18:09:26.999217	2023-09-22 18:09:26.999217
109	Spree::Country	200	4	2023-09-22 18:09:27.011903	2023-09-22 18:09:27.011903
110	Spree::Country	225	4	2023-09-22 18:09:27.02499	2023-09-22 18:09:27.02499
111	Spree::Country	229	4	2023-09-22 18:09:27.039668	2023-09-22 18:09:27.039668
112	Spree::State	486	7	2023-09-22 18:17:12.21652	2023-09-22 18:17:12.21652
\.


--
-- Name: spree_zone_members_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_zone_members_id_seq', 112, true);


--
-- Data for Name: spree_zones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.spree_zones (id, name, description, default_tax, zone_members_count, created_at, updated_at, kind) FROM stdin;
6	Asia	Asia	f	51	2023-09-22 18:09:25.881943	2023-09-22 18:09:25.881943	country
1	EU_VAT	Countries that make up the EU VAT zone.	f	27	2023-09-22 18:09:25.84487	2023-09-22 18:09:25.84487	country
2	UK_VAT	\N	f	1	2023-09-22 18:09:25.859121	2023-09-22 18:09:25.859121	country
3	North America	USA + Canada	f	2	2023-09-22 18:09:25.864661	2023-09-22 18:09:25.864661	country
4	South America	South America	f	14	2023-09-22 18:09:25.870365	2023-09-22 18:09:25.870365	country
7	California Tax	California tax zone	f	1	2023-09-22 18:17:12.194038	2023-09-22 18:17:12.194038	state
5	Middle East	Middle East	f	16	2023-09-22 18:09:25.876201	2023-09-22 18:09:25.876201	country
\.


--
-- Name: spree_zones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.spree_zones_id_seq', 7, true);


--
-- Name: action_mailbox_inbound_emails action_mailbox_inbound_emails_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.action_mailbox_inbound_emails
    ADD CONSTRAINT action_mailbox_inbound_emails_pkey PRIMARY KEY (id);


--
-- Name: action_text_rich_texts action_text_rich_texts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.action_text_rich_texts
    ADD CONSTRAINT action_text_rich_texts_pkey PRIMARY KEY (id);


--
-- Name: active_storage_attachments active_storage_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT active_storage_attachments_pkey PRIMARY KEY (id);


--
-- Name: active_storage_blobs active_storage_blobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_blobs
    ADD CONSTRAINT active_storage_blobs_pkey PRIMARY KEY (id);


--
-- Name: active_storage_variant_records active_storage_variant_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT active_storage_variant_records_pkey PRIMARY KEY (id);


--
-- Name: ar_internal_metadata ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ar_internal_metadata
    ADD CONSTRAINT ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: friendly_id_slugs friendly_id_slugs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.friendly_id_slugs
    ADD CONSTRAINT friendly_id_slugs_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: spree_addresses spree_addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_addresses
    ADD CONSTRAINT spree_addresses_pkey PRIMARY KEY (id);


--
-- Name: spree_adjustments spree_adjustments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_adjustments
    ADD CONSTRAINT spree_adjustments_pkey PRIMARY KEY (id);


--
-- Name: spree_assets spree_assets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_assets
    ADD CONSTRAINT spree_assets_pkey PRIMARY KEY (id);


--
-- Name: spree_calculators spree_calculators_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_calculators
    ADD CONSTRAINT spree_calculators_pkey PRIMARY KEY (id);


--
-- Name: spree_checks spree_checks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_checks
    ADD CONSTRAINT spree_checks_pkey PRIMARY KEY (id);


--
-- Name: spree_cms_pages spree_cms_pages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_cms_pages
    ADD CONSTRAINT spree_cms_pages_pkey PRIMARY KEY (id);


--
-- Name: spree_cms_sections spree_cms_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_cms_sections
    ADD CONSTRAINT spree_cms_sections_pkey PRIMARY KEY (id);


--
-- Name: spree_countries spree_countries_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_countries
    ADD CONSTRAINT spree_countries_pkey PRIMARY KEY (id);


--
-- Name: spree_credit_cards spree_credit_cards_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_credit_cards
    ADD CONSTRAINT spree_credit_cards_pkey PRIMARY KEY (id);


--
-- Name: spree_customer_returns spree_customer_returns_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_customer_returns
    ADD CONSTRAINT spree_customer_returns_pkey PRIMARY KEY (id);


--
-- Name: spree_data_feeds spree_data_feeds_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_data_feeds
    ADD CONSTRAINT spree_data_feeds_pkey PRIMARY KEY (id);


--
-- Name: spree_digital_links spree_digital_links_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_digital_links
    ADD CONSTRAINT spree_digital_links_pkey PRIMARY KEY (id);


--
-- Name: spree_digitals spree_digitals_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_digitals
    ADD CONSTRAINT spree_digitals_pkey PRIMARY KEY (id);


--
-- Name: spree_gateways spree_gateways_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_gateways
    ADD CONSTRAINT spree_gateways_pkey PRIMARY KEY (id);


--
-- Name: spree_inventory_units spree_inventory_units_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_inventory_units
    ADD CONSTRAINT spree_inventory_units_pkey PRIMARY KEY (id);


--
-- Name: spree_line_items spree_line_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_line_items
    ADD CONSTRAINT spree_line_items_pkey PRIMARY KEY (id);


--
-- Name: spree_log_entries spree_log_entries_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_log_entries
    ADD CONSTRAINT spree_log_entries_pkey PRIMARY KEY (id);


--
-- Name: spree_menu_items spree_menu_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_menu_items
    ADD CONSTRAINT spree_menu_items_pkey PRIMARY KEY (id);


--
-- Name: spree_menus spree_menus_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_menus
    ADD CONSTRAINT spree_menus_pkey PRIMARY KEY (id);


--
-- Name: spree_oauth_access_grants spree_oauth_access_grants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_oauth_access_grants
    ADD CONSTRAINT spree_oauth_access_grants_pkey PRIMARY KEY (id);


--
-- Name: spree_oauth_access_tokens spree_oauth_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_oauth_access_tokens
    ADD CONSTRAINT spree_oauth_access_tokens_pkey PRIMARY KEY (id);


--
-- Name: spree_oauth_applications spree_oauth_applications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_oauth_applications
    ADD CONSTRAINT spree_oauth_applications_pkey PRIMARY KEY (id);


--
-- Name: spree_option_type_prototypes spree_option_type_prototypes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_type_prototypes
    ADD CONSTRAINT spree_option_type_prototypes_pkey PRIMARY KEY (id);


--
-- Name: spree_option_type_translations spree_option_type_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_type_translations
    ADD CONSTRAINT spree_option_type_translations_pkey PRIMARY KEY (id);


--
-- Name: spree_option_types spree_option_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_types
    ADD CONSTRAINT spree_option_types_pkey PRIMARY KEY (id);


--
-- Name: spree_option_value_translations spree_option_value_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_value_translations
    ADD CONSTRAINT spree_option_value_translations_pkey PRIMARY KEY (id);


--
-- Name: spree_option_value_variants spree_option_value_variants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_value_variants
    ADD CONSTRAINT spree_option_value_variants_pkey PRIMARY KEY (id);


--
-- Name: spree_option_values spree_option_values_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_values
    ADD CONSTRAINT spree_option_values_pkey PRIMARY KEY (id);


--
-- Name: spree_order_promotions spree_order_promotions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_order_promotions
    ADD CONSTRAINT spree_order_promotions_pkey PRIMARY KEY (id);


--
-- Name: spree_orders spree_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_orders
    ADD CONSTRAINT spree_orders_pkey PRIMARY KEY (id);


--
-- Name: spree_payment_capture_events spree_payment_capture_events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_payment_capture_events
    ADD CONSTRAINT spree_payment_capture_events_pkey PRIMARY KEY (id);


--
-- Name: spree_payment_methods spree_payment_methods_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_payment_methods
    ADD CONSTRAINT spree_payment_methods_pkey PRIMARY KEY (id);


--
-- Name: spree_payment_sources spree_payment_sources_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_payment_sources
    ADD CONSTRAINT spree_payment_sources_pkey PRIMARY KEY (id);


--
-- Name: spree_payments spree_payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_payments
    ADD CONSTRAINT spree_payments_pkey PRIMARY KEY (id);


--
-- Name: spree_preferences spree_preferences_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_preferences
    ADD CONSTRAINT spree_preferences_pkey PRIMARY KEY (id);


--
-- Name: spree_prices spree_prices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_prices
    ADD CONSTRAINT spree_prices_pkey PRIMARY KEY (id);


--
-- Name: spree_product_option_types spree_product_option_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_option_types
    ADD CONSTRAINT spree_product_option_types_pkey PRIMARY KEY (id);


--
-- Name: spree_product_promotion_rules spree_product_promotion_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_promotion_rules
    ADD CONSTRAINT spree_product_promotion_rules_pkey PRIMARY KEY (id);


--
-- Name: spree_product_properties spree_product_properties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_properties
    ADD CONSTRAINT spree_product_properties_pkey PRIMARY KEY (id);


--
-- Name: spree_product_property_translations spree_product_property_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_property_translations
    ADD CONSTRAINT spree_product_property_translations_pkey PRIMARY KEY (id);


--
-- Name: spree_product_translations spree_product_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_translations
    ADD CONSTRAINT spree_product_translations_pkey PRIMARY KEY (id);


--
-- Name: spree_products spree_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_products
    ADD CONSTRAINT spree_products_pkey PRIMARY KEY (id);


--
-- Name: spree_products_stores spree_products_stores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_products_stores
    ADD CONSTRAINT spree_products_stores_pkey PRIMARY KEY (id);


--
-- Name: spree_products_taxons spree_products_taxons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_products_taxons
    ADD CONSTRAINT spree_products_taxons_pkey PRIMARY KEY (id);


--
-- Name: spree_promotion_action_line_items spree_promotion_action_line_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_action_line_items
    ADD CONSTRAINT spree_promotion_action_line_items_pkey PRIMARY KEY (id);


--
-- Name: spree_promotion_actions spree_promotion_actions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_actions
    ADD CONSTRAINT spree_promotion_actions_pkey PRIMARY KEY (id);


--
-- Name: spree_promotion_categories spree_promotion_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_categories
    ADD CONSTRAINT spree_promotion_categories_pkey PRIMARY KEY (id);


--
-- Name: spree_promotion_rule_taxons spree_promotion_rule_taxons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_rule_taxons
    ADD CONSTRAINT spree_promotion_rule_taxons_pkey PRIMARY KEY (id);


--
-- Name: spree_promotion_rule_users spree_promotion_rule_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_rule_users
    ADD CONSTRAINT spree_promotion_rule_users_pkey PRIMARY KEY (id);


--
-- Name: spree_promotion_rules spree_promotion_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotion_rules
    ADD CONSTRAINT spree_promotion_rules_pkey PRIMARY KEY (id);


--
-- Name: spree_promotions spree_promotions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotions
    ADD CONSTRAINT spree_promotions_pkey PRIMARY KEY (id);


--
-- Name: spree_promotions_stores spree_promotions_stores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_promotions_stores
    ADD CONSTRAINT spree_promotions_stores_pkey PRIMARY KEY (id);


--
-- Name: spree_properties spree_properties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_properties
    ADD CONSTRAINT spree_properties_pkey PRIMARY KEY (id);


--
-- Name: spree_property_prototypes spree_property_prototypes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_property_prototypes
    ADD CONSTRAINT spree_property_prototypes_pkey PRIMARY KEY (id);


--
-- Name: spree_property_translations spree_property_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_property_translations
    ADD CONSTRAINT spree_property_translations_pkey PRIMARY KEY (id);


--
-- Name: spree_prototype_taxons spree_prototype_taxons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_prototype_taxons
    ADD CONSTRAINT spree_prototype_taxons_pkey PRIMARY KEY (id);


--
-- Name: spree_prototypes spree_prototypes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_prototypes
    ADD CONSTRAINT spree_prototypes_pkey PRIMARY KEY (id);


--
-- Name: spree_refund_reasons spree_refund_reasons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_refund_reasons
    ADD CONSTRAINT spree_refund_reasons_pkey PRIMARY KEY (id);


--
-- Name: spree_refunds spree_refunds_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_refunds
    ADD CONSTRAINT spree_refunds_pkey PRIMARY KEY (id);


--
-- Name: spree_reimbursement_credits spree_reimbursement_credits_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_reimbursement_credits
    ADD CONSTRAINT spree_reimbursement_credits_pkey PRIMARY KEY (id);


--
-- Name: spree_reimbursement_types spree_reimbursement_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_reimbursement_types
    ADD CONSTRAINT spree_reimbursement_types_pkey PRIMARY KEY (id);


--
-- Name: spree_reimbursements spree_reimbursements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_reimbursements
    ADD CONSTRAINT spree_reimbursements_pkey PRIMARY KEY (id);


--
-- Name: spree_return_authorization_reasons spree_return_authorization_reasons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_return_authorization_reasons
    ADD CONSTRAINT spree_return_authorization_reasons_pkey PRIMARY KEY (id);


--
-- Name: spree_return_authorizations spree_return_authorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_return_authorizations
    ADD CONSTRAINT spree_return_authorizations_pkey PRIMARY KEY (id);


--
-- Name: spree_return_items spree_return_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_return_items
    ADD CONSTRAINT spree_return_items_pkey PRIMARY KEY (id);


--
-- Name: spree_role_users spree_role_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_role_users
    ADD CONSTRAINT spree_role_users_pkey PRIMARY KEY (id);


--
-- Name: spree_roles spree_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_roles
    ADD CONSTRAINT spree_roles_pkey PRIMARY KEY (id);


--
-- Name: spree_shipments spree_shipments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipments
    ADD CONSTRAINT spree_shipments_pkey PRIMARY KEY (id);


--
-- Name: spree_shipping_categories spree_shipping_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipping_categories
    ADD CONSTRAINT spree_shipping_categories_pkey PRIMARY KEY (id);


--
-- Name: spree_shipping_method_categories spree_shipping_method_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipping_method_categories
    ADD CONSTRAINT spree_shipping_method_categories_pkey PRIMARY KEY (id);


--
-- Name: spree_shipping_method_zones spree_shipping_method_zones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipping_method_zones
    ADD CONSTRAINT spree_shipping_method_zones_pkey PRIMARY KEY (id);


--
-- Name: spree_shipping_methods spree_shipping_methods_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipping_methods
    ADD CONSTRAINT spree_shipping_methods_pkey PRIMARY KEY (id);


--
-- Name: spree_shipping_rates spree_shipping_rates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_shipping_rates
    ADD CONSTRAINT spree_shipping_rates_pkey PRIMARY KEY (id);


--
-- Name: spree_state_changes spree_state_changes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_state_changes
    ADD CONSTRAINT spree_state_changes_pkey PRIMARY KEY (id);


--
-- Name: spree_states spree_states_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_states
    ADD CONSTRAINT spree_states_pkey PRIMARY KEY (id);


--
-- Name: spree_stock_items spree_stock_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_stock_items
    ADD CONSTRAINT spree_stock_items_pkey PRIMARY KEY (id);


--
-- Name: spree_stock_locations spree_stock_locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_stock_locations
    ADD CONSTRAINT spree_stock_locations_pkey PRIMARY KEY (id);


--
-- Name: spree_stock_movements spree_stock_movements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_stock_movements
    ADD CONSTRAINT spree_stock_movements_pkey PRIMARY KEY (id);


--
-- Name: spree_stock_transfers spree_stock_transfers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_stock_transfers
    ADD CONSTRAINT spree_stock_transfers_pkey PRIMARY KEY (id);


--
-- Name: spree_store_credit_categories spree_store_credit_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_credit_categories
    ADD CONSTRAINT spree_store_credit_categories_pkey PRIMARY KEY (id);


--
-- Name: spree_store_credit_events spree_store_credit_events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_credit_events
    ADD CONSTRAINT spree_store_credit_events_pkey PRIMARY KEY (id);


--
-- Name: spree_store_credit_types spree_store_credit_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_credit_types
    ADD CONSTRAINT spree_store_credit_types_pkey PRIMARY KEY (id);


--
-- Name: spree_store_credits spree_store_credits_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_credits
    ADD CONSTRAINT spree_store_credits_pkey PRIMARY KEY (id);


--
-- Name: spree_store_translations spree_store_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_translations
    ADD CONSTRAINT spree_store_translations_pkey PRIMARY KEY (id);


--
-- Name: spree_stores spree_stores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_stores
    ADD CONSTRAINT spree_stores_pkey PRIMARY KEY (id);


--
-- Name: spree_tax_categories spree_tax_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_tax_categories
    ADD CONSTRAINT spree_tax_categories_pkey PRIMARY KEY (id);


--
-- Name: spree_tax_rates spree_tax_rates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_tax_rates
    ADD CONSTRAINT spree_tax_rates_pkey PRIMARY KEY (id);


--
-- Name: spree_taxon_translations spree_taxon_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_taxon_translations
    ADD CONSTRAINT spree_taxon_translations_pkey PRIMARY KEY (id);


--
-- Name: spree_taxonomies spree_taxonomies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_taxonomies
    ADD CONSTRAINT spree_taxonomies_pkey PRIMARY KEY (id);


--
-- Name: spree_taxonomy_translations spree_taxonomy_translations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_taxonomy_translations
    ADD CONSTRAINT spree_taxonomy_translations_pkey PRIMARY KEY (id);


--
-- Name: spree_taxons spree_taxons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_taxons
    ADD CONSTRAINT spree_taxons_pkey PRIMARY KEY (id);


--
-- Name: spree_trackers spree_trackers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_trackers
    ADD CONSTRAINT spree_trackers_pkey PRIMARY KEY (id);


--
-- Name: spree_users spree_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_users
    ADD CONSTRAINT spree_users_pkey PRIMARY KEY (id);


--
-- Name: spree_variants spree_variants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_variants
    ADD CONSTRAINT spree_variants_pkey PRIMARY KEY (id);


--
-- Name: spree_webhooks_events spree_webhooks_events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_webhooks_events
    ADD CONSTRAINT spree_webhooks_events_pkey PRIMARY KEY (id);


--
-- Name: spree_webhooks_subscribers spree_webhooks_subscribers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_webhooks_subscribers
    ADD CONSTRAINT spree_webhooks_subscribers_pkey PRIMARY KEY (id);


--
-- Name: spree_wished_items spree_wished_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_wished_items
    ADD CONSTRAINT spree_wished_items_pkey PRIMARY KEY (id);


--
-- Name: spree_wishlists spree_wishlists_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_wishlists
    ADD CONSTRAINT spree_wishlists_pkey PRIMARY KEY (id);


--
-- Name: spree_zone_members spree_zone_members_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_zone_members
    ADD CONSTRAINT spree_zone_members_pkey PRIMARY KEY (id);


--
-- Name: spree_zones spree_zones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_zones
    ADD CONSTRAINT spree_zones_pkey PRIMARY KEY (id);


--
-- Name: email_idx_unique; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX email_idx_unique ON public.spree_users USING btree (email);


--
-- Name: index_action_mailbox_inbound_emails_uniqueness; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_action_mailbox_inbound_emails_uniqueness ON public.action_mailbox_inbound_emails USING btree (message_id, message_checksum);


--
-- Name: index_action_text_rich_texts_uniqueness; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_action_text_rich_texts_uniqueness ON public.action_text_rich_texts USING btree (record_type, record_id, name);


--
-- Name: index_active_storage_attachments_on_blob_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_active_storage_attachments_on_blob_id ON public.active_storage_attachments USING btree (blob_id);


--
-- Name: index_active_storage_attachments_uniqueness; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_active_storage_attachments_uniqueness ON public.active_storage_attachments USING btree (record_type, record_id, name, blob_id);


--
-- Name: index_active_storage_blobs_on_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_active_storage_blobs_on_key ON public.active_storage_blobs USING btree (key);


--
-- Name: index_active_storage_variant_records_uniqueness; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_active_storage_variant_records_uniqueness ON public.active_storage_variant_records USING btree (blob_id, variation_digest);


--
-- Name: index_addresses_on_firstname; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_addresses_on_firstname ON public.spree_addresses USING btree (firstname);


--
-- Name: index_addresses_on_lastname; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_addresses_on_lastname ON public.spree_addresses USING btree (lastname);


--
-- Name: index_assets_on_viewable_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_assets_on_viewable_id ON public.spree_assets USING btree (viewable_id);


--
-- Name: index_assets_on_viewable_type_and_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_assets_on_viewable_type_and_type ON public.spree_assets USING btree (viewable_type, type);


--
-- Name: index_friendly_id_slugs_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_friendly_id_slugs_on_deleted_at ON public.friendly_id_slugs USING btree (deleted_at);


--
-- Name: index_friendly_id_slugs_on_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_friendly_id_slugs_on_locale ON public.friendly_id_slugs USING btree (locale);


--
-- Name: index_friendly_id_slugs_on_slug_and_sluggable_type_and_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_friendly_id_slugs_on_slug_and_sluggable_type_and_locale ON public.friendly_id_slugs USING btree (slug, sluggable_type, locale);


--
-- Name: index_friendly_id_slugs_on_sluggable_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_friendly_id_slugs_on_sluggable_id ON public.friendly_id_slugs USING btree (sluggable_id);


--
-- Name: index_friendly_id_slugs_on_sluggable_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_friendly_id_slugs_on_sluggable_type ON public.friendly_id_slugs USING btree (sluggable_type);


--
-- Name: index_friendly_id_slugs_unique; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_friendly_id_slugs_unique ON public.friendly_id_slugs USING btree (slug, sluggable_type, scope, locale);


--
-- Name: index_inventory_units_on_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_inventory_units_on_order_id ON public.spree_inventory_units USING btree (order_id);


--
-- Name: index_inventory_units_on_shipment_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_inventory_units_on_shipment_id ON public.spree_inventory_units USING btree (shipment_id);


--
-- Name: index_inventory_units_on_variant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_inventory_units_on_variant_id ON public.spree_inventory_units USING btree (variant_id);


--
-- Name: index_option_values_variants_on_variant_id_and_option_value_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_option_values_variants_on_variant_id_and_option_value_id ON public.spree_option_value_variants USING btree (variant_id, option_value_id);


--
-- Name: index_payment_sources_on_type_and_gateway_payment_profile_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_payment_sources_on_type_and_gateway_payment_profile_id ON public.spree_payment_sources USING btree (type, gateway_payment_profile_id);


--
-- Name: index_product_properties_on_product_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_product_properties_on_product_id ON public.spree_product_properties USING btree (product_id);


--
-- Name: index_products_promotion_rules_on_product_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_products_promotion_rules_on_product_id ON public.spree_product_promotion_rules USING btree (product_id);


--
-- Name: index_products_promotion_rules_on_promotion_rule_and_product; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_products_promotion_rules_on_promotion_rule_and_product ON public.spree_product_promotion_rules USING btree (promotion_rule_id, product_id);


--
-- Name: index_promotion_rules_on_product_group_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_promotion_rules_on_product_group_id ON public.spree_promotion_rules USING btree (product_group_id);


--
-- Name: index_promotion_rules_on_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_promotion_rules_on_user_id ON public.spree_promotion_rules USING btree (user_id);


--
-- Name: index_promotion_rules_users_on_promotion_rule_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_promotion_rules_users_on_promotion_rule_id ON public.spree_promotion_rule_users USING btree (promotion_rule_id);


--
-- Name: index_promotion_rules_users_on_user_id_and_promotion_rule_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_promotion_rules_users_on_user_id_and_promotion_rule_id ON public.spree_promotion_rule_users USING btree (user_id, promotion_rule_id);


--
-- Name: index_property_prototypes_on_prototype_id_and_property_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_property_prototypes_on_prototype_id_and_property_id ON public.spree_property_prototypes USING btree (prototype_id, property_id);


--
-- Name: index_refunds_on_refund_reason_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_refunds_on_refund_reason_id ON public.spree_refunds USING btree (refund_reason_id);


--
-- Name: index_reimbursement_credits_on_creditable_id_and_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_reimbursement_credits_on_creditable_id_and_type ON public.spree_reimbursement_credits USING btree (creditable_id, creditable_type);


--
-- Name: index_return_authorizations_on_return_authorization_reason_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_return_authorizations_on_return_authorization_reason_id ON public.spree_return_authorizations USING btree (return_authorization_reason_id);


--
-- Name: index_return_items_on_customer_return_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_return_items_on_customer_return_id ON public.spree_return_items USING btree (customer_return_id);


--
-- Name: index_spree_addresses_on_country_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_addresses_on_country_id ON public.spree_addresses USING btree (country_id);


--
-- Name: index_spree_addresses_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_addresses_on_deleted_at ON public.spree_addresses USING btree (deleted_at);


--
-- Name: index_spree_addresses_on_state_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_addresses_on_state_id ON public.spree_addresses USING btree (state_id);


--
-- Name: index_spree_addresses_on_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_addresses_on_user_id ON public.spree_addresses USING btree (user_id);


--
-- Name: index_spree_adjustments_on_adjustable_id_and_adjustable_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_adjustments_on_adjustable_id_and_adjustable_type ON public.spree_adjustments USING btree (adjustable_id, adjustable_type);


--
-- Name: index_spree_adjustments_on_eligible; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_adjustments_on_eligible ON public.spree_adjustments USING btree (eligible);


--
-- Name: index_spree_adjustments_on_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_adjustments_on_order_id ON public.spree_adjustments USING btree (order_id);


--
-- Name: index_spree_adjustments_on_source_id_and_source_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_adjustments_on_source_id_and_source_type ON public.spree_adjustments USING btree (source_id, source_type);


--
-- Name: index_spree_assets_on_position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_assets_on_position ON public.spree_assets USING btree ("position");


--
-- Name: index_spree_calculators_on_calculable_id_and_calculable_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_calculators_on_calculable_id_and_calculable_type ON public.spree_calculators USING btree (calculable_id, calculable_type);


--
-- Name: index_spree_calculators_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_calculators_on_deleted_at ON public.spree_calculators USING btree (deleted_at);


--
-- Name: index_spree_calculators_on_id_and_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_calculators_on_id_and_type ON public.spree_calculators USING btree (id, type);


--
-- Name: index_spree_checks_on_payment_method_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_checks_on_payment_method_id ON public.spree_checks USING btree (payment_method_id);


--
-- Name: index_spree_checks_on_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_checks_on_user_id ON public.spree_checks USING btree (user_id);


--
-- Name: index_spree_cms_pages_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_cms_pages_on_deleted_at ON public.spree_cms_pages USING btree (deleted_at);


--
-- Name: index_spree_cms_pages_on_slug_and_store_id_and_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_cms_pages_on_slug_and_store_id_and_deleted_at ON public.spree_cms_pages USING btree (slug, store_id, deleted_at);


--
-- Name: index_spree_cms_pages_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_cms_pages_on_store_id ON public.spree_cms_pages USING btree (store_id);


--
-- Name: index_spree_cms_pages_on_store_id_and_locale_and_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_cms_pages_on_store_id_and_locale_and_type ON public.spree_cms_pages USING btree (store_id, locale, type);


--
-- Name: index_spree_cms_pages_on_title_and_type_and_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_cms_pages_on_title_and_type_and_store_id ON public.spree_cms_pages USING btree (title, type, store_id);


--
-- Name: index_spree_cms_pages_on_visible; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_cms_pages_on_visible ON public.spree_cms_pages USING btree (visible);


--
-- Name: index_spree_cms_sections_on_cms_page_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_cms_sections_on_cms_page_id ON public.spree_cms_sections USING btree (cms_page_id);


--
-- Name: index_spree_cms_sections_on_linked_resource; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_cms_sections_on_linked_resource ON public.spree_cms_sections USING btree (linked_resource_type, linked_resource_id);


--
-- Name: index_spree_cms_sections_on_position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_cms_sections_on_position ON public.spree_cms_sections USING btree ("position");


--
-- Name: index_spree_cms_sections_on_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_cms_sections_on_type ON public.spree_cms_sections USING btree (type);


--
-- Name: index_spree_countries_on_iso; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_countries_on_iso ON public.spree_countries USING btree (iso);


--
-- Name: index_spree_countries_on_iso3; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_countries_on_iso3 ON public.spree_countries USING btree (iso3);


--
-- Name: index_spree_countries_on_iso_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_countries_on_iso_name ON public.spree_countries USING btree (iso_name);


--
-- Name: index_spree_countries_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_countries_on_name ON public.spree_countries USING btree (name);


--
-- Name: index_spree_credit_cards_on_address_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_credit_cards_on_address_id ON public.spree_credit_cards USING btree (address_id);


--
-- Name: index_spree_credit_cards_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_credit_cards_on_deleted_at ON public.spree_credit_cards USING btree (deleted_at);


--
-- Name: index_spree_credit_cards_on_payment_method_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_credit_cards_on_payment_method_id ON public.spree_credit_cards USING btree (payment_method_id);


--
-- Name: index_spree_credit_cards_on_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_credit_cards_on_user_id ON public.spree_credit_cards USING btree (user_id);


--
-- Name: index_spree_customer_returns_on_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_customer_returns_on_number ON public.spree_customer_returns USING btree (number);


--
-- Name: index_spree_customer_returns_on_stock_location_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_customer_returns_on_stock_location_id ON public.spree_customer_returns USING btree (stock_location_id);


--
-- Name: index_spree_customer_returns_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_customer_returns_on_store_id ON public.spree_customer_returns USING btree (store_id);


--
-- Name: index_spree_data_feeds_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_data_feeds_on_store_id ON public.spree_data_feeds USING btree (store_id);


--
-- Name: index_spree_data_feeds_on_store_id_and_slug_and_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_data_feeds_on_store_id_and_slug_and_type ON public.spree_data_feeds USING btree (store_id, slug, type);


--
-- Name: index_spree_digital_links_on_digital_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_digital_links_on_digital_id ON public.spree_digital_links USING btree (digital_id);


--
-- Name: index_spree_digital_links_on_line_item_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_digital_links_on_line_item_id ON public.spree_digital_links USING btree (line_item_id);


--
-- Name: index_spree_digital_links_on_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_digital_links_on_token ON public.spree_digital_links USING btree (token);


--
-- Name: index_spree_digitals_on_variant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_digitals_on_variant_id ON public.spree_digitals USING btree (variant_id);


--
-- Name: index_spree_gateways_on_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_gateways_on_active ON public.spree_gateways USING btree (active);


--
-- Name: index_spree_gateways_on_test_mode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_gateways_on_test_mode ON public.spree_gateways USING btree (test_mode);


--
-- Name: index_spree_inventory_units_on_line_item_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_inventory_units_on_line_item_id ON public.spree_inventory_units USING btree (line_item_id);


--
-- Name: index_spree_inventory_units_on_original_return_item_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_inventory_units_on_original_return_item_id ON public.spree_inventory_units USING btree (original_return_item_id);


--
-- Name: index_spree_line_items_on_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_line_items_on_order_id ON public.spree_line_items USING btree (order_id);


--
-- Name: index_spree_line_items_on_tax_category_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_line_items_on_tax_category_id ON public.spree_line_items USING btree (tax_category_id);


--
-- Name: index_spree_line_items_on_variant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_line_items_on_variant_id ON public.spree_line_items USING btree (variant_id);


--
-- Name: index_spree_log_entries_on_source_id_and_source_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_log_entries_on_source_id_and_source_type ON public.spree_log_entries USING btree (source_id, source_type);


--
-- Name: index_spree_menu_items_on_code; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_menu_items_on_code ON public.spree_menu_items USING btree (code);


--
-- Name: index_spree_menu_items_on_depth; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_menu_items_on_depth ON public.spree_menu_items USING btree (depth);


--
-- Name: index_spree_menu_items_on_item_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_menu_items_on_item_type ON public.spree_menu_items USING btree (item_type);


--
-- Name: index_spree_menu_items_on_lft; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_menu_items_on_lft ON public.spree_menu_items USING btree (lft);


--
-- Name: index_spree_menu_items_on_linked_resource; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_menu_items_on_linked_resource ON public.spree_menu_items USING btree (linked_resource_type, linked_resource_id);


--
-- Name: index_spree_menu_items_on_menu_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_menu_items_on_menu_id ON public.spree_menu_items USING btree (menu_id);


--
-- Name: index_spree_menu_items_on_parent_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_menu_items_on_parent_id ON public.spree_menu_items USING btree (parent_id);


--
-- Name: index_spree_menu_items_on_rgt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_menu_items_on_rgt ON public.spree_menu_items USING btree (rgt);


--
-- Name: index_spree_menus_on_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_menus_on_locale ON public.spree_menus USING btree (locale);


--
-- Name: index_spree_menus_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_menus_on_store_id ON public.spree_menus USING btree (store_id);


--
-- Name: index_spree_menus_on_store_id_and_location_and_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_menus_on_store_id_and_location_and_locale ON public.spree_menus USING btree (store_id, location, locale);


--
-- Name: index_spree_oauth_access_grants_on_application_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_oauth_access_grants_on_application_id ON public.spree_oauth_access_grants USING btree (application_id);


--
-- Name: index_spree_oauth_access_grants_on_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_oauth_access_grants_on_token ON public.spree_oauth_access_grants USING btree (token);


--
-- Name: index_spree_oauth_access_tokens_on_application_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_oauth_access_tokens_on_application_id ON public.spree_oauth_access_tokens USING btree (application_id);


--
-- Name: index_spree_oauth_access_tokens_on_refresh_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_oauth_access_tokens_on_refresh_token ON public.spree_oauth_access_tokens USING btree (refresh_token);


--
-- Name: index_spree_oauth_access_tokens_on_resource_owner_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_oauth_access_tokens_on_resource_owner_id ON public.spree_oauth_access_tokens USING btree (resource_owner_id);


--
-- Name: index_spree_oauth_access_tokens_on_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_oauth_access_tokens_on_token ON public.spree_oauth_access_tokens USING btree (token);


--
-- Name: index_spree_oauth_applications_on_uid; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_oauth_applications_on_uid ON public.spree_oauth_applications USING btree (uid);


--
-- Name: index_spree_option_type_prototypes_on_option_type_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_type_prototypes_on_option_type_id ON public.spree_option_type_prototypes USING btree (option_type_id);


--
-- Name: index_spree_option_type_prototypes_on_prototype_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_type_prototypes_on_prototype_id ON public.spree_option_type_prototypes USING btree (prototype_id);


--
-- Name: index_spree_option_type_translations_on_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_type_translations_on_locale ON public.spree_option_type_translations USING btree (locale);


--
-- Name: index_spree_option_types_on_filterable; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_types_on_filterable ON public.spree_option_types USING btree (filterable);


--
-- Name: index_spree_option_types_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_types_on_name ON public.spree_option_types USING btree (name);


--
-- Name: index_spree_option_types_on_position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_types_on_position ON public.spree_option_types USING btree ("position");


--
-- Name: index_spree_option_value_translations_on_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_value_translations_on_locale ON public.spree_option_value_translations USING btree (locale);


--
-- Name: index_spree_option_value_variants_on_option_value_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_value_variants_on_option_value_id ON public.spree_option_value_variants USING btree (option_value_id);


--
-- Name: index_spree_option_value_variants_on_variant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_value_variants_on_variant_id ON public.spree_option_value_variants USING btree (variant_id);


--
-- Name: index_spree_option_values_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_values_on_name ON public.spree_option_values USING btree (name);


--
-- Name: index_spree_option_values_on_option_type_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_values_on_option_type_id ON public.spree_option_values USING btree (option_type_id);


--
-- Name: index_spree_option_values_on_position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_option_values_on_position ON public.spree_option_values USING btree ("position");


--
-- Name: index_spree_order_promotions_on_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_order_promotions_on_order_id ON public.spree_order_promotions USING btree (order_id);


--
-- Name: index_spree_order_promotions_on_promotion_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_order_promotions_on_promotion_id ON public.spree_order_promotions USING btree (promotion_id);


--
-- Name: index_spree_order_promotions_on_promotion_id_and_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_order_promotions_on_promotion_id_and_order_id ON public.spree_order_promotions USING btree (promotion_id, order_id);


--
-- Name: index_spree_orders_on_approver_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_approver_id ON public.spree_orders USING btree (approver_id);


--
-- Name: index_spree_orders_on_bill_address_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_bill_address_id ON public.spree_orders USING btree (bill_address_id);


--
-- Name: index_spree_orders_on_canceler_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_canceler_id ON public.spree_orders USING btree (canceler_id);


--
-- Name: index_spree_orders_on_completed_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_completed_at ON public.spree_orders USING btree (completed_at);


--
-- Name: index_spree_orders_on_confirmation_delivered; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_confirmation_delivered ON public.spree_orders USING btree (confirmation_delivered);


--
-- Name: index_spree_orders_on_considered_risky; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_considered_risky ON public.spree_orders USING btree (considered_risky);


--
-- Name: index_spree_orders_on_created_by_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_created_by_id ON public.spree_orders USING btree (created_by_id);


--
-- Name: index_spree_orders_on_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_orders_on_number ON public.spree_orders USING btree (number);


--
-- Name: index_spree_orders_on_ship_address_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_ship_address_id ON public.spree_orders USING btree (ship_address_id);


--
-- Name: index_spree_orders_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_store_id ON public.spree_orders USING btree (store_id);


--
-- Name: index_spree_orders_on_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_token ON public.spree_orders USING btree (token);


--
-- Name: index_spree_orders_on_user_id_and_created_by_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_orders_on_user_id_and_created_by_id ON public.spree_orders USING btree (user_id, created_by_id);


--
-- Name: index_spree_payment_capture_events_on_payment_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payment_capture_events_on_payment_id ON public.spree_payment_capture_events USING btree (payment_id);


--
-- Name: index_spree_payment_methods_on_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payment_methods_on_id ON public.spree_payment_methods USING btree (id);


--
-- Name: index_spree_payment_methods_on_id_and_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payment_methods_on_id_and_type ON public.spree_payment_methods USING btree (id, type);


--
-- Name: index_spree_payment_methods_stores_on_payment_method_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payment_methods_stores_on_payment_method_id ON public.spree_payment_methods_stores USING btree (payment_method_id);


--
-- Name: index_spree_payment_methods_stores_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payment_methods_stores_on_store_id ON public.spree_payment_methods_stores USING btree (store_id);


--
-- Name: index_spree_payment_sources_on_payment_method_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payment_sources_on_payment_method_id ON public.spree_payment_sources USING btree (payment_method_id);


--
-- Name: index_spree_payment_sources_on_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payment_sources_on_type ON public.spree_payment_sources USING btree (type);


--
-- Name: index_spree_payment_sources_on_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payment_sources_on_user_id ON public.spree_payment_sources USING btree (user_id);


--
-- Name: index_spree_payments_on_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_payments_on_number ON public.spree_payments USING btree (number);


--
-- Name: index_spree_payments_on_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payments_on_order_id ON public.spree_payments USING btree (order_id);


--
-- Name: index_spree_payments_on_payment_method_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payments_on_payment_method_id ON public.spree_payments USING btree (payment_method_id);


--
-- Name: index_spree_payments_on_source_id_and_source_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_payments_on_source_id_and_source_type ON public.spree_payments USING btree (source_id, source_type);


--
-- Name: index_spree_preferences_on_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_preferences_on_key ON public.spree_preferences USING btree (key);


--
-- Name: index_spree_prices_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_prices_on_deleted_at ON public.spree_prices USING btree (deleted_at);


--
-- Name: index_spree_prices_on_variant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_prices_on_variant_id ON public.spree_prices USING btree (variant_id);


--
-- Name: index_spree_prices_on_variant_id_and_currency; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_prices_on_variant_id_and_currency ON public.spree_prices USING btree (variant_id, currency);


--
-- Name: index_spree_product_option_types_on_option_type_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_product_option_types_on_option_type_id ON public.spree_product_option_types USING btree (option_type_id);


--
-- Name: index_spree_product_option_types_on_position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_product_option_types_on_position ON public.spree_product_option_types USING btree ("position");


--
-- Name: index_spree_product_option_types_on_product_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_product_option_types_on_product_id ON public.spree_product_option_types USING btree (product_id);


--
-- Name: index_spree_product_properties_on_filter_param; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_product_properties_on_filter_param ON public.spree_product_properties USING btree (filter_param);


--
-- Name: index_spree_product_properties_on_position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_product_properties_on_position ON public.spree_product_properties USING btree ("position");


--
-- Name: index_spree_product_properties_on_property_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_product_properties_on_property_id ON public.spree_product_properties USING btree (property_id);


--
-- Name: index_spree_product_properties_on_property_id_and_product_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_product_properties_on_property_id_and_product_id ON public.spree_product_properties USING btree (property_id, product_id);


--
-- Name: index_spree_product_property_translations_on_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_product_property_translations_on_locale ON public.spree_product_property_translations USING btree (locale);


--
-- Name: index_spree_product_translations_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_product_translations_on_deleted_at ON public.spree_product_translations USING btree (deleted_at);


--
-- Name: index_spree_product_translations_on_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_product_translations_on_locale ON public.spree_product_translations USING btree (locale);


--
-- Name: index_spree_products_on_available_on; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_on_available_on ON public.spree_products USING btree (available_on);


--
-- Name: index_spree_products_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_on_deleted_at ON public.spree_products USING btree (deleted_at);


--
-- Name: index_spree_products_on_discontinue_on; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_on_discontinue_on ON public.spree_products USING btree (discontinue_on);


--
-- Name: index_spree_products_on_make_active_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_on_make_active_at ON public.spree_products USING btree (make_active_at);


--
-- Name: index_spree_products_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_on_name ON public.spree_products USING btree (name);


--
-- Name: index_spree_products_on_shipping_category_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_on_shipping_category_id ON public.spree_products USING btree (shipping_category_id);


--
-- Name: index_spree_products_on_slug; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_products_on_slug ON public.spree_products USING btree (slug);


--
-- Name: index_spree_products_on_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_on_status ON public.spree_products USING btree (status);


--
-- Name: index_spree_products_on_status_and_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_on_status_and_deleted_at ON public.spree_products USING btree (status, deleted_at);


--
-- Name: index_spree_products_on_tax_category_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_on_tax_category_id ON public.spree_products USING btree (tax_category_id);


--
-- Name: index_spree_products_stores_on_product_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_stores_on_product_id ON public.spree_products_stores USING btree (product_id);


--
-- Name: index_spree_products_stores_on_product_id_and_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_products_stores_on_product_id_and_store_id ON public.spree_products_stores USING btree (product_id, store_id);


--
-- Name: index_spree_products_stores_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_stores_on_store_id ON public.spree_products_stores USING btree (store_id);


--
-- Name: index_spree_products_taxons_on_position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_taxons_on_position ON public.spree_products_taxons USING btree ("position");


--
-- Name: index_spree_products_taxons_on_product_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_taxons_on_product_id ON public.spree_products_taxons USING btree (product_id);


--
-- Name: index_spree_products_taxons_on_product_id_and_taxon_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_products_taxons_on_product_id_and_taxon_id ON public.spree_products_taxons USING btree (product_id, taxon_id);


--
-- Name: index_spree_products_taxons_on_taxon_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_products_taxons_on_taxon_id ON public.spree_products_taxons USING btree (taxon_id);


--
-- Name: index_spree_promotion_action_line_items_on_promotion_action_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotion_action_line_items_on_promotion_action_id ON public.spree_promotion_action_line_items USING btree (promotion_action_id);


--
-- Name: index_spree_promotion_action_line_items_on_variant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotion_action_line_items_on_variant_id ON public.spree_promotion_action_line_items USING btree (variant_id);


--
-- Name: index_spree_promotion_actions_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotion_actions_on_deleted_at ON public.spree_promotion_actions USING btree (deleted_at);


--
-- Name: index_spree_promotion_actions_on_id_and_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotion_actions_on_id_and_type ON public.spree_promotion_actions USING btree (id, type);


--
-- Name: index_spree_promotion_actions_on_promotion_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotion_actions_on_promotion_id ON public.spree_promotion_actions USING btree (promotion_id);


--
-- Name: index_spree_promotion_rule_taxons_on_promotion_rule_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotion_rule_taxons_on_promotion_rule_id ON public.spree_promotion_rule_taxons USING btree (promotion_rule_id);


--
-- Name: index_spree_promotion_rule_taxons_on_taxon_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotion_rule_taxons_on_taxon_id ON public.spree_promotion_rule_taxons USING btree (taxon_id);


--
-- Name: index_spree_promotion_rules_on_promotion_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotion_rules_on_promotion_id ON public.spree_promotion_rules USING btree (promotion_id);


--
-- Name: index_spree_promotions_on_advertise; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotions_on_advertise ON public.spree_promotions USING btree (advertise);


--
-- Name: index_spree_promotions_on_code; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotions_on_code ON public.spree_promotions USING btree (code);


--
-- Name: index_spree_promotions_on_expires_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotions_on_expires_at ON public.spree_promotions USING btree (expires_at);


--
-- Name: index_spree_promotions_on_id_and_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotions_on_id_and_type ON public.spree_promotions USING btree (id, type);


--
-- Name: index_spree_promotions_on_path; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotions_on_path ON public.spree_promotions USING btree (path);


--
-- Name: index_spree_promotions_on_promotion_category_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotions_on_promotion_category_id ON public.spree_promotions USING btree (promotion_category_id);


--
-- Name: index_spree_promotions_on_starts_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotions_on_starts_at ON public.spree_promotions USING btree (starts_at);


--
-- Name: index_spree_promotions_stores_on_promotion_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotions_stores_on_promotion_id ON public.spree_promotions_stores USING btree (promotion_id);


--
-- Name: index_spree_promotions_stores_on_promotion_id_and_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_promotions_stores_on_promotion_id_and_store_id ON public.spree_promotions_stores USING btree (promotion_id, store_id);


--
-- Name: index_spree_promotions_stores_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_promotions_stores_on_store_id ON public.spree_promotions_stores USING btree (store_id);


--
-- Name: index_spree_properties_on_filter_param; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_properties_on_filter_param ON public.spree_properties USING btree (filter_param);


--
-- Name: index_spree_properties_on_filterable; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_properties_on_filterable ON public.spree_properties USING btree (filterable);


--
-- Name: index_spree_properties_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_properties_on_name ON public.spree_properties USING btree (name);


--
-- Name: index_spree_property_prototypes_on_property_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_property_prototypes_on_property_id ON public.spree_property_prototypes USING btree (property_id);


--
-- Name: index_spree_property_prototypes_on_prototype_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_property_prototypes_on_prototype_id ON public.spree_property_prototypes USING btree (prototype_id);


--
-- Name: index_spree_property_translations_on_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_property_translations_on_locale ON public.spree_property_translations USING btree (locale);


--
-- Name: index_spree_prototype_taxons_on_prototype_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_prototype_taxons_on_prototype_id ON public.spree_prototype_taxons USING btree (prototype_id);


--
-- Name: index_spree_prototype_taxons_on_prototype_id_and_taxon_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_prototype_taxons_on_prototype_id_and_taxon_id ON public.spree_prototype_taxons USING btree (prototype_id, taxon_id);


--
-- Name: index_spree_prototype_taxons_on_taxon_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_prototype_taxons_on_taxon_id ON public.spree_prototype_taxons USING btree (taxon_id);


--
-- Name: index_spree_refund_reasons_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_refund_reasons_on_name ON public.spree_refund_reasons USING btree (name);


--
-- Name: index_spree_refunds_on_payment_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_refunds_on_payment_id ON public.spree_refunds USING btree (payment_id);


--
-- Name: index_spree_refunds_on_reimbursement_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_refunds_on_reimbursement_id ON public.spree_refunds USING btree (reimbursement_id);


--
-- Name: index_spree_reimbursement_credits_on_reimbursement_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_reimbursement_credits_on_reimbursement_id ON public.spree_reimbursement_credits USING btree (reimbursement_id);


--
-- Name: index_spree_reimbursement_types_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_reimbursement_types_on_name ON public.spree_reimbursement_types USING btree (name);


--
-- Name: index_spree_reimbursement_types_on_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_reimbursement_types_on_type ON public.spree_reimbursement_types USING btree (type);


--
-- Name: index_spree_reimbursements_on_customer_return_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_reimbursements_on_customer_return_id ON public.spree_reimbursements USING btree (customer_return_id);


--
-- Name: index_spree_reimbursements_on_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_reimbursements_on_number ON public.spree_reimbursements USING btree (number);


--
-- Name: index_spree_reimbursements_on_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_reimbursements_on_order_id ON public.spree_reimbursements USING btree (order_id);


--
-- Name: index_spree_return_authorization_reasons_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_return_authorization_reasons_on_name ON public.spree_return_authorization_reasons USING btree (name);


--
-- Name: index_spree_return_authorizations_on_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_return_authorizations_on_number ON public.spree_return_authorizations USING btree (number);


--
-- Name: index_spree_return_authorizations_on_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_return_authorizations_on_order_id ON public.spree_return_authorizations USING btree (order_id);


--
-- Name: index_spree_return_authorizations_on_stock_location_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_return_authorizations_on_stock_location_id ON public.spree_return_authorizations USING btree (stock_location_id);


--
-- Name: index_spree_return_items_on_exchange_variant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_return_items_on_exchange_variant_id ON public.spree_return_items USING btree (exchange_variant_id);


--
-- Name: index_spree_return_items_on_inventory_unit_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_return_items_on_inventory_unit_id ON public.spree_return_items USING btree (inventory_unit_id);


--
-- Name: index_spree_return_items_on_override_reimbursement_type_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_return_items_on_override_reimbursement_type_id ON public.spree_return_items USING btree (override_reimbursement_type_id);


--
-- Name: index_spree_return_items_on_preferred_reimbursement_type_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_return_items_on_preferred_reimbursement_type_id ON public.spree_return_items USING btree (preferred_reimbursement_type_id);


--
-- Name: index_spree_return_items_on_reimbursement_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_return_items_on_reimbursement_id ON public.spree_return_items USING btree (reimbursement_id);


--
-- Name: index_spree_return_items_on_return_authorization_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_return_items_on_return_authorization_id ON public.spree_return_items USING btree (return_authorization_id);


--
-- Name: index_spree_role_users_on_role_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_role_users_on_role_id ON public.spree_role_users USING btree (role_id);


--
-- Name: index_spree_role_users_on_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_role_users_on_user_id ON public.spree_role_users USING btree (user_id);


--
-- Name: index_spree_roles_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_roles_on_name ON public.spree_roles USING btree (name);


--
-- Name: index_spree_shipments_on_address_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipments_on_address_id ON public.spree_shipments USING btree (address_id);


--
-- Name: index_spree_shipments_on_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_shipments_on_number ON public.spree_shipments USING btree (number);


--
-- Name: index_spree_shipments_on_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipments_on_order_id ON public.spree_shipments USING btree (order_id);


--
-- Name: index_spree_shipments_on_stock_location_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipments_on_stock_location_id ON public.spree_shipments USING btree (stock_location_id);


--
-- Name: index_spree_shipping_categories_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_categories_on_name ON public.spree_shipping_categories USING btree (name);


--
-- Name: index_spree_shipping_method_categories_on_shipping_category_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_method_categories_on_shipping_category_id ON public.spree_shipping_method_categories USING btree (shipping_category_id);


--
-- Name: index_spree_shipping_method_categories_on_shipping_method_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_method_categories_on_shipping_method_id ON public.spree_shipping_method_categories USING btree (shipping_method_id);


--
-- Name: index_spree_shipping_method_zones_on_shipping_method_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_method_zones_on_shipping_method_id ON public.spree_shipping_method_zones USING btree (shipping_method_id);


--
-- Name: index_spree_shipping_method_zones_on_zone_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_method_zones_on_zone_id ON public.spree_shipping_method_zones USING btree (zone_id);


--
-- Name: index_spree_shipping_methods_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_methods_on_deleted_at ON public.spree_shipping_methods USING btree (deleted_at);


--
-- Name: index_spree_shipping_methods_on_tax_category_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_methods_on_tax_category_id ON public.spree_shipping_methods USING btree (tax_category_id);


--
-- Name: index_spree_shipping_rates_on_selected; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_rates_on_selected ON public.spree_shipping_rates USING btree (selected);


--
-- Name: index_spree_shipping_rates_on_shipment_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_rates_on_shipment_id ON public.spree_shipping_rates USING btree (shipment_id);


--
-- Name: index_spree_shipping_rates_on_shipping_method_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_rates_on_shipping_method_id ON public.spree_shipping_rates USING btree (shipping_method_id);


--
-- Name: index_spree_shipping_rates_on_tax_rate_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_shipping_rates_on_tax_rate_id ON public.spree_shipping_rates USING btree (tax_rate_id);


--
-- Name: index_spree_state_changes_on_stateful_id_and_stateful_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_state_changes_on_stateful_id_and_stateful_type ON public.spree_state_changes USING btree (stateful_id, stateful_type);


--
-- Name: index_spree_states_on_country_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_states_on_country_id ON public.spree_states USING btree (country_id);


--
-- Name: index_spree_stock_items_on_backorderable; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_items_on_backorderable ON public.spree_stock_items USING btree (backorderable);


--
-- Name: index_spree_stock_items_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_items_on_deleted_at ON public.spree_stock_items USING btree (deleted_at);


--
-- Name: index_spree_stock_items_on_stock_location_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_items_on_stock_location_id ON public.spree_stock_items USING btree (stock_location_id);


--
-- Name: index_spree_stock_items_on_variant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_items_on_variant_id ON public.spree_stock_items USING btree (variant_id);


--
-- Name: index_spree_stock_locations_on_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_locations_on_active ON public.spree_stock_locations USING btree (active);


--
-- Name: index_spree_stock_locations_on_backorderable_default; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_locations_on_backorderable_default ON public.spree_stock_locations USING btree (backorderable_default);


--
-- Name: index_spree_stock_locations_on_country_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_locations_on_country_id ON public.spree_stock_locations USING btree (country_id);


--
-- Name: index_spree_stock_locations_on_propagate_all_variants; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_locations_on_propagate_all_variants ON public.spree_stock_locations USING btree (propagate_all_variants);


--
-- Name: index_spree_stock_locations_on_state_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_locations_on_state_id ON public.spree_stock_locations USING btree (state_id);


--
-- Name: index_spree_stock_movements_on_stock_item_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_movements_on_stock_item_id ON public.spree_stock_movements USING btree (stock_item_id);


--
-- Name: index_spree_stock_transfers_on_destination_location_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_transfers_on_destination_location_id ON public.spree_stock_transfers USING btree (destination_location_id);


--
-- Name: index_spree_stock_transfers_on_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_stock_transfers_on_number ON public.spree_stock_transfers USING btree (number);


--
-- Name: index_spree_stock_transfers_on_source_location_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stock_transfers_on_source_location_id ON public.spree_stock_transfers USING btree (source_location_id);


--
-- Name: index_spree_store_credit_events_on_store_credit_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_store_credit_events_on_store_credit_id ON public.spree_store_credit_events USING btree (store_credit_id);


--
-- Name: index_spree_store_credit_types_on_priority; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_store_credit_types_on_priority ON public.spree_store_credit_types USING btree (priority);


--
-- Name: index_spree_store_credits_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_store_credits_on_deleted_at ON public.spree_store_credits USING btree (deleted_at);


--
-- Name: index_spree_store_credits_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_store_credits_on_store_id ON public.spree_store_credits USING btree (store_id);


--
-- Name: index_spree_store_credits_on_type_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_store_credits_on_type_id ON public.spree_store_credits USING btree (type_id);


--
-- Name: index_spree_store_credits_on_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_store_credits_on_user_id ON public.spree_store_credits USING btree (user_id);


--
-- Name: index_spree_store_translations_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_store_translations_on_deleted_at ON public.spree_store_translations USING btree (deleted_at);


--
-- Name: index_spree_store_translations_on_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_store_translations_on_locale ON public.spree_store_translations USING btree (locale);


--
-- Name: index_spree_store_translations_on_spree_store_id_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_store_translations_on_spree_store_id_locale ON public.spree_store_translations USING btree (spree_store_id, locale);


--
-- Name: index_spree_stores_on_code; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_stores_on_code ON public.spree_stores USING btree (code);


--
-- Name: index_spree_stores_on_default; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stores_on_default ON public.spree_stores USING btree ("default");


--
-- Name: index_spree_stores_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stores_on_deleted_at ON public.spree_stores USING btree (deleted_at);


--
-- Name: index_spree_stores_on_url; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_stores_on_url ON public.spree_stores USING btree (url);


--
-- Name: index_spree_tax_categories_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_tax_categories_on_deleted_at ON public.spree_tax_categories USING btree (deleted_at);


--
-- Name: index_spree_tax_categories_on_is_default; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_tax_categories_on_is_default ON public.spree_tax_categories USING btree (is_default);


--
-- Name: index_spree_tax_rates_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_tax_rates_on_deleted_at ON public.spree_tax_rates USING btree (deleted_at);


--
-- Name: index_spree_tax_rates_on_included_in_price; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_tax_rates_on_included_in_price ON public.spree_tax_rates USING btree (included_in_price);


--
-- Name: index_spree_tax_rates_on_show_rate_in_label; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_tax_rates_on_show_rate_in_label ON public.spree_tax_rates USING btree (show_rate_in_label);


--
-- Name: index_spree_tax_rates_on_tax_category_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_tax_rates_on_tax_category_id ON public.spree_tax_rates USING btree (tax_category_id);


--
-- Name: index_spree_tax_rates_on_zone_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_tax_rates_on_zone_id ON public.spree_tax_rates USING btree (zone_id);


--
-- Name: index_spree_taxon_translations_on_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_taxon_translations_on_locale ON public.spree_taxon_translations USING btree (locale);


--
-- Name: index_spree_taxon_translations_on_spree_taxon_id_and_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_taxon_translations_on_spree_taxon_id_and_locale ON public.spree_taxon_translations USING btree (spree_taxon_id, locale);


--
-- Name: index_spree_taxonomies_on_name_and_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_taxonomies_on_name_and_store_id ON public.spree_taxonomies USING btree (name, store_id);


--
-- Name: index_spree_taxonomies_on_position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_taxonomies_on_position ON public.spree_taxonomies USING btree ("position");


--
-- Name: index_spree_taxonomies_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_taxonomies_on_store_id ON public.spree_taxonomies USING btree (store_id);


--
-- Name: index_spree_taxonomy_translations_on_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_taxonomy_translations_on_locale ON public.spree_taxonomy_translations USING btree (locale);


--
-- Name: index_spree_taxonomy_translations_on_spree_taxonomy_id_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_taxonomy_translations_on_spree_taxonomy_id_locale ON public.spree_taxonomy_translations USING btree (spree_taxonomy_id, locale);


--
-- Name: index_spree_taxons_on_lft; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_taxons_on_lft ON public.spree_taxons USING btree (lft);


--
-- Name: index_spree_taxons_on_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_taxons_on_name ON public.spree_taxons USING btree (name);


--
-- Name: index_spree_taxons_on_name_and_parent_id_and_taxonomy_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_taxons_on_name_and_parent_id_and_taxonomy_id ON public.spree_taxons USING btree (name, parent_id, taxonomy_id);


--
-- Name: index_spree_taxons_on_permalink_and_parent_id_and_taxonomy_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_taxons_on_permalink_and_parent_id_and_taxonomy_id ON public.spree_taxons USING btree (permalink, parent_id, taxonomy_id);


--
-- Name: index_spree_taxons_on_position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_taxons_on_position ON public.spree_taxons USING btree ("position");


--
-- Name: index_spree_taxons_on_rgt; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_taxons_on_rgt ON public.spree_taxons USING btree (rgt);


--
-- Name: index_spree_trackers_on_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_trackers_on_active ON public.spree_trackers USING btree (active);


--
-- Name: index_spree_users_on_bill_address_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_users_on_bill_address_id ON public.spree_users USING btree (bill_address_id);


--
-- Name: index_spree_users_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_users_on_deleted_at ON public.spree_users USING btree (deleted_at);


--
-- Name: index_spree_users_on_ship_address_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_users_on_ship_address_id ON public.spree_users USING btree (ship_address_id);


--
-- Name: index_spree_users_on_spree_api_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_users_on_spree_api_key ON public.spree_users USING btree (spree_api_key);


--
-- Name: index_spree_variants_on_barcode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_variants_on_barcode ON public.spree_variants USING btree (barcode);


--
-- Name: index_spree_variants_on_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_variants_on_deleted_at ON public.spree_variants USING btree (deleted_at);


--
-- Name: index_spree_variants_on_discontinue_on; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_variants_on_discontinue_on ON public.spree_variants USING btree (discontinue_on);


--
-- Name: index_spree_variants_on_is_master; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_variants_on_is_master ON public.spree_variants USING btree (is_master);


--
-- Name: index_spree_variants_on_position; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_variants_on_position ON public.spree_variants USING btree ("position");


--
-- Name: index_spree_variants_on_product_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_variants_on_product_id ON public.spree_variants USING btree (product_id);


--
-- Name: index_spree_variants_on_sku; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_variants_on_sku ON public.spree_variants USING btree (sku);


--
-- Name: index_spree_variants_on_tax_category_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_variants_on_tax_category_id ON public.spree_variants USING btree (tax_category_id);


--
-- Name: index_spree_variants_on_track_inventory; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_variants_on_track_inventory ON public.spree_variants USING btree (track_inventory);


--
-- Name: index_spree_webhooks_events_on_response_code; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_webhooks_events_on_response_code ON public.spree_webhooks_events USING btree (response_code);


--
-- Name: index_spree_webhooks_events_on_subscriber_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_webhooks_events_on_subscriber_id ON public.spree_webhooks_events USING btree (subscriber_id);


--
-- Name: index_spree_webhooks_events_on_success; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_webhooks_events_on_success ON public.spree_webhooks_events USING btree (success);


--
-- Name: index_spree_webhooks_subscribers_on_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_webhooks_subscribers_on_active ON public.spree_webhooks_subscribers USING btree (active);


--
-- Name: index_spree_wished_items_on_variant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_wished_items_on_variant_id ON public.spree_wished_items USING btree (variant_id);


--
-- Name: index_spree_wished_items_on_variant_id_and_wishlist_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_wished_items_on_variant_id_and_wishlist_id ON public.spree_wished_items USING btree (variant_id, wishlist_id);


--
-- Name: index_spree_wished_items_on_wishlist_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_wished_items_on_wishlist_id ON public.spree_wished_items USING btree (wishlist_id);


--
-- Name: index_spree_wishlists_on_store_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_wishlists_on_store_id ON public.spree_wishlists USING btree (store_id);


--
-- Name: index_spree_wishlists_on_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX index_spree_wishlists_on_token ON public.spree_wishlists USING btree (token);


--
-- Name: index_spree_wishlists_on_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_wishlists_on_user_id ON public.spree_wishlists USING btree (user_id);


--
-- Name: index_spree_wishlists_on_user_id_and_is_default; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_wishlists_on_user_id_and_is_default ON public.spree_wishlists USING btree (user_id, is_default);


--
-- Name: index_spree_zone_members_on_zone_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_zone_members_on_zone_id ON public.spree_zone_members USING btree (zone_id);


--
-- Name: index_spree_zone_members_on_zoneable_id_and_zoneable_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_zone_members_on_zoneable_id_and_zoneable_type ON public.spree_zone_members USING btree (zoneable_id, zoneable_type);


--
-- Name: index_spree_zones_on_default_tax; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_zones_on_default_tax ON public.spree_zones USING btree (default_tax);


--
-- Name: index_spree_zones_on_kind; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_spree_zones_on_kind ON public.spree_zones USING btree (kind);


--
-- Name: index_stock_movements_on_originator_id_and_originator_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_stock_movements_on_originator_id_and_originator_type ON public.spree_stock_movements USING btree (originator_id, originator_type);


--
-- Name: index_taxons_on_parent_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_taxons_on_parent_id ON public.spree_taxons USING btree (parent_id);


--
-- Name: index_taxons_on_permalink; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_taxons_on_permalink ON public.spree_taxons USING btree (permalink);


--
-- Name: index_taxons_on_taxonomy_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX index_taxons_on_taxonomy_id ON public.spree_taxons USING btree (taxonomy_id);


--
-- Name: payment_mentod_id_store_id_unique_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX payment_mentod_id_store_id_unique_index ON public.spree_payment_methods_stores USING btree (payment_method_id, store_id);


--
-- Name: polymorphic_owner_oauth_access_grants; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX polymorphic_owner_oauth_access_grants ON public.spree_oauth_access_grants USING btree (resource_owner_id, resource_owner_type);


--
-- Name: polymorphic_owner_oauth_access_tokens; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX polymorphic_owner_oauth_access_tokens ON public.spree_oauth_access_tokens USING btree (resource_owner_id, resource_owner_type);


--
-- Name: spree_option_type_prototypes_prototype_id_option_type_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX spree_option_type_prototypes_prototype_id_option_type_id ON public.spree_option_type_prototypes USING btree (prototype_id, option_type_id);


--
-- Name: spree_shipping_rates_join_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX spree_shipping_rates_join_index ON public.spree_shipping_rates USING btree (shipment_id, shipping_method_id);


--
-- Name: spree_store_credit_events_originator; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX spree_store_credit_events_originator ON public.spree_store_credit_events USING btree (originator_id, originator_type);


--
-- Name: spree_store_credits_originator; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX spree_store_credits_originator ON public.spree_store_credits USING btree (originator_id, originator_type);


--
-- Name: stock_item_by_loc_and_var_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX stock_item_by_loc_and_var_id ON public.spree_stock_items USING btree (stock_location_id, variant_id);


--
-- Name: stock_item_by_loc_var_id_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX stock_item_by_loc_var_id_deleted_at ON public.spree_stock_items USING btree (stock_location_id, variant_id, (COALESCE(deleted_at, '1970-01-01 00:00:00'::timestamp without time zone)));


--
-- Name: unique_option_type_id_per_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX unique_option_type_id_per_locale ON public.spree_option_type_translations USING btree (spree_option_type_id, locale);


--
-- Name: unique_option_value_id_per_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX unique_option_value_id_per_locale ON public.spree_option_value_translations USING btree (spree_option_value_id, locale);


--
-- Name: unique_permalink_per_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX unique_permalink_per_locale ON public.spree_taxon_translations USING btree (locale, permalink);


--
-- Name: unique_product_id_per_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX unique_product_id_per_locale ON public.spree_product_translations USING btree (spree_product_id, locale);


--
-- Name: unique_product_property_id_per_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX unique_product_property_id_per_locale ON public.spree_product_property_translations USING btree (spree_product_property_id, locale);


--
-- Name: unique_property_id_per_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX unique_property_id_per_locale ON public.spree_property_translations USING btree (spree_property_id, locale);


--
-- Name: unique_slug_per_locale; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX unique_slug_per_locale ON public.spree_product_translations USING btree (locale, slug);


--
-- Name: unique_spree_shipping_method_categories; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX unique_spree_shipping_method_categories ON public.spree_shipping_method_categories USING btree (shipping_category_id, shipping_method_id);


--
-- Name: spree_store_translations fk_rails_197d0c4bbd; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_store_translations
    ADD CONSTRAINT fk_rails_197d0c4bbd FOREIGN KEY (spree_store_id) REFERENCES public.spree_stores(id);


--
-- Name: spree_payment_sources fk_rails_5dcc0dfe0d; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_payment_sources
    ADD CONSTRAINT fk_rails_5dcc0dfe0d FOREIGN KEY (user_id) REFERENCES public.spree_users(id);


--
-- Name: spree_option_value_translations fk_rails_70138a1aef; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_value_translations
    ADD CONSTRAINT fk_rails_70138a1aef FOREIGN KEY (spree_option_value_id) REFERENCES public.spree_option_values(id);


--
-- Name: spree_product_translations fk_rails_7eb5601038; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_translations
    ADD CONSTRAINT fk_rails_7eb5601038 FOREIGN KEY (spree_product_id) REFERENCES public.spree_products(id);


--
-- Name: spree_oauth_access_grants fk_rails_8049be136c; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_oauth_access_grants
    ADD CONSTRAINT fk_rails_8049be136c FOREIGN KEY (application_id) REFERENCES public.spree_oauth_applications(id);


--
-- Name: active_storage_variant_records fk_rails_993965df05; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT fk_rails_993965df05 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: spree_taxon_translations fk_rails_9fd93ebfb0; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_taxon_translations
    ADD CONSTRAINT fk_rails_9fd93ebfb0 FOREIGN KEY (spree_taxon_id) REFERENCES public.spree_taxons(id);


--
-- Name: spree_payment_sources fk_rails_a344a41636; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_payment_sources
    ADD CONSTRAINT fk_rails_a344a41636 FOREIGN KEY (payment_method_id) REFERENCES public.spree_payment_methods(id);


--
-- Name: spree_property_translations fk_rails_a48eeeca2c; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_property_translations
    ADD CONSTRAINT fk_rails_a48eeeca2c FOREIGN KEY (spree_property_id) REFERENCES public.spree_properties(id);


--
-- Name: spree_product_property_translations fk_rails_acec880691; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_product_property_translations
    ADD CONSTRAINT fk_rails_acec880691 FOREIGN KEY (spree_product_property_id) REFERENCES public.spree_product_properties(id);


--
-- Name: spree_taxonomy_translations fk_rails_b306143421; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_taxonomy_translations
    ADD CONSTRAINT fk_rails_b306143421 FOREIGN KEY (spree_taxonomy_id) REFERENCES public.spree_taxonomies(id);


--
-- Name: active_storage_attachments fk_rails_c3b3935057; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT fk_rails_c3b3935057 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: spree_oauth_access_tokens fk_rails_c9894c7021; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_oauth_access_tokens
    ADD CONSTRAINT fk_rails_c9894c7021 FOREIGN KEY (application_id) REFERENCES public.spree_oauth_applications(id);


--
-- Name: spree_option_type_translations fk_rails_ef425c2e25; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.spree_option_type_translations
    ADD CONSTRAINT fk_rails_ef425c2e25 FOREIGN KEY (spree_option_type_id) REFERENCES public.spree_option_types(id);


--
-- PostgreSQL database dump complete
--

