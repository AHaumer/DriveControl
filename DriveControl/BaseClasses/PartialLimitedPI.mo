within DriveControl.BaseClasses;
partial block PartialLimitedPI "Base Limited PI-controller"
  import DriveControl.Types.FeedForward;
  import DriveControl.Types.Limitation;
  import DriveControl.Types.AntiWindup;
  import Modelica.Blocks.Types.Init;
  import Modelica.Constants.inf;
  import Modelica.Constants.eps;
  extends Modelica.Blocks.Interfaces.SISO;
  Modelica.Blocks.Interfaces.RealInput u_m "Connector of measured signal"
    annotation (Placement(transformation(extent = {{-20, -20}, {20, 20}}, rotation = 90, origin = {-60, -120})));
  output Real e "Control error";
  parameter Real kp(unit = "1", final min=eps) = 1 "Gain";
  parameter Boolean useI = true "PI else P"
    annotation (Evaluate = true);
  parameter Modelica.Units.SI.Time Ti(min = Modelica.Constants.small) = 1
    "Integral time constant (T>0 required)"
    annotation (Dialog(enable = useI));
  parameter FeedForward feedForward=FeedForward.None "Type of feedforward"
    annotation (Dialog(group = "Feed-forward"));
  parameter Real kComp(unit = "1") = 1 "Compensation gain"
    annotation (Dialog(group = "Feed-forward", enable = feedForward==FeedForward.Constant));
  parameter Limitation limitation=Limitation.Constant "Type of limits"
    annotation(Dialog(tab="Advanced", group="Limitation"));
  parameter Real yMax =  inf "Upper limit of output"
    annotation (Dialog(tab="Advanced", group = "Limitation", enable = limitation==Limitation.Constant));
  parameter Real yMin = -yMax "Lower limit of output"
    annotation (Dialog(tab="Advanced", group = "Limitation", enable = limitation==Limitation.Constant));
  parameter AntiWindup antiWindup=AntiWindup.BackCalc "Type of Anti-Windup"
    annotation (Dialog(tab="Advanced", group="Anti-Windup", enable=useI));
  parameter Real kBC(final min=eps)=1 "Factor for back-calculation"
    annotation(Dialog(tab="Advanced", group="Anti-Windup", enable=useI and antiWindup==AntiWindup.BackCalc));
  parameter Init initType = Init.SteadyState
    "Type of initialization (1: no init, 2: steady state, 3: initial state, 4: initial output)"
    annotation (Evaluate = true, Dialog(group = "Initialization", enable=useI));
  parameter Real x_start = 0 "Initial or guess value of state"
    annotation (Dialog(group = "Initialization", enable=useI and initType == Init.InitialState));
  parameter Real y_start = 0 "Initial value of output"
    annotation (Dialog(group = "Initialization", enable = useI and initType == Init.InitialOutput));
  Modelica.Blocks.Interfaces.RealInput compensation=compInt
    if feedForward<>FeedForward.None "Connector of compensation signal"
    annotation (
    Placement(transformation(extent = {{-20, -20}, {20, 20}}, rotation = 90, origin = {0, -120}), iconTransformation(extent = {{-20, -20}, {20, 20}}, rotation = 90, origin = {0, -120})));
  Modelica.Blocks.Interfaces.RealInput kFF=kFFInt
    if feedForward==FeedForward.Variable "Connector of feed-forward factor"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={60,-120}), iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={60,-120})));
  Modelica.Blocks.Interfaces.RealInput y_Max=y_MaxInt
    if limitation<>Limitation.Constant "Limit of output"
    annotation (
    Placement(transformation(extent = {{140, 40}, {100, 80}})));
  Modelica.Blocks.Interfaces.RealInput y_Min=y_MinInt
    if limitation==Limitation.Variable "Limit of output"
    annotation (Placement(transformation(extent={{140,-80},{100,-40}})));
protected
  Real compInt "Compensation signal";
  Real kFFInt "Feed-forward factor";
  Real y_MaxInt "Upper limit of output";
  Real y_MinInt "Lower limit of output";
  Boolean holdInt "hold Integrator";
equation
  if feedForward==FeedForward.None then
    compInt = 0;
  end if;
  if feedForward==FeedForward.None then
    kFFInt = 0;
  elseif feedForward==FeedForward.Constant then
    kFFInt = kComp;
  end if;
  if limitation==Limitation.Constant then
    y_MaxInt = yMax;
    y_MinInt = yMin;
  elseif limitation==Limitation.Symmetric then
    y_MinInt = -y_MaxInt;
  end if;
end PartialLimitedPI;
