within DriveControl.Types;
type Limitation = enumeration(
  Constant   "Constant upper and lower limit",
  Unidirectional   "Variable upper limit, lower limit = 0",
  Symmetrical   "Variable upper limit = - lower limit",
  Variable   "Variable limits") "PI controller limitation";
