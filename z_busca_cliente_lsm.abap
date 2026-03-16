REPORT z_busca_cliente_lsm.

*--- 1. Estruturas e Tabelas
TYPE-POOLS: slis.

TYPES: BEGIN OF ty_clientes,
         kunnr TYPE kna1-kunnr,
         name1 TYPE kna1-name1,
         ort01 TYPE kna1-ort01,
         land1 TYPE kna1-land1,
         landx TYPE t005t-landx,
         telf1 TYPE kna1-telf1,
       END OF ty_clientes.

DATA: it_clientes TYPE TABLE OF ty_clientes,
      it_fieldcat TYPE slis_t_fieldcat_alv,
      wa_fieldcat TYPE slis_fieldcat_alv.

*--- 2. Tela de Seleção
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-001.
  PARAMETERS: p_city TYPE kna1-ort01 DEFAULT 'São Paulo'.
SELECTION-SCREEN END OF BLOCK b1.

*--- 3. Execução Principal
START-OF-SELECTION.

  CONDENSE p_city.
  IF NOT p_city CS '%'.
    CONCATENATE '%' p_city '%' INTO p_city.
  ENDIF.

  SELECT a~kunnr a~name1 a~ort01 a~land1 b~landx a~telf1
    FROM kna1 AS a
    INNER JOIN t005t AS b ON a~land1 = b~land1
    INTO TABLE it_clientes
    WHERE a~ort01 LIKE p_city
      AND b~spras = sy-langu.

  " Configura nomes das colunas
  PERFORM build_fieldcat.

  " Exibe o ALV chamando o evento de cabeçalho
  IF it_clientes IS NOT INITIAL.
    CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
      EXPORTING
        i_callback_program     = sy-repid
        i_callback_top_of_page = 'TOP-OF-PAGE' " Nome da sub-rotina abaixo
        it_fieldcat            = it_fieldcat
      TABLES
        t_outtab               = it_clientes.
  ELSE.
    MESSAGE 'Nenhum cliente encontrado.' TYPE 'I'.
  ENDIF.

*--- 4. Sub-rotina para o Cabeçalho (O toque de mestre)
FORM top-of-page.
  DATA: it_header TYPE slis_t_listheader,
        wa_header TYPE slis_listheader.

  " Título Principal
  wa_header-typ  = 'H'. " H = Header (Título Grande)
  wa_header-info = 'Relatório Profissional de Clientes'.
  APPEND wa_header TO it_header.

  " Informações de Filtro
  wa_header-typ  = 'S'. " S = Selection (Texto menor)
  CONCATENATE 'Cidade buscada: ' p_city INTO wa_header-info.
  APPEND wa_header TO it_header.

  " Informações de Sistema
  wa_header-typ  = 'A'. " A = Action (Texto em itálico/destaque)
  CONCATENATE 'Gerado por: ' sy-uname ' em ' sy-datum+6(2) '/' sy-datum+4(2) '/' sy-datum(4) INTO wa_header-info.
  APPEND wa_header TO it_header.

  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      it_list_commentary = it_header.
ENDFORM.

*--- 5. Sub-rotina para as colunas
FORM build_fieldcat.
  CLEAR wa_fieldcat.
  wa_fieldcat-fieldname = 'NAME1'.
  wa_fieldcat-seltext_m = 'Razão Social'.
  APPEND wa_fieldcat TO it_fieldcat.

  CLEAR wa_fieldcat.
  wa_fieldcat-fieldname = 'LANDX'.
  wa_fieldcat-seltext_m = 'Nome do País'.
  APPEND wa_fieldcat TO it_fieldcat.
ENDFORM.