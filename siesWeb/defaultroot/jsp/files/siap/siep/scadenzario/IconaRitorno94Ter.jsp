<%-- 20261209-MEV_2026-105_SG: icona "torna indietro" nei dettagli raggiunti da Ricerca Provvedimenti ex art. 94 ter; riesegue la ricerca con gli stessi filtri e la stessa pagina, senza history.go --%>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="f3b.web.IWebConstants" %>
<%@ page import="siap.siep.fascicolo.action.ICostantiFascicoloSiep" %>
<%
  if ("S".equals(request.getParameter("Ritorno94Ter"))) {
    String[] nomiRit = new String[] { IWebConstants.NUM_PAGE, "CountRisultati",
        ICostantiFascicoloSiep.CAMPO_CHIAVE_ANNO_INIZIALE, ICostantiFascicoloSiep.CAMPO_CHIAVE_PROGR_INIZIALE,
        ICostantiFascicoloSiep.CAMPO_CHIAVE_ANNO_FINALE, ICostantiFascicoloSiep.CAMPO_CHIAVE_PROGR_FINALE,
        "GiornoEmissioneIniziale", "MeseEmissioneIniziale", "AnnoEmissioneIniziale",
        "GiornoEmissioneFinale", "MeseEmissioneFinale", "AnnoEmissioneFinale", "tipoNotifica", "estraiDefiniti" };
    StringBuilder urlRit = new StringBuilder(IWebConstants.PG_MAIN).append("?").append(IWebConstants.ACTION_FIELD)
        .append("=siap.siep.scadenzario.action.ActRicercaProvvedimenti94Ter");
    for (int n = 0; n < nomiRit.length; n++) {
      String[] valori = request.getParameterValues(nomiRit[n]);
      for (int v = 0; valori != null && v < valori.length; v++) {
        if (valori[v] != null && valori[v].trim().length() > 0) {
          urlRit.append("&").append(nomiRit[n]).append("=").append(URLEncoder.encode(valori[v].trim(), "ISO-8859-1"));
        }
      }
    }
%>
      <td class="LBG"><a href="<%=urlRit%>"><img align="middle" src="<%=IWebConstants.IMAGES_DIR%>arrowleft24.gif" alt="Torna all'elenco dei provvedimenti ex art. 94 ter" title="Torna all'elenco dei provvedimenti ex art. 94 ter" width="24" height="24" border="0"></a></td>
<%
  }
%>
