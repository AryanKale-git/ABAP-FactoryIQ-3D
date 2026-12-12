REPORT zfactory_stock_mrp.
* In-memory reorder-point planning example, inspired by MD01N.
TYPES: BEGIN OF ty_material,
         material TYPE c LENGTH 18,
         unrestricted TYPE i,
         quality TYPE i,
         blocked TYPE i,
         open_pr TYPE i,
         open_po TYPE i,
         reorder_point TYPE i,
       END OF ty_material.
DATA lt_material TYPE STANDARD TABLE OF ty_material WITH EMPTY KEY.
DATA: lv_available TYPE i, lv_proposal TYPE i.
START-OF-SELECTION.
  lt_material = VALUE #( ( material = 'RM-DEMO-01' unrestricted = 40
    quality = 10 blocked = 20 open_pr = 5 open_po = 15 reorder_point = 100 )
    ( material = 'RM-DEMO-02' unrestricted = 120 reorder_point = 100 ) ).
  LOOP AT lt_material INTO DATA(ls_material).
    lv_available = ls_material-unrestricted + ls_material-quality
                 + ls_material-open_pr + ls_material-open_po.
    lv_proposal = 0.
    IF lv_available < ls_material-reorder_point.
      lv_proposal = ls_material-reorder_point - lv_available.
    ENDIF.
    WRITE: / ls_material-material, 'Projected:', lv_available,
             'Suggested PR:', lv_proposal.
  ENDLOOP.
