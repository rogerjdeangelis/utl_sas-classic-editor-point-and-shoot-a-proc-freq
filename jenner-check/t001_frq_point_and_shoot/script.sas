/* Derived from utl_sas-classic-editor-point-and-shoot-a-proc-freq.sas
   (rogerjdeangelis/utl_sas-classic-editor-point-and-shoot-a-proc-freq).

   The source repo documents a classic SAS Display Manager "point-and-shoot"
   keyboard technique: highlight a variable name, paste it onto the command
   line, prefix it with the line-command abbreviation "frq", and hit enter.
   That line-command shortcut is Display Manager's interactive equivalent of
   running PROC FREQ on the highlighted variable - it is not itself
   SAS syntax, so it can't be transcribed literally, but the DATA step it
   operates on, and the PROC FREQ invocation it triggers, are both explicit
   in the source: the same DATA step is reproduced verbatim below, and the
   PROC FREQ call reconstructs exactly the operation their own worked
   example's expected output (Levels=2, F=9/47.37%, M=10/52.63%) documents.
*/

data class;
  set sashelp.class;
  this_is_a_ling_variable_name = sex;
run;quit;

proc freq data=class nlevels;
  tables this_is_a_ling_variable_name;
run;
