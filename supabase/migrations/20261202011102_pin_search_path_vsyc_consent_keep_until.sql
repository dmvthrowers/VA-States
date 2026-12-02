-- Pin search_path on the consent retention helper (Supabase advisor:
-- function_search_path_mutable). It only uses built-ins, so an empty path is safe.
-- Applied to the live project on 2026-12-02.
alter function public.vsyc_consent_keep_until(integer, date) set search_path = '';
