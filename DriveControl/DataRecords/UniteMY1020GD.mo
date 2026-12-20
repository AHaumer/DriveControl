within DriveControl.DataRecords;
record UniteMY1020GD "Unite MY1020GD"
  import Modelica.Electrical.Machines.Thermal.Constants.alpha20Copper;
  extends DriveData(
    DriveType="UniteMY1020GD",
    VANominal = 48,
    IANominal = 25,
    wNominal = from_rpm(3500),
    RA = 0.24,
    TARef = 293.15,
    alpha20 = alpha20Copper,
    LA = 0.4e-3,
    JR = 0.8e-3,
    JS = JR,
    JL = 0.8e-3,
    VBat = kPhi*wNoLoad + RA*IAMax,
    IAMax = 2*IANominal,
    wMax = wNominal,
    fSw = 2000,
    Td = 1.5/fSw,
    kTuneP = 1.0,
    kffP = 0.0);
  annotation (
    defaultComponentPrefixes = "parameter",
    defaultComponentName = "driveData",
    Icon(graphics={Text(
          extent={{-100,-10},{100,-40}},
          textColor={28,108,200},
          textString="%DriveType")}));
end UniteMY1020GD;
