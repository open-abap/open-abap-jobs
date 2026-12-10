INTERFACE if_bgmc_process_single_op PUBLIC.
  " Parameter and return names: signature not verified.
  METHODS set_operation
    IMPORTING
      iv_operation              TYPE REF TO if_bgmc_op_single
    RETURNING VALUE(ro_process) TYPE REF TO if_bgmc_process_single_op.

  METHODS set_operation_tx_uncontrolled
    IMPORTING
      iv_operation              TYPE REF TO if_bgmc_op_single_tx_uncontr
    RETURNING VALUE(ro_process) TYPE REF TO if_bgmc_process_single_op.

  METHODS set_name
    IMPORTING
      iv_name                   TYPE string
    RETURNING VALUE(ro_process) TYPE REF TO if_bgmc_process_single_op.

  METHODS save_for_execution
    RETURNING VALUE(ro_monitor) TYPE REF TO if_bgmc_process_monitor.
ENDINTERFACE.
