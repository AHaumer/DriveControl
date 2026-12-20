within DriveControl.Blocks.Continuous;
block Pwm "Continuous PWM"
  extends Modelica.Blocks.Interfaces.SISO;
  parameter SI.Time Td "Dead time";
  Modelica.Blocks.Math.Gain gain(k=-1)   annotation (
    Placement(transformation(extent={{-10,-10},{10,10}},
        origin={-80,30},
        rotation=270)));
  Modelica.Blocks.Nonlinear.VariableLimiter variableLimiter annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation=0,    origin={-30,0})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder(T=Td, initType=Modelica.Blocks.Types.Init.InitialOutput)     annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 0, origin={30,0})));

  Modelica.Blocks.Interfaces.RealInput vSrc
    "Connector of Real input signal"
    annotation (Placement(transformation(extent={{-140,40},{-100,80}})));
equation
  connect(u, variableLimiter.u)
    annotation (Line(points={{-120,0},{-42,0}}, color={0,0,127}));
  connect(variableLimiter.y, firstOrder.u)
    annotation (Line(points={{-19,0},{18,0}}, color={0,0,127}));
  connect(firstOrder.y, y)
    annotation (Line(points={{41,0},{110,0}}, color={0,0,127}));
  connect(vSrc, gain.u) annotation (Line(points={{-120,60},{-80,60},{-80,
          42}}, color={0,0,127}));
  connect(gain.y, variableLimiter.limit2) annotation (Line(points={{-80,
          19},{-80,-8},{-42,-8}}, color={0,0,127}));
  connect(vSrc, variableLimiter.limit1) annotation (Line(points={{-120,60},
          {-60,60},{-60,8},{-42,8}}, color={0,0,127}));
  annotation (Icon(graphics={
        Line(
          points={{50,0},{100,0}},
          color={0,0,0},
          arrow={Arrow.None,Arrow.Filled}),
        Line(points={{-30,0},{30,0}}, rotation=45),
        Ellipse(lineColor={0,0,127}, extent={{-50,-50},{50,50}}),
        Line(points={{-30,0},{30,0}}, rotation=135),
        Line(
          points={{-113.137,-28.2843},{-84.8528,0},{-50.9117,0}},
          color={0,0,0},
          arrow={Arrow.None,Arrow.Filled},
          rotation=-45),
        Line(
          points={{-100,0},{-50,0}},
          color={0,0,0},
          arrow={Arrow.None,Arrow.Filled})}));
end Pwm;
