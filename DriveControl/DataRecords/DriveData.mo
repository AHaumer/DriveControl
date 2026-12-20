within DriveControl.DataRecords;
record DriveData "Parameters of the DCPM drive"
  extends Modelica.Icons.Record;
  import Modelica.Electrical.Machines.Thermal.LinearTemperatureCoefficient20;
  import Modelica.Electrical.Machines.Thermal.Constants.alpha20Copper;
  parameter String DriveType="Std" "Drive type";
  //Machine data
  parameter SI.Voltage VANominal = 100 "Nominal armature voltage"
    annotation (Dialog(tab = "Machine data"));
  parameter SI.Current IANominal = 100 "Nominal armature current"
    annotation (Dialog(tab = "Machine data"));
  parameter SI.AngularVelocity wNominal(displayUnit="rpm") = from_rpm(1425) "Nominal speed"
    annotation (Dialog(tab = "Machine data"));
  parameter SI.AngularVelocity wNoLoad(displayUnit="rpm") = VANominal/ViNominal*wNominal "NoLoad speed"
    annotation (Dialog(tab = "Machine data"));
  parameter SI.Resistance RA = 0.05 "Armature resistance @ TRef"
    annotation (Dialog(tab = "Machine data"));
  parameter SI.Temperature TARef(displayUnit="degC") = 293.15 "Reference Temperature"
    annotation (Dialog(tab = "Machine data"));
  parameter LinearTemperatureCoefficient20 alpha20 = alpha20Copper "Temperature coefficient @ 20degC"
    annotation (Dialog(tab = "Machine data"));
  parameter SI.Inductance LA = 0.0015 "Armature inductance"
    annotation (Dialog(tab = "Machine data"));
  parameter SI.Time TA = LA/RA "Armature time constant"
    annotation (Dialog(tab = "Machine data", enable = false));
  parameter SI.Voltage ViNominal = VANominal - RA*IANominal "Nominal induced voltage"
    annotation (Dialog(tab = "Machine data", enable = false));
  parameter SI.MagneticFlux kPhi = ViNominal/wNominal "Flux constant"
    annotation (Dialog(tab = "Machine data", enable = false));
  parameter SI.Torque tauNominal = kPhi*IANominal "Nominal torque"
    annotation (Dialog(tab = "Machine data", enable = false));
  parameter SI.Inertia JR = 0.15 "Rotor inertia"
    annotation (Dialog(tab = "Machine data"));
  parameter SI.Inertia JS=JR "Stator inertia"
    annotation (Dialog(tab = "Machine data"));
  //Load data
  parameter SI.Inertia JL = JR "Load inertia";
  parameter SI.Inertia Jtot = JR + JL "Total moment of inertia"
    annotation (Dialog(enable = false));
  //Limits
  parameter SI.Voltage VBat = kPhi*wNoLoad + RA*IAMax "Max. motor voltage = battery voltage"
    annotation (Dialog(tab = "Controller", group = "Limits"));
  parameter SI.Current IAMax = 2*IANominal "Max. motor current"
    annotation (Dialog(tab = "Controller", group = "Limits"));
  parameter SI.Torque tauMax = kPhi*IAMax "Max. motor torque"
    annotation (Dialog(tab = "Controller", group = "Limits", enable = false));
  parameter SI.AngularVelocity wMax(displayUnit="rpm") = wNominal "Max. motor speed"
    annotation (Dialog(tab = "Controller", group = "Limits"));
  parameter SI.AngularAcceleration aMax = tauMax/Jtot "Max. acceleration" annotation (
    Dialog(tab = "Controller", group = "Limits", enable = false));
  //Inverter data
  parameter SI.Frequency fSw = 1000 "Switching frequency";
  parameter SI.Time TS = 1/fSw "Switching/Sampling period"
    annotation(Dialog(enable=false));
  parameter SI.Time Td = 1.5/fSw "Dead time resp. sum of small time constants";
  //Current controller: absolute optimum
  parameter SI.Resistance kpI = LA/(2*Td) "Proportional gain of current controller"
    annotation (Dialog(tab = "Controller", group = "Current controller", enable = false));
  parameter SI.Time TiI = TA "Integral time constant of current controller"
    annotation (Dialog(tab = "Controller", group = "Current controller", enable = false));
  parameter SI.Time Tsub = 2*Td "Substitute time constant"
    annotation (Dialog(tab = "Controller", group = "Current controller", enable = false));
  //Speed controller: symmetrical optimum
  parameter Real a = 2 "Parameter of symmetrical optimum"
    annotation (Dialog(tab = "Controller", group = "Speed controller"));
  parameter SI.AngularMomentum kpw = Jtot/(a*Tsub) "Proportional gain of speed controller"
    annotation (Dialog(tab = "Controller", group = "Speed controller", enable = false));
  parameter SI.Time Tiw = a^2*Tsub "Integral time constant of speed controller"
    annotation (Dialog(tab = "Controller", group = "Speed controller", enable = false));
  //Position controller
  parameter Real kTuneP = 1.0 "Position controller: tuning"
    annotation (Dialog(tab = "Controller", group = "Position controller"));
  parameter Real kpP = kTuneP/(a^4*Tsub) "Position controller: proportional gain"
    annotation (Dialog(tab = "Controller", group = "Position controller", enable = false));
  parameter Real kffP(min=0, max=1) = 0.0 "Position controller: speed feed-forward gain"
    annotation (Dialog(tab = "Controller", group = "Position controller"));
  annotation (
    defaultComponentPrefixes = "parameter",
    defaultComponentName = "driveData",
    Icon(graphics={Text(
          extent={{-100,-10},{100,-40}},
          textColor={28,108,200},
          textString="%DriveType")}));
end DriveData;
