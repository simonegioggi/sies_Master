-- 20261209-MEV_2026-105_SG
-- SIUS: oggetto 0604 (Concessione misure alternative) con descrizione duplicata nella lista.
-- La lista mostra RV_MEANING || ' - ' || RV_ABBREVIATION: la descrizione non deve contenere la norma.
UPDATE CG_REF_CODES
   SET RV_MEANING      = 'Detenzione Domiciliare ex art. 94 ter DPR 309/90',
       RV_ABBREVIATION = 'Art. 94 ter T.U. DPR 309/90'
 WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO'
   AND RV_LOW_VALUE = '0604';
COMMIT;
