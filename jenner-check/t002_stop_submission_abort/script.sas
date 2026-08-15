/* Adapted from the repo's own worked example (README.md / the repo .sas file):
   the "error in this datastep" case. The SET statement references a dataset
   that does not exist, which sets &syserr non-zero; %stop_submission then
   fires %abort cancel, and the two subsequent data steps never run — matching
   the repo's own documented SYSERR=1012 / ABORT CANCEL log. */

%macro stop_submission;

  %if &syserr ne 0 %then %do;
     %abort cancel;
  %end;

%mend stop_submission;

* error in this datastep;
data one;
  set missing sashelp.class;
run;

%put **&=syserr**;

%stop_submission;

data two;
  set sashelp.class;
run;

data three;
  set sashelp.class;
run;
