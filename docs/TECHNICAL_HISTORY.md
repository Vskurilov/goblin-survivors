# Техническая история и материалы

Снимок до удаления административной системы: [632900391d3e223ce32c4dab6d804548c56441b9](https://github.com/Vskurilov/goblin-survivors/tree/632900391d3e223ce32c4dab6d804548c56441b9) и ветка archive/pre-cleanup-2026-12-12. История не является действующими инструкциями.

- [История решений и измерений](https://github.com/Vskurilov/goblin-survivors/blob/632900391d3e223ce32c4dab6d804548c56441b9/coordination/DEV_LOG.md).
- [Технические контракты, кандидаты, R14/R15 и результаты](https://github.com/Vskurilov/goblin-survivors/blob/632900391d3e223ce32c4dab6d804548c56441b9/plans/DEVELOPER_STATE.md).
- [Результаты и ограничения проверок](https://github.com/Vskurilov/goblin-survivors/blob/632900391d3e223ce32c4dab6d804548c56441b9/qa/QA_STATE.md); [первичные отчёты](../qa/reports/).
- [Внешние артефакты, исходные GDD, Runner, TI1, evidence, контрольные суммы](https://github.com/Vskurilov/goblin-survivors/blob/632900391d3e223ce32c4dab6d804548c56441b9/coordination/RESOURCE_INDEX.md); [Drive](https://drive.google.com/drive/folders/1JpnUg3d332bwSVJeX0Bc5a016KB1pbOO).
- [История резервных копий](https://github.com/Vskurilov/goblin-survivors/blob/632900391d3e223ce32c4dab6d804548c56441b9/coordination/BACKUP_LOG.md).

C8.1a принят. C8.1b не принят; S09.6 функционально достаточен только для проверенного frozen 02.4x с variance, не strict PASS и не performance evidence. R14/R15 — проекты исправлений, не завершённая реализация. R14: достоверность counts/denominators/coverage; R15: lossy trace не восстанавливает binary digest; строгий byte comparator сохраняется. TI1 — диагностический overlay. Новых тестов в ходе документарной очистки не выполнялось.
