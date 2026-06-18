DROP TABLE IF EXISTS raw.train;
DROP TABLE IF EXISTS raw.test;
DROP TABLE IF EXISTS raw.items;
DROP TABLE IF EXISTS raw.stores;
DROP TABLE IF EXISTS raw.oil;
DROP TABLE IF EXISTS raw.holidays;

CREATE TABLE IF NOT EXISTS raw.holidays (
    date DATE,
    type TEXT,
    locale TEXT,
    locale_name TEXT,
    description TEXT,
    transferred BOOLEAN
);

CREATE TABLE IF NOT EXISTS raw.items(
    item_nbr INTEGER,
    family TEXT,
    class INTEGER,
    perishable INTEGER
);

CREATE TABLE IF NOT EXISTS raw.oil(
    date DATE,
    dcoilwtico NUMERIC
);

CREATE TABLE IF NOT EXISTS raw.stores(
    store_nbr INTEGER,
    city TEXT,
    state TEXT,
    type TEXT,
    cluster INTEGER
);

CREATE TABLE IF NOT EXISTS raw.test(
    id INTEGER,
    date DATE,
    store_nbr INTEGER,
    item_nbr INTEGER,
    onpromotion BOOLEAN
);

CREATE TABLE IF NOT EXISTS raw.train(
    id INTEGER,
    date DATE,
    store_nbr INTEGER,
    item_nbr INTEGER,
    unit_sales NUMERIC,
    onpromotion BOOLEAN
);