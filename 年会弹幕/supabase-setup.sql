-- ============================================================
-- 年会弹幕 Supabase 一键建表脚本
-- 使用方法：登录 Supabase → 左侧点 SQL Editor → New query
--           → 全选粘贴本文件全部内容 → 点右下角 Run 运行
-- ============================================================

-- 1. 创建弹幕数据表（如果已存在则跳过）
create table if not exists public.danmaku (
  id uuid default gen_random_uuid() primary key,
  sender_name text not null check (char_length(sender_name) between 1 and 20),
  content text not null check (char_length(content) between 1 and 60),
  color text not null default '#FFE58F',
  created_at timestamptz not null default now()
);

-- 2. 开启行级安全策略（RLS）
alter table public.danmaku enable row level security;

-- 3. 允许所有人读取弹幕（大屏端接收用）
drop policy if exists "允许读取弹幕" on public.danmaku;
create policy "允许读取弹幕"
  on public.danmaku
  for select
  to anon, authenticated
  using (true);

-- 4. 允许所有人发送弹幕（手机扫码发送用）
drop policy if exists "允许发送弹幕" on public.danmaku;
create policy "允许发送弹幕"
  on public.danmaku
  for insert
  to anon, authenticated
  with check (true);

-- 5. 允许应急清屏（大屏端清屏按钮用）
drop policy if exists "允许应急清屏" on public.danmaku;
create policy "允许应急清屏"
  on public.danmaku
  for delete
  to anon, authenticated
  using (true);

-- 6. 把弹幕表加入 Realtime 实时推送（关键一步，否则大屏收不到新消息）
do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'danmaku'
  ) then
    alter publication supabase_realtime add table public.danmaku;
  end if;
end $$;
