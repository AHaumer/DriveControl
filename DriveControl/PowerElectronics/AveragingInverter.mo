within DriveControl.PowerElectronics;
model AveragingInverter "Power balance inverter"
  extends Modelica.Blocks.Icons.Block;
  extends BaseClasses.PartialInverter(
    v1 = multiSensorBat.v,
    i1 = multiSensorBat.i,
    v2 = multiSensorMot.v,
    i2 = multiSensorMot.i);
  parameter SI.Time Td "Dead time";
  parameter SI.Time Ti = 1e-6 "Integral time constant of power balance";
  SI.Voltage v1 = multiSensorBat.v "Battery voltage";
  SI.Current i1 = multiSensorBat.i "Battery current";
  SI.Voltage v2 = multiSensorMot.v "Motor voltage";
  SI.Current i2 = multiSensorMot.i "Motor current";
  Modelica.Electrical.Analog.Basic.Ground ground annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 0, origin={70,-70})));
  Blocks.Continuous.Pwm pwm(Td=Td) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        origin={0,-40},
        rotation=90)));
  PowerBalance inverter(Ti=Ti)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
equation
  connect(multiSensorBat.v, VBAct) annotation (
    Line(points = {{-64, 49}, {-64, 30}, {-60, 30}, {-60, -110}}, color = {0, 0, 127}));
  connect(nMot, ground.p) annotation (
    Line(points={{100,-60},{70,-60}},      color = {0, 0, 255}));
  connect(multiSensorMot.i, IAAct) annotation (
    Line(points = {{64, 49}, {64, 30}, {60, 30}, {60, -110}}, color = {0, 0, 127}));
  connect(VARef, pwm.u)
    annotation (Line(points={{0,-120},{0,-52}}, color={0,0,127}));
  connect(multiSensorBat.v, pwm.vSrc) annotation (Line(points={{-64,49},{-64,30},
          {-60,30},{-60,-70},{-6,-70},{-6,-52}}, color={0,0,127}));
  connect(multiSensorBat.power, inverter.P1) annotation (Line(points={{-81,
          54},{-90,54},{-90,40},{-6,40},{-6,12}}, color={0,0,127}));
  connect(multiSensorMot.power, inverter.P2)
    annotation (Line(points={{59,54},{6,54},{6,12}}, color={0,0,127}));
  connect(inverter.dc_p2, multiSensorMot.pc) annotation (Line(points={{10,6},
          {30,6},{30,60},{60,60}}, color={0,0,255}));
  connect(inverter.dc_n2, ground.p) annotation (Line(points={{10,-6},{30,-6},
          {30,-60},{70,-60}}, color={0,0,255}));
  connect(inverter.dc_p1, multiSensorBat.nc) annotation (Line(points={{-10,
          6},{-30,6},{-30,60},{-60,60}}, color={0,0,255}));
  connect(inverter.dc_n1, nBat) annotation (Line(points={{-10,-6},{-30,-6},
          {-30,-60},{-100,-60}}, color={0,0,255}));
  connect(pwm.y, inverter.vRef)
    annotation (Line(points={{0,-29},{0,-12}}, color={0,0,127}));
  annotation (
    defaultComponentName = "inverter",
    Icon(graphics={  Line(points = {{-100, -100}, {100, 100}}, color = {0, 0, 127}), Rectangle(extent = {{-40, 40}, {40, -40}}, lineColor = {255, 255, 255}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid), Line(points = {{-40, 0}, {-28, 0}}, color = {0, 0, 255}), Line(points = {{-28, 20}, {-28, -20}}, color = {0, 0, 255}), Line(points = {{-20, 20}, {-20, -20}}, color = {0, 0, 255}), Line(points = {{-20, 4}, {0, 24}, {0, 40}}, color = {0, 0, 255}), Line(points = {{0, -24}, {10, -24}, {10, 24}, {0, 24}}, color = {0, 0, 255}), Line(points = {{0, 8}, {20, 8}}, color = {0, 0, 255}), Line(points = {{10, 8}, {0, -8}, {20, -8}, {10, 8}}, color = {0, 0, 255}), Line(points = {{-4, -20}, {-10, -8}, {-16, -14}, {-4, -20}}, color = {0, 0, 255}), Line(points = {{-20, -4}, {0, -24}, {0, -40}}, color = {0, 0, 255})}),
    Documentation(info = "<html>
<p>
The averaging inverter limits and delays the reference voltage, then applying this voltage to the motor terminals. 
The battery current is determined by an integral controller aiming at a power balance 
between consumption from the battery and delivery to the motor.
</p>
</html>"));
end AveragingInverter;
