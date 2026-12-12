REPORT zfactory_payment_proposal.
* Simplified F110-style proposal; no bank transfer or FI posting.
TYPES: BEGIN OF ty_item,
         vendor TYPE c LENGTH 10,
         amount TYPE p LENGTH 12 DECIMALS 2,
         due_date TYPE d,
         blocked TYPE abap_bool,
         cleared TYPE abap_bool,
       END OF ty_item.
DATA lt_items TYPE STANDARD TABLE OF ty_item WITH EMPTY KEY.
DATA lv_total TYPE p LENGTH 12 DECIMALS 2.
PARAMETERS p_next TYPE d DEFAULT sy-datum.
START-OF-SELECTION.
  lt_items = VALUE #( ( vendor = 'V001' amount = '1500' due_date = sy-datum )
    ( vendor = 'V002' amount = '2500' due_date = sy-datum blocked = abap_true )
    ( vendor = 'V003' amount = '1000' due_date = sy-datum cleared = abap_true ) ).
  LOOP AT lt_items INTO DATA(ls_item).
    IF ls_item-cleared = abap_true.
      CONTINUE.
    ENDIF.
    IF ls_item-blocked = abap_true.
      WRITE: / ls_item-vendor, 'Excluded: payment block R'.
      CONTINUE.
    ENDIF.
    IF ls_item-due_date > p_next OR ls_item-amount <= 0.
      CONTINUE.
    ENDIF.
    lv_total = lv_total + ls_item-amount.
    WRITE: / ls_item-vendor, ls_item-amount.
  ENDLOOP.
  WRITE: / 'Proposed payment total:', lv_total.
