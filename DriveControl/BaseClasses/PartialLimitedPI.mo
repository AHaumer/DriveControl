within DriveControl.BaseClasses;
partial block PartialLimitedPI "Base Limited PI-controller"
  import DriveControl.Types.FeedForward;
  import DriveControl.Types.Limitation;
  import DriveControl.Types.AntiWindup;
  import Modelica.Blocks.Types.Init;
  import Modelica.Constants.inf;
  parameter Real kp(unit = "1") = 1 "Gain";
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
  parameter Real eps=1e-6 "Epsilon for integrator hold (anti-windup)"
    annotation(Dialog(tab="Advanced", group="Anti-Windup", enable=useI and  antiWindup==AntiWindup.Clamped));
  parameter Real kBC(final min=100*Modelica.Constants.eps)=1 "Factor for back-calculation"
    annotation(Dialog(tab="Advanced", group="Anti-Windup", enable=useI and antiWindup==AntiWindup.BackCalc));
  parameter Modelica.Blocks.Types.Init initType = Modelica.Blocks.Types.Init.SteadyState
    "Type of initialization (1: no init, 2: steady state, 3: initial state, 4: initial output)"
    annotation (Evaluate = true, Dialog(group = "Initialization"));
  parameter Real x_start = 0 "Initial or guess value of state"
    annotation (Dialog(group = "Initialization"));
  parameter Real y_start = 0 "Initial value of output"
    annotation (Dialog(enable = initType == Init.SteadyState or initType == Init.InitialOutput, group = "Initialization"));
  Modelica.Blocks.Interfaces.RealInput u_m "Connector of measured signal"
    annotation (
    Placement(transformation(extent = {{-20, -20}, {20, 20}}, rotation = 90, origin = {-60, -120})));
  Modelica.Blocks.Interfaces.RealInput compensation if feedForward<>FeedForward.None "Connector of compensation signal"
    annotation (
    Placement(transformation(extent = {{-20, -20}, {20, 20}}, rotation = 90, origin = {0, -120}), iconTransformation(extent = {{-20, -20}, {20, 20}}, rotation = 90, origin = {0, -120})));
  Modelica.Blocks.Interfaces.RealInput kFF if feedForward==FeedForward.Variable  "Connector of feed-forward factor"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={60,-120}), iconTransformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={60,-120})));
  Modelica.Blocks.Interfaces.RealInput y_Max if limitation<>Limitation.Constant "Limit of output"
    annotation (
    Placement(transformation(extent = {{140, 40}, {100, 80}})));
  Modelica.Blocks.Interfaces.RealInput y_Min if limitation==Limitation.Variable "Limit of output"
    annotation (Placement(transformation(extent={{140,-80},{100,-40}})));
protected
  Modelica.Blocks.Interfaces.RealInput y_MaxInt "Limit of output"
    annotation (
    Placement(transformation(extent={{94,56},{86,64}}),      iconTransformation(extent={{94,56},
      {86,64}})));
  Modelica.Blocks.Interfaces.RealInput y_MinInt "Limit of output"
    annotation (
      Placement(transformation(extent={{94,-64},{86,-56}}), iconTransformation(
          extent={{94,56},{86,64}})));
  Modelica.Blocks.Interfaces.RealInput compInt "Connector of compensation signal"
    annotation (Placement(transformation(extent={{-4,4},{4,-4}},
      rotation = 90, origin={0,-90}), iconTransformation(extent={{-4,4},{4,-4}},
      rotation = 90, origin={0,-90})));
  Modelica.Blocks.Interfaces.RealInput kFFInt "Connector of feed-forward factor"
    annotation (Placement(transformation(
        extent={{-4,4},{4,-4}},
        origin={60,-90},
        rotation=90), iconTransformation(
        extent={{-4,4},{4,-4}},
        rotation=90,
        origin={60,-90})));
  Modelica.Blocks.Sources.Constant zeroComp(k = 0) if feedForward==FeedForward.None
    annotation (Placement(transformation(extent={{8,8},{-8,-8}},          rotation=180,   origin={-20,-90})));
  Modelica.Blocks.Sources.Constant constantKFF(k=kComp) if feedForward<>FeedForward.Variable
    annotation (Placement(transformation(extent={{32,-98},{48,-82}})));
  Modelica.Blocks.Sources.Constant constMax(k = yMax) if limitation==Limitation.Constant
    annotation (
    Placement(transformation(extent={{8,-8},{-8,8}},
        origin={90,80},
        rotation=90)));
  Modelica.Blocks.Sources.Constant constMin(k = yMin) if limitation==Limitation.Constant
    annotation (Placement(transformation(
        extent={{-8,-8},{8,8}},
        origin={90,-80},
      rotation=90)));
  Modelica.Blocks.Math.Gain neg(k=-1) if limitation==Limitation.Symmetric
    annotation (Placement(transformation(extent={{-8,8},{8,-8}},
        origin={90,40},rotation=270)));
equation
  connect(y_Max, y_MaxInt) annotation (
    Line(points={{120,60},{90,60}},      color = {0, 0, 127}));
  connect(constMax.y, y_MaxInt) annotation (
    Line(points={{90,71.2},{90,60}},              color = {0, 0, 127}));
  connect(compensation, compInt) annotation (
    Line(points={{0,-120},{0,-90}},      color = {0, 0, 127}));
  connect(zeroComp.y, compInt) annotation (
    Line(points={{-11.2,-90},{0,-90}},              color = {0, 0, 127}));
  connect(constMin.y, y_MinInt)
    annotation (Line(points={{90,-71.2},{90,-60}},
                                                 color={0,0,127}));
  connect(y_MinInt, y_Min)
    annotation (Line(points={{90,-60},{120,-60}}, color={0,0,127}));
  connect(y_MaxInt, neg.u)
    annotation (Line(points={{90,60},{90,49.6}},
                                               color={0,0,127}));
  connect(neg.y, y_MinInt)
    annotation (Line(points={{90,31.2},{90,-60}},
                                                color={0,0,127}));
  connect(kFF, kFFInt)
    annotation (Line(points={{60,-120},{60,-90}}, color={0,0,127}));
  connect(constantKFF.y, kFFInt)
    annotation (Line(points={{48.8,-90},{60,-90}}, color={0,0,127}));
  annotation (
    Icon(coordinateSystem(preserveAspectRatio = false),
      graphics={ Polygon(points = {{-80, 90}, {-88, 68}, {-72, 68}, {-80, 90}}, lineColor = {192, 192, 192}, fillColor = {192, 192, 192}, fillPattern = FillPattern.Solid),
                 Line(points = {{-80, 78}, {-80, -90}}, color = {192, 192, 192}),
                 Line(visible = useI, points={{-80,-80},{-80,-20},{40,65},{60,65}},                                                                                                                                                                                                        color = {0, 0, 127}), Line(points = {{-90, -80}, {82, -80}}, color = {192, 192, 192}), Polygon(points = {{90, -80}, {68, -72}, {68, -88}, {90, -80}}, lineColor = {192, 192, 192}, fillColor = {192, 192, 192}, fillPattern = FillPattern.Solid), Text(extent = {{0, 6}, {60, -56}}, textColor = {192, 192, 192}, textString = "PI", visible = useI), Text(extent = {{0, 6}, {60, -56}}, textColor = {192, 192, 192}, textString = "P", visible = not useI), Line(visible = not useI, points = {{-80, -80}, {-80, 24}, {56, 24}}, color = {0, 0, 127})}),
    Documentation(info = "<html>
</html>"));
end PartialLimitedPI;
