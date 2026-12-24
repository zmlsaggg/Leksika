-- Разделы форума в стиле классических форумов (как у Bitcoin Talk / Reddit).
-- Применено на проекте Leksika. Повторный запуск безопасен.
alter table public.темы
  add column if not exists раздел text not null default 'Общение'
  check (char_length(раздел) between 1 and 40);

grant insert (раздел) on public.темы to authenticated;
