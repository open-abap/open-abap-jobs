CLASS cl_apj_rt_api DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_job_status TYPE c LENGTH 1.
    TYPES ty_job_status_text TYPE c LENGTH 255.
    TYPES ty_jobcount TYPE c LENGTH 8.
    TYPES ty_jobname TYPE c LENGTH 32.

    TYPES ty_template_name TYPE c LENGTH 40.
    " Structure component types and table keys: signature not verified.
    TYPES ty_job_text TYPE c LENGTH 255.
    TYPES ty_username TYPE c LENGTH 12.
    TYPES ty_catalog_name TYPE c LENGTH 32.
    TYPES: BEGIN OF ty_start_info,
             start_immediately TYPE abap_bool,
           END OF ty_start_info.
    TYPES: BEGIN OF ty_end_info,
             type           TYPE c LENGTH 3,
             max_iterations TYPE i,
           END OF ty_end_info.
    TYPES: BEGIN OF ty_scheduling_info,
             periodic_granularity TYPE c LENGTH 1,
             periodic_value       TYPE i,
           END OF ty_scheduling_info.
    TYPES: BEGIN OF ty_value_range,
             sign   TYPE c LENGTH 1,
             option TYPE c LENGTH 2,
             low    TYPE string,
             high   TYPE string,
           END OF ty_value_range.
    TYPES tt_value_range TYPE STANDARD TABLE OF ty_value_range WITH EMPTY KEY.
    TYPES: BEGIN OF ty_job_parameter_value,
             name    TYPE c LENGTH 8,
             t_value TYPE tt_value_range,
           END OF ty_job_parameter_value.
    TYPES tt_job_parameter_value TYPE STANDARD TABLE OF ty_job_parameter_value WITH EMPTY KEY
      WITH NON-UNIQUE SORTED KEY name COMPONENTS name.
    TYPES: BEGIN OF ty_job_details,
             job_text TYPE ty_job_text,
           END OF ty_job_details.

    CLASS-METHODS generate_jobkey
      EXPORTING ev_jobname  TYPE ty_jobname
                ev_jobcount TYPE ty_jobcount
      RAISING cx_apj_rt.
    CLASS-METHODS schedule_job
      IMPORTING iv_job_template_name   TYPE ty_template_name
                iv_job_text            TYPE ty_job_text
                is_start_info          TYPE ty_start_info
                iv_username            TYPE ty_username OPTIONAL
                is_end_info            TYPE ty_end_info OPTIONAL
                is_scheduling_info     TYPE ty_scheduling_info OPTIONAL
                it_job_parameter_value TYPE tt_job_parameter_value OPTIONAL
                iv_jobname             TYPE ty_jobname OPTIONAL
                iv_jobcount            TYPE ty_jobcount OPTIONAL
      EXPORTING ev_jobname             TYPE ty_jobname
                ev_jobcount            TYPE ty_jobcount
      RAISING cx_apj_rt.
    " Signature not verified.
    CLASS-METHODS can_schedule_job
      IMPORTING iv_job_template_name   TYPE ty_template_name
      RETURNING VALUE(rv_can_schedule) TYPE abap_bool
      RAISING cx_apj_rt.
    CLASS-METHODS get_job_runtime_info
      EXPORTING ev_catalog_name  TYPE ty_catalog_name
                ev_template_name TYPE ty_template_name
                ev_jobname       TYPE ty_jobname
                ev_jobcount      TYPE ty_jobcount
      RAISING cx_apj_rt.
    " The optional job count and returning parameter name: signature not verified.
    CLASS-METHODS get_job_details
      IMPORTING iv_jobname        TYPE ty_jobname
                iv_jobcount       TYPE ty_jobcount OPTIONAL
      RETURNING VALUE(rs_details) TYPE ty_job_details
      RAISING cx_apj_rt.

    CLASS-METHODS get_job_status
      IMPORTING
        iv_jobname         TYPE ty_jobname
        iv_jobcount        TYPE ty_jobcount
      EXPORTING
        ev_job_status      TYPE ty_job_status
        ev_job_status_text TYPE ty_job_status_text
      RAISING
        cx_apj_rt.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS cl_apj_rt_api IMPLEMENTATION.
  METHOD generate_jobkey.
    CLEAR: ev_jobname, ev_jobcount.
  ENDMETHOD.

  METHOD schedule_job.
    CLEAR: ev_jobname, ev_jobcount.
  ENDMETHOD.

  METHOD can_schedule_job.
    CLEAR rv_can_schedule.
  ENDMETHOD.

  METHOD get_job_runtime_info.
    CLEAR: ev_catalog_name, ev_template_name, ev_jobname, ev_jobcount.
  ENDMETHOD.

  METHOD get_job_details.
    CLEAR rs_details.
  ENDMETHOD.

  METHOD get_job_status.
    ev_job_status = 'F'.
    ev_job_status_text = |Job { iv_jobname }/{ iv_jobcount } finished|.
  ENDMETHOD.
ENDCLASS.
