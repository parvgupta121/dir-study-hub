-- Run this once in Supabase SQL Editor to enable editing existing community notes.
create policy "Authors update own notes" on public.community_notes for update to authenticated using (auth.uid() = author_id) with check (auth.uid() = author_id);
grant update on public.community_notes to authenticated;
