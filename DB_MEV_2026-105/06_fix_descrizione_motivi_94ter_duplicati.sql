-- 20261209-MEV_2026-105_SG
-- Motivi art. 94 ter con norma duplicata nella lista (RV_MEANING || ' - ' || RV_ABBREVIATION):
-- RV_MEANING non deve contenere la norma; RV_ABBREVIATION contiene solo la norma.
UPDATE CG_REF_CODES
   SET RV_MEANING      = TRIM(SUBSTR(RV_MEANING, 1, INSTR(RV_MEANING, ' - Art. 94 ter') - 1)),
       RV_ABBREVIATION = TRIM(SUBSTR(RV_ABBREVIATION, INSTR(RV_ABBREVIATION, ' - Art. 94 ter') + 3))
 WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO'
   AND RV_LOW_VALUE IN ('1210', '2175', '2176', '2711', '2712', '0711')
   AND INSTR(RV_MEANING, ' - Art. 94 ter') > 0
   AND INSTR(RV_ABBREVIATION, ' - Art. 94 ter') > 0;
COMMIT;
