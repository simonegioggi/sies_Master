-- 20261214-MEV_2026-105_SG
-- Patch da applicare ai database in cui e' gia' stato lanciato aggiorna_db.sh (siesto, sies, siesrm)
-- 1) POSIZIONE_GIURIDICA 56: l'abbreviazione deve essere PRIMA (come le altre posizioni "Libero")
-- 2) TEMPLATE OE14_94T (motivo 0766): clone di OE14 (motivo 5504), non eseguito dallo script 04
-- 3) Allineamento descrizioni (MOTIVO_PROVVEDIMENTO 0713,0714,0760,0761,0763,0765,0766,0767; dettaglio 0764)
-- Script idempotente. NON fa parte della consegna al cliente (il cliente riceve gli script 01-07 gia' corretti).
UPDATE CG_REF_CODES SET RV_ABBREVIATION = 'PRIMA', RV_MEANING = 'Libero ex art. 94 Ter DPR 309/90'
 WHERE RV_DOMAIN = 'POSIZIONE_GIURIDICA' AND RV_LOW_VALUE = '56';

UPDATE CG_REF_CODES SET RV_HIGH_VALUE = 'LS-LIB94', RV_ABBREVIATION = NULL, RV_MEANING = 'con contestuale Sospensione - Libero ex art. 94 ter DPR 309/90' WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO' AND RV_LOW_VALUE = '0760';
UPDATE CG_REF_CODES SET RV_HIGH_VALUE = 'OE-S-AC-ADDPR94', RV_ABBREVIATION = 'Ordine Esecuzione con Sospensione - Altra causa - Arresti domiciliari ex art. 94 TerDPR309/90', RV_MEANING = 'con contestuale Sospensione - C.C.  Altra causa - Arresti domiciliari ex art. 94 ter DPR309/90' WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO' AND RV_LOW_VALUE = '0761';
UPDATE CG_REF_CODES SET RV_HIGH_VALUE = NULL, RV_ABBREVIATION = 'Revoca  Decreto di Sospensione art. 656 co. 8 c.p.p. - Custodia cautelare - Altra Causa - Arresti domiciliari ex art. 94 Ter DPR 309/90', RV_MEANING = 'Revoca  Decreto di Sospensione art. 656 co. 8 c.p.p. - Custodia cautelare - Altra Causa - Arresti domiciliari ex art. 94 Ter DPR 309/90' WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO' AND RV_LOW_VALUE = '0763';
UPDATE CG_REF_CODES SET RV_HIGH_VALUE = 'OE-DET-AC-CC-94T', RV_ABBREVIATION = 'Detenuto per altra causa - Custodia cautelare - Arresti domiciliari ex art. 94 DPR309/90', RV_MEANING = 'Ordine di esecuzione - Detenuto per altra causa Arresti Domiciliari ex art 94 ter dpr 309/90' WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO' AND RV_LOW_VALUE = '0765';
UPDATE CG_REF_CODES SET RV_HIGH_VALUE = 'OE-QC-AD', RV_ABBREVIATION = 'Ordine di esecuzione per la carcerazione  con traduzione - Questa causa - Arresti domiciliari ex art. 94 Ter DPR 309/90', RV_MEANING = 'per la carcerazione  con traduzione - Questa causa - Arresti domiciliari ex art. 94 Ter  DPR309/90' WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO' AND RV_LOW_VALUE = '0766';
UPDATE CG_REF_CODES SET RV_HIGH_VALUE = NULL, RV_ABBREVIATION = 'Revoca  Decreto di Sospensione art. 656 co. 8 c.p.p. - Custodia cautelare - Altra Causa - Arresti domiciliari ex art. 94 Ter DPR 309/90', RV_MEANING = 'Revoca  Decreto di Sospensione art. 656 co. 8 c.p.p. - Arresti domiciliari ex art. 94 Ter DPR 309/90' WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO' AND RV_LOW_VALUE = '0767';
UPDATE CG_REF_CODES SET RV_HIGH_VALUE = 'C002', RV_ABBREVIATION = 'art.  94 ter DPR 309', RV_MEANING = 'Revoca Detenzione Domiciliare - art.  94 ter DPR 309/90  ' WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO' AND RV_LOW_VALUE = '0713';
UPDATE CG_REF_CODES SET RV_HIGH_VALUE = 'C067', RV_ABBREVIATION = 'Art. 94 quater c. 3 DPR 309/90 ', RV_MEANING = 'Opposizione in materia di Applicazione Detenzione Domiciliare - Art. 94 quater c. 3 DPR 309/90 ' WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO' AND RV_LOW_VALUE = '0714';

UPDATE DETTAGLIO_PROVVEDIMENTO SET NOTE = 'Ordini di Esecuzione/Scarcerazione ' || UNISTR('\00BB') || ' Sospensione Esecuzione ex art. 656 c.p.p. ' || UNISTR('\00BB') || ' Revoca Sospensione Esecuzione ex art. 656 c.p.p. Libero ex art. 94 DPR 309/90'
 WHERE COD_TIPO_EVENTO = '01' AND COD_TIPO_PROVVEDIMENTO = '04' AND COD_MOTIVO = '0764';

INSERT INTO TEMPLATE
SELECT 'OE14_94T', t.NOME_TEMPLATE, t.DESCR, t.PATH_RICERCA, t.COD_TIPO_EVENTO, t.COD_TIPO_PROVVEDIMENTO, '0766',
       t.FLAG_TEMPLATE, t.COD_ESITO, t.COD_OGGETTO_PROCEDIMENTO, t.MAG_COD_MAGISTRATO, t.COD_TIPO_PROVVEDIMENTO_SIGE
  FROM TEMPLATE t
 WHERE t.ID_TEMPLATE = 'OE14'
   AND NOT EXISTS (SELECT 1 FROM TEMPLATE x WHERE x.ID_TEMPLATE = 'OE14_94T');

COMMIT;
