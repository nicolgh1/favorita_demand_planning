CREATE TABLE IF NOT EXISTS raw.holidays (
    date DATE,
    type TEXT,
    locale TEXT,
    locale_name TEXT,
    description TEXT,
    transferred BOOLEAN
);

CREATE TABLE IF NOT EXISTs raw.items(
    item_nbr TEXT,
    family TEXT,
    class TEXT,
    perishable BOOLEAN
);

CREATE TABLE IF NOT EXISTs raw.oil(
    date DATE,
    dcoilwtico FLOAT
);

CREATE TABLE IF NOT EXISTs raw.stores(
    store_nbr INTEGER,
    city TEXT,
    state TEXT,
    type TEXT,
    cluster INTEGER
);

CREATE TABLE IF NOT EXISTs raw.test(
    id TEXT,
    date DATE,
    store_nbr INTEGER,
    item_nbr INTEGER,
    onpromotion BOOLEAN
);

CREATE TABLE IF NOT EXISTs raw.train(
    id TEXT,
    date DATE,
    store_nbr INTEGER,
    item_nbr INTEGER,
    unit_sales INTEGER,
    onpromotion BOOLEAN
);