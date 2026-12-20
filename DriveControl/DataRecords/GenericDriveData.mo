within DriveControl.DataRecords;
record GenericDriveData "Summarizes drive parameters"
  extends Modelica.Icons.Record;
  import Modelica.Units.Conversions.from_rpm;
  parameter Modelica.Units.SI.Power PNom=5500 "Nominal shaft power"
    annotation (Dialog(group="Drive"));
  parameter Modelica.Units.SI.Torque tauNom=PNom/wNom "Nominal torque"
    annotation (Dialog(group="Drive"));
  parameter Modelica.Units.SI.AngularVelocity wNom(displayUnit="rpm")=
    from_rpm(1450) "Nominal speed" annotation (Dialog(group="Drive"));
  parameter Modelica.Units.SI.AngularVelocity wBase(displayUnit="rpm")=
    from_rpm(1500) "Base speed" annotation (Dialog(group="Drive"));
  parameter Modelica.Units.SI.Torque tauLim=2*tauNom "Torque limit (PE)"
    annotation (Dialog(group="Drive"));
  parameter Modelica.Units.SI.Torque tauMax=3*tauNom
    "Maximum Torque (machine)" annotation (Dialog(group="Drive"));
  parameter Modelica.Units.SI.Time Tsub=1e-3
    "Substitute time constant of current controlled drive"
    annotation (Dialog(group="Drive"));
  parameter Modelica.Units.SI.Inertia Jr=0.1 "Inertia of rotor"
    annotation (Dialog(group="Drive"));
  parameter Modelica.Units.SI.Inertia Js=Jr "Inertia of stator"
    annotation (Dialog(group="Drive"));
  parameter Modelica.Units.SI.Inertia JL=0.05 "Inertia of load"
    annotation (Dialog(group="Load"));
  parameter Real a = 2 "Parameter of symmetrical optimum"
    annotation (Dialog(tab = "Controller"));
  parameter Modelica.Units.SI.AngularAcceleration aMax=min(tauLim, tauMax)/(
      Jr + JL) "Max. acceleration (in base speed region"
    annotation (Dialog(tab="Controller"));
  parameter Modelica.Units.SI.AngularMomentum kpw=(Jr + JL)/(a*Tsub)
    "Speed controller: proportional gain"
    annotation (Dialog(tab="Controller", group="Speed controller"));
  parameter Modelica.Units.SI.Time Tiw=a^2*Tsub
    "Speed controller: integral time constant"
    annotation (Dialog(tab="Controller", group="Speed controller"));
  parameter Real kTuneP = 1.25 "Position controller: tuning"
    annotation (Dialog(tab="Controller", group="Position controller"));
  parameter Real kpP = kTuneP/(a^4*Tsub) "Position controller: proportional gain"
    annotation (Dialog(tab="Controller", group="Position controller"));
  parameter Real kffP(final min=0, final max=1)=0.75 "Position controller: speed feed-forward"
    annotation (Dialog(tab="Controller", group="Position controller"));
  annotation(defaultComponentPrefixes="parameter", Documentation(info="<html>
<p>
This parameter record summarizes the parameters of a generic drive, 
and calculates the parameters for the speed controller.
</p>
</html>"));
end GenericDriveData;
