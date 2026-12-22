-- 20261211-MEV_2026-105_SG
-- MEV_2026-105 (L. 140/2026) - Template dei nuovi motivi 94 ter (0760-0767) e contenuto istanza 0041
-- I template sono clonati dal motivo analogo (ID_TEMPLATE con suffisso _94T).
-- Script idempotente: le righe gia' presenti vengono saltate.
-- Prerequisito: 01_CG_REF_CODES_DETTAGLIO_SIEP.sql

INSERT INTO CG_REF_CODES
(RV_DOMAIN, RV_LOW_VALUE, RV_HIGH_VALUE, RV_ABBREVIATION, RV_MEANING, RV_ALT2_VALUE, RV_ALT3_VALUE, RV_ALT4_VALUE, RV_ALT5_VALUE)
SELECT 'CONTENUTO_ISTANZA', '0041', NULL, NULL, 'Concessione Detenzione Domiciliare ex art. 94 ter DPR 309/90', NULL, NULL, NULL, NULL FROM DUAL
 WHERE NOT EXISTS (SELECT 1 FROM CG_REF_CODES WHERE RV_DOMAIN = 'CONTENUTO_ISTANZA' AND RV_LOW_VALUE = '0041');

DECLARE
  PROCEDURE clone_template(p_src VARCHAR2, p_dst VARCHAR2) IS
    t TEMPLATE%ROWTYPE;
    n NUMBER;
  BEGIN
    FOR c IN (SELECT * FROM TEMPLATE WHERE COD_MOTIVO = p_src) LOOP
      SELECT COUNT(*) INTO n FROM TEMPLATE WHERE ID_TEMPLATE = c.ID_TEMPLATE || '_94T';
      IF n = 0 THEN
        t := c;
        t.ID_TEMPLATE := c.ID_TEMPLATE || '_94T';
        t.COD_MOTIVO := p_dst;
        INSERT INTO TEMPLATE VALUES t;
      END IF;
    END LOOP;
  END;

  FUNCTION cod_by_sigla(p_sigla VARCHAR2) RETURN VARCHAR2 IS
    v CG_REF_CODES.RV_LOW_VALUE%TYPE;
  BEGIN
    SELECT RV_LOW_VALUE INTO v FROM CG_REF_CODES
     WHERE RV_DOMAIN = 'MOTIVO_PROVVEDIMENTO' AND RV_HIGH_VALUE = p_sigla
       AND RV_LOW_VALUE NOT BETWEEN '0760' AND '0767' AND ROWNUM = 1;
    RETURN v;
  END;
BEGIN
  clone_template('0061', '0760');
  clone_template(cod_by_sigla('OE-S-AC-ADDPR'), '0761');
  clone_template(cod_by_sigla('OE-CS-ADDPR'), '0762');
  clone_template('5521', '0763');
  clone_template('0078', '0764');
  clone_template(cod_by_sigla('OE-DET-AC-CC-ADDPR'), '0765');
  clone_template(cod_by_sigla('OE-QC-AD'), '0766');
  clone_template('5516', '0767');
  COMMIT;
END;
/
