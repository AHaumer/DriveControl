within DriveControl.Blocks.Discrete;
block Pwm "Pulse width modulation block"
  extends Modelica.Blocks.Icons.DiscreteBlock;
  import Modelica.Units.SI;
  parameter SI.Frequency fSw "Switching frequency";
  parameter SI.Time startTime = 0 "Start time";
  Modelica.Blocks.Interfaces.RealInput vRef annotation (
    Placement(transformation(extent = {{-140, -20}, {-100, 20}})));
  Modelica.Blocks.Interfaces.RealInput vMax annotation (
    Placement(transformation(extent = {{-20, -20}, {20, 20}}, rotation = 0, origin = {-120, 60})));
  Modelica.Blocks.Interfaces.BooleanOutput fireL "Left leg" annotation (
    Placement(transformation(extent = {{100, 50}, {120, 70}})));
  Modelica.Blocks.Interfaces.BooleanOutput fireR "Right leg" annotation (
    Placement(transformation(extent = {{100, -70}, {120, -50}})));
  Modelica.Blocks.Discrete.Sampler sampler(final startTime = startTime,
                                                                        final
      samplePeriod=1/fSw)                                                                          annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 0, origin = {-80, 0})));
  Modelica.Blocks.Math.Division division annotation (
    Placement(transformation(extent = {{-50, 10}, {-30, -10}})));
  Modelica.Blocks.Nonlinear.Limiter limiter(uMax = +1, uMin = -1) annotation (
    Placement(transformation(extent = {{-20, -10}, {0, 10}})));
  Modelica.Blocks.Sources.Trapezoid carrier(
    rising=0.5/fSw,                                          width = 0,
    falling=0.5/fSw,
    period=1/fSw,                                                                                        startTime = startTime) annotation (
    Placement(transformation(extent = {{-10, 10}, {10, -10}}, rotation = 180, origin = {80, 0})));
  Modelica.Blocks.Logical.Greater greaterL annotation (
    Placement(transformation(extent = {{70, 50}, {90, 70}})));
  Modelica.Blocks.Math.Add addL(k1 = 0.5, k2 = 0.5) annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 0, origin = {40, 60})));
  Modelica.Blocks.Sources.Constant constOne(k = 1) annotation (
    Placement(transformation(extent = {{-10, 10}, {10, -10}}, rotation = 180, origin = {40, 0})));
  Modelica.Blocks.Logical.Greater greaterR annotation (
    Placement(transformation(extent = {{70, -50}, {90, -70}})));
  Modelica.Blocks.Math.Add addR(k1 = -0.5, k2 = 0.5) annotation (
    Placement(transformation(extent = {{-10, 10}, {10, -10}}, rotation = 0, origin = {40, -60})));
equation
  connect(vRef, sampler.u) annotation (
    Line(points = {{-120, 0}, {-92, 0}}, color = {0, 0, 127}));
  connect(sampler.y, division.u1) annotation (
    Line(points = {{-69, 0}, {-60, 0}, {-60, -6}, {-52, -6}}, color = {0, 0, 127}));
  connect(vMax, division.u2) annotation (
    Line(points = {{-120, 60}, {-60, 60}, {-60, 6}, {-52, 6}}, color = {0, 0, 127}));
  connect(division.y, limiter.u) annotation (
    Line(points = {{-29, 0}, {-22, 0}}, color = {0, 0, 127}));
  connect(greaterL.y, fireL) annotation (
    Line(points = {{91, 60}, {110, 60}}, color = {255, 0, 255}));
  connect(addL.y, greaterL.u1) annotation (
    Line(points = {{51, 60}, {68, 60}}, color = {0, 0, 127}));
  connect(carrier.y, greaterL.u2) annotation (
    Line(points = {{69, 0}, {60, 0}, {60, 52}, {68, 52}}, color = {0, 0, 127}));
  connect(carrier.y, greaterR.u2) annotation (
    Line(points = {{69, 0}, {60, 0}, {60, -52}, {68, -52}}, color = {0, 0, 127}));
  connect(limiter.y, addL.u1) annotation (
    Line(points = {{1, 0}, {10, 0}, {10, 66}, {28, 66}}, color = {0, 0, 127}));
  connect(addR.y, greaterR.u1) annotation (
    Line(points = {{51, -60}, {68, -60}}, color = {0, 0, 127}));
  connect(constOne.y, addL.u2) annotation (
    Line(points = {{29, 0}, {20, 0}, {20, 54}, {28, 54}}, color = {0, 0, 127}));
  connect(limiter.y, addR.u1) annotation (
    Line(points = {{1, 0}, {10, 0}, {10, -66}, {28, -66}}, color = {0, 0, 127}));
  connect(constOne.y, addR.u2) annotation (
    Line(points = {{29, 0}, {20, 0}, {20, -54}, {28, -54}}, color = {0, 0, 127}));
  connect(greaterR.y, fireR) annotation (
    Line(points = {{91, -60}, {110, -60}}, color = {255, 0, 255}));
  annotation (
    Icon(graphics={  Line(points={{-82,0},{-4,0}},      color = {28, 108, 200}), Line(points = {{-82, -20}, {-82, -20}, {-62, 20}, {-42, -20}, {-42, -20}}, color = {0, 0, 255}), Line(points = {{-42, -20}, {-42, -20}, {-22, 20}, {-2, -20}, {-2, -20}}, color = {0, 0, 255}), Line(points = {{18, -20}, {20, -20}, {22, -20}, {22, 20}, {42, 20}, {42, -20}, {62, -20}, {62, -16}}, color = {255, 0, 255}), Line(points = {{58, -20}, {60, -20}, {62, -20}, {62, 20}, {82, 20}, {82, -20}, {82, -20}, {86, -20}}, color = {255, 0, 255}), Line(points = {{-62, -22}, {-62, -64}, {42, -64}, {42, -36}}, color = {0, 0, 255}), Line(points = {{42, -36}, {42, -36}, {38, -50}, {42, -50}, {46, -50}, {42, -36}}, color = {0, 0, 255}),
                                                                                 Line(points={{-82,20},
              {-82,20},{-62,-20},{-42,20},{-42,20}},                                                                                                        color = {0, 0, 255}),
                                                                                 Line(points={{-42,20},
              {-42,20},{-22,-20},{-2,20},{-2,20}},                                                                                                          color = {0, 0, 255})}),
    Documentation(info = "<html>
<p>
The reference voltage is sampled, then divided by the maximum available voltage, and limited in the range of [-1, +1]. 
This signal is mapped to the range [0, +1] for the left branch and to the range [-1, 0] for the right branch. 
Both signals are compared to the triangular carrier with amplitude 1 and frqequency equal to switching frequency. 
The comparisons deliver the fire commands for left and right branches. 
Protection within the branches i.e. the fire command of high-side and low-side switch are inverse 
is managed within the H-bridge.
</html>"));
end Pwm;
