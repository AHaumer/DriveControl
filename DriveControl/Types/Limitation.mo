within DriveControl.Types;
type Limitation = enumeration(
  Constant "Constant upper and lower limit",
  Symmetric "Lower limit = -variable upper limit",
  Variable "Variable limits")
  "Enumeration defining the type of Limitation";
