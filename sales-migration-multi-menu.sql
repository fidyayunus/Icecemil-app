-- Jalankan sekali di Supabase SQL Editor untuk mengaktifkan pesanan multi-menu.
-- Tidak menghapus atau mengubah transaksi yang sudah tersimpan.
alter table public.sales_records
  add column if not exists transaction_id uuid;

create index if not exists sales_records_transaction_id_idx
  on public.sales_records (transaction_id);
