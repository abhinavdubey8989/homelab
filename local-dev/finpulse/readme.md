
# Steps to connect to PG DB of finpulse

```
# go inside container
sudo docker exec -it postgres-local bash

# connect using the finpulse-backend credentials
psql -h localhost -p 5432 -U finpulse_backend_rw_user -d finpulse_db

```

# Inset into user table
```
INSERT INTO users (
    name,
    email,
    password,
    personal_expense_categories
) VALUES (
    'teser user',
    'test@example.com',
    '63a9f0ea7bb98050796b649e85481845',
    ARRAY['rent', 'grocery', 'subscription']
);

```