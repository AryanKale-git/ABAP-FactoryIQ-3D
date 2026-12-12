REPORT zfactory_invoice_match.
* Standalone educational MIRO-style three-way match; no SAP postings.
PARAMETERS: p_gr TYPE p DECIMALS 2 DEFAULT '100',
            p_ret TYPE p DECIMALS 2 DEFAULT '5',
            p_prev TYPE p DECIMALS 2 DEFAULT '20',
            p_qty TYPE p DECIMALS 2 DEFAULT '75',
            p_price TYPE p DECIMALS 2 DEFAULT '100',
            p_amt TYPE p DECIMALS 2 DEFAULT '7500',
            p_rate TYPE p DECIMALS 4 DEFAULT '1',
            p_pct TYPE p DECIMALS 2 DEFAULT '2',
            p_cap TYPE p DECIMALS 2 DEFAULT '500000'.
DATA: lv_open TYPE decfloat34,
      lv_price TYPE decfloat34,
      lv_pct TYPE decfloat34,
      lv_abs TYPE decfloat34,
      lv_block TYPE abap_bool.
START-OF-SELECTION.
  IF p_qty <= 0 OR p_price <= 0 OR p_rate <= 0 OR
     p_gr < 0 OR p_ret < 0 OR p_ret > p_gr OR p_prev < 0 OR
     p_amt < 0 OR p_pct < 0 OR p_cap < 0.
    WRITE / 'Invalid invoice or receipt data'.
    RETURN.
  ENDIF.
  lv_open = p_gr - p_ret - p_prev.
  IF lv_open <= 0.
    WRITE / 'No receipt open for GR-based invoicing'.
    RETURN.
  ENDIF.
  lv_price = p_amt / p_qty.
  lv_pct = abs( lv_price - p_price ) / p_price * 100.
  lv_abs = abs( lv_price - p_price ) * p_qty * p_rate.
  IF lv_pct > p_pct OR lv_abs > p_cap.
    lv_block = abap_true.
    WRITE / 'PP: price variance exceeds tolerance'.
  ENDIF.
  IF p_qty > lv_open.
    lv_block = abap_true.
    WRITE / 'DQ: quantity exceeds open receipt'.
  ENDIF.
  WRITE: / 'Open quantity:', lv_open, / 'Price variance %:', lv_pct.
  IF lv_block = abap_true.
    WRITE / 'Payment block R'.
  ELSE.
    WRITE / 'Match passed'.
  ENDIF.
