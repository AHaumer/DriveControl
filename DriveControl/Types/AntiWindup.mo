within DriveControl.Types;
type AntiWindup = enumeration(
  Clamped  "Dynamic clamping of integrator",
  BackCalc "back calculation")
  "Enumeration defining the type of Anti-Windup";
