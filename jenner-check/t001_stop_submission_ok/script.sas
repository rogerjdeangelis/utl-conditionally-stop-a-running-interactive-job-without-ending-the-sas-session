/* Adapted from the repo's own worked example (README.md / the repo .sas file):
   the "no error in this datastep" case. %stop_submission is a no-op when
   &syserr is 0, so all three data steps run to completion. */

%macro stop_submission;

  %if &syserr ne 0 %then %do;
     %abort cancel;
  %end;

%mend stop_submission;

* no error in this datastep;
data one;
  set sashelp.class;
run;

%put **&=syserr**;

%stop_submission;

data two;
  set sashelp.class;
run;

data three;
  set sashelp.class;
run;

proc print data=three;
run;
