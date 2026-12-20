within DriveControl.Types;
type AntiWindup = enumeration(
  Clamped  "Hard stop of integrator",
  BackCalc "back calculation")
  "Enumeration defining the type of Anti-Windup";
