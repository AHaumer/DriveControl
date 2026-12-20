within DriveControl.PowerElectronics;
model PowerBalance "Lossless power balance"
  extends Modelica.Electrical.PowerConverters.Interfaces.DCDC.DCtwoPin1;
  extends Modelica.Electrical.PowerConverters.Interfaces.DCDC.DCtwoPin2;
  parameter SI.Time Ti = 1e-6 "Integral time constant of power balance";

  Modelica.Electrical.Analog.Sources.SignalCurrent signalCurrent annotation (
    Placement(transformation(extent = {{10, 10}, {-10, -10}}, rotation = 90, origin={-70,20})));
  Modelica.Blocks.Continuous.Integrator integrator(k=1/Ti)   annotation (
    Placement(transformation(extent={{-10,10},{-30,30}})));
  Modelica.Blocks.Math.Feedback feedback annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin={20,20})));
  Modelica.Electrical.Analog.Sources.SignalVoltage signalVoltage annotation (
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 90, origin={70,-20})));
  Modelica.Blocks.Interfaces.RealInput vRef
    "Connector of Real input signal" annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        origin={0,-120},
        rotation=90)));
  Modelica.Blocks.Interfaces.RealInput P1 "Connector of Real input signal"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        origin={-60,120},
        rotation=270)));
  Modelica.Blocks.Interfaces.RealInput P2 "Connector of Real input signal"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        origin={60,120},
        rotation=270)));
equation
  connect(dc_p2, signalVoltage.p)
    annotation (Line(points={{100,60},{70,60},{70,-10}}, color={0,0,255}));
  connect(signalVoltage.n, dc_n2) annotation (Line(points={{70,-30},{70,-60},
          {100,-60}}, color={0,0,255}));
  connect(dc_n1, signalCurrent.n) annotation (Line(points={{-100,-60},{-70,
          -60},{-70,10}}, color={0,0,255}));
  connect(signalCurrent.p, dc_p1) annotation (Line(points={{-70,30},{-70,60},
          {-100,60}}, color={0,0,255}));
  connect(integrator.y, signalCurrent.i)
    annotation (Line(points={{-31,20},{-58,20}}, color={0,0,127}));
  connect(feedback.y, integrator.u)
    annotation (Line(points={{11,20},{-8,20}}, color={0,0,127}));
  connect(vRef, signalVoltage.v)
    annotation (Line(points={{0,-120},{0,-20},{58,-20}}, color={0,0,127}));
  connect(P1, feedback.u2) annotation (Line(points={{-60,120},{-60,80},{20,
          80},{20,28}}, color={0,0,127}));
  connect(P2, feedback.u1)
    annotation (Line(points={{60,120},{60,20},{28,20}}, color={0,0,127}));
  annotation (
    defaultComponentName = "inverter",
    Icon(graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,127},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
                     Line(points = {{-100, -100}, {100, 100}}, color = {0, 0, 127}), Rectangle(extent = {{-40, 40}, {40, -40}}, lineColor = {255, 255, 255}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid), Line(points = {{-40, 0}, {-28, 0}}, color = {0, 0, 255}), Line(points = {{-28, 20}, {-28, -20}}, color = {0, 0, 255}), Line(points = {{-20, 20}, {-20, -20}}, color = {0, 0, 255}), Line(points = {{-20, 4}, {0, 24}, {0, 40}}, color = {0, 0, 255}), Line(points = {{0, -24}, {10, -24}, {10, 24}, {0, 24}}, color = {0, 0, 255}), Line(points = {{0, 8}, {20, 8}}, color = {0, 0, 255}), Line(points = {{10, 8}, {0, -8}, {20, -8}, {10, 8}}, color = {0, 0, 255}), Line(points = {{-4, -20}, {-10, -8}, {-16, -14}, {-4, -20}}, color = {0, 0, 255}), Line(points = {{-20, -4}, {0, -24}, {0, -40}}, color = {0, 0, 255})}),
    Documentation(info = "<html>
<p>
The averaging inverter limits and delays the reference voltage, then applying this voltage to the motor terminals. 
The battery current is determined by an integral controller aiming at a power balance 
between consumption from the battery and delivery to the motor.
</p>
</html>"));
end PowerBalance;
