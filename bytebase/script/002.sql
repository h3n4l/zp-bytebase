-- Refunds for orders.
CREATE TABLE public.refunds (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES public.orders (id),
    amount numeric(12,2) NOT NULL,
    reason text,
    created_at timestamp NOT NULL DEFAULT now()
);

-- Orders must point at a real customer.
ALTER TABLE public.orders
    ADD CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers (id);

-- Speed up the "orders of a customer" page.
CREATE INDEX orders_customer_id_idx ON public.orders (customer_id);

-- Look up coupons by code.
CREATE INDEX coupons_code_idx ON public.coupons (code);
