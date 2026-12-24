within DriveControl.Blocks.Continuous;
block LimitedPI "Limited PI-controller with anti-windup and feed-forward"
  extends Modelica.Blocks.Interfaces.SISO;
  extends BaseClasses.PartialLimitedPI;
  import DriveControl.Types.AntiWindup;
  import Modelica.Blocks.Types.Init;
  output Real controlError = u - u_m "Control error (set point - measurement)";
  Modelica.Blocks.Math.Feedback feedback annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, origin={-80,0})));
  Modelica.Blocks.Math.Add addAntiWindup(k1 = 1, k2=if antiWindup == AntiWindup.BackCalc
          then
              -kBC/kp else 0)                               annotation (
    Placement(transformation(extent={{-60,-30},{-40,-10}})));
  Integrator                            integrator(
    Ti=Ti,
    use_hold=antiWindup == AntiWindup.Clamped,               initType = Modelica.Blocks.Types.Init.NoInit) if useI annotation (
    Placement(transformation(extent={{-30,-30},{-10,-10}})));
  Modelica.Blocks.Math.Add3 add3(
    k1=kp,
    k2=kp,                                       k3 = kComp) annotation (
    Placement(transformation(extent={{10,-10},{30,10}})));
  Modelica.Blocks.Nonlinear.VariableLimiter variableLimiter annotation (
    Placement(transformation(extent={{60,-10},{80,10}})));
  Modelica.Blocks.Math.Feedback addSat annotation (
    Placement(transformation(extent = {{-10, 10}, {10, -10}}, rotation = 270, origin={40,-20})));
  Modelica.Blocks.Math.Product product1 annotation (Placement(transformation(
        extent={{-8,-8},{8,8}},
        origin={0,-66},
        rotation=90)));
  Modelica.Blocks.Math.Abs abs1
    annotation (Placement(transformation(extent={{28,-60},{12,-44}})));
  Modelica.Blocks.Logical.Hysteresis       hysteresis(uLow=eps, uHigh=10*eps)
    annotation (Placement(transformation(extent={{-40,-60},{-56,-44}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder(
    k=1,
    T=0.2*Ti,
    initType=Modelica.Blocks.Types.Init.SteadyState)
    annotation (Placement(transformation(extent={{-12,-60},{-28,-44}})));
protected
  Modelica.Blocks.Sources.Constant zeroI(k = 0) if not useI annotation (
    Placement(transformation(extent={{-28,22},{-12,38}})));
initial equation
  if initType == Init.SteadyState and useI then
    der(add3.u2) = 0;
  elseif initType == Init.InitialState and useI then
    add3.u2 = x_start;
  elseif initType == Init.InitialOutput then
    add3.y = y_start;
  end if;
equation
  connect(addAntiWindup.y, integrator.u) annotation (
    Line(points={{-39,-20},{-32,-20}},      color = {0, 0, 127}));
  connect(integrator.y, add3.u2) annotation (
    Line(points={{-9,-20},{-4,-20},{-4,0},{8,0}},        color = {0, 0, 127}));
  connect(add3.y, variableLimiter.u) annotation (
    Line(points={{31,0},{58,0}},      color = {0, 0, 127}));
  connect(variableLimiter.y, y) annotation (
    Line(points={{81,0},{110,0}},      color = {0, 0, 127}));
  connect(add3.y, addSat.u1) annotation (
    Line(points={{31,0},{40,0},{40,-12}},        color = {0, 0, 127}));
  connect(variableLimiter.y, addSat.u2) annotation (
    Line(points={{81,0},{86,0},{86,-20},{48,-20}},          color = {0, 0, 127}));
  connect(add3.u2, zeroI.y) annotation (
    Line(points={{8,0},{-4,0},{-4,30},{-11.2,30}},     color = {0, 0, 127}));
  connect(u, feedback.u1) annotation (
    Line(points={{-120,0},{-88,0}},      color = {0, 0, 127}));
  connect(feedback.y, add3.u1) annotation (
    Line(points={{-71,0},{-66,0},{-66,8},{8,8}},           color = {0, 0, 127}));
  connect(feedback.y, addAntiWindup.u1) annotation (
    Line(points={{-71,0},{-66,0},{-66,-14},{-62,-14}},          color = {0, 0, 127}));
  connect(addSat.y, addAntiWindup.u2) annotation (
    Line(points={{40,-29},{40,-36},{-66,-36},{-66,-26},{-62,-26}},            color = {0, 0, 127}));
  connect(u_m, feedback.u2) annotation (
    Line(points={{-60,-120},{-60,-80},{-80,-80},{-80,-8}},          color = {0, 0, 127}));
  connect(y_MinInt, variableLimiter.limit2) annotation (Line(points={{90,-60},{54,
          -60},{54,-8},{58,-8}}, color={0,0,127}));
  connect(y_MaxInt, variableLimiter.limit1)
    annotation (Line(points={{90,60},{54,60},{54,8},{58,8}}, color={0,0,127}));
  connect(compInt, product1.u1) annotation (Line(points={{0,-90},{0,-80},{-4.8,
          -80},{-4.8,-75.6}},
                         color={0,0,127}));
  connect(kFFInt, product1.u2) annotation (Line(points={{60,-90},{60,-80},{4.8,-80},
          {4.8,-75.6}}, color={0,0,127}));
  connect(product1.y, add3.u3)
    annotation (Line(points={{0,-57.2},{0,-8},{8,-8}}, color={0,0,127}));
  connect(addSat.y, abs1.u)
    annotation (Line(points={{40,-29},{40,-52},{29.6,-52}}, color={0,0,127}));
  connect(hysteresis.y, integrator.hold) annotation (Line(points={{-56.8,-52},{
          -66,-52},{-66,-40},{-14,-40},{-14,-32}}, color={255,0,255}));
  connect(abs1.y, firstOrder.u)
    annotation (Line(points={{11.2,-52},{-10.4,-52}}, color={0,0,127}));
  connect(firstOrder.y, hysteresis.u)
    annotation (Line(points={{-28.8,-52},{-38.4,-52}}, color={0,0,127}));
  annotation (
    Icon(coordinateSystem(preserveAspectRatio = false)),
    Documentation(info = "<html>
<p>
Proportional - Integral - controller with optional feed-forward and limitation at the output.
</p>
<p>
The integral part can be switched off to obtain a limited P-controller.
</p>
<p>
The feed-forward gain can either be constant or given by the optional input kFF.
</p>
<p>
When the output is limited, the controller cannot bring the control error to zero and the integrator will not stop integrating.
To avoid this <strong>WindUp</strong> - effect, an <strong>Anti-WindUp</strong> loop is implemented:
The difference between unlimited and limited output is fed back to the integrator's input.
</p>
</html>"));
end LimitedPI;
