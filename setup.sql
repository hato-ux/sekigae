-- 席替えアプリ：同期用テーブル（athelete-tracker プロジェクトで1回だけ実行）
-- テスト採点アプリと同じ方式：同期コードはSHA-256でハッシュ化して保存し、
-- テーブルには直接アクセスさせず、コードを知っている端末だけが関数経由で読み書きする。
create table if not exists public.sekigae_store(
  code_hash text not null,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key(code_hash,id)
);
alter table public.sekigae_store enable row level security;
revoke all on public.sekigae_store from anon, authenticated;

create or replace function public.sekigae_pull(p_code text)
returns table(id text, data jsonb, updated_at timestamptz)
language sql security definer set search_path to ''
as $$ select s.id, s.data, s.updated_at from public.sekigae_store s where s.code_hash = public.grader_hash(p_code); $$;

create or replace function public.sekigae_push(p_code text, p_id text, p_data jsonb)
returns void language sql security definer set search_path to ''
as $$
  insert into public.sekigae_store(code_hash,id,data,updated_at)
  values (public.grader_hash(p_code), p_id, p_data, now())
  on conflict (code_hash,id) do update set data = excluded.data, updated_at = now();
$$;

revoke all on function public.sekigae_pull(text) from public;
revoke all on function public.sekigae_push(text,text,jsonb) from public;
grant execute on function public.sekigae_pull(text) to anon, authenticated;
grant execute on function public.sekigae_push(text,text,jsonb) to anon, authenticated;
