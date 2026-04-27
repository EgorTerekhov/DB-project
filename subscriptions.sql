CREATE TABLE if not exists fitness.subscriptions (
    subscription_id NUMERIC PRIMARY KEY,
    client_id NUMERIC,
    start_date DATE,
    end_date DATE,
    type VARCHAR(20) NOT NULL,
    cost numeric check (cost > 0),
    FOREIGN KEY (client_id) REFERENCES fitness.clients(client_id),
    check (start_date < end_date)
);