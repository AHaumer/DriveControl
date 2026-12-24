within DriveControl.Machines;
model Dcpm "Permanent magnet excited DC-machine"
  extends Modelica.Electrical.Machines.Icons.TransientMachine;
  parameter DriveControl.DataRecords.DriveData driveData annotation (
      choicesAllMatching=true, Placement(transformation(extent={{-10,80},{10,
            100}})));
  extends Modelica.Mechanics.Rotational.Interfaces.PartialOneFlangeAndSupport;
  extends Modelica.Thermal.HeatTransfer.Interfaces.PartialConditionalHeatPort;
  SI.Voltage vA = pin_p.v - pin_n.v "Armature voltage";
  SI.Current iA(start = 0) = pin_p.i "Armature current";
  SI.Power pA = vA*iA "Instantaneous armature power";
  SI.Torque tauEl = -emf.tau "Electrical torque";
  SI.Torque tauShaft = -flange.tau "Shaft torque";
  SI.Power pShaft = tauShaft*w "Shaft power";
  Modelica.Blocks.Interfaces.RealOutput w(unit = "rad/s", displayUnit = "1/min", start = 0) "Speed" annotation (
    Placement(transformation(extent = {{-100, -10}, {-120, 10}})));
  Modelica.Blocks.Interfaces.RealOutput pos(unit = "rad", displayUnit = "deg", start = 0) "Position" annotation (
    Placement(transformation(extent = {{-100, -70}, {-120, -50}})));
  Modelica.Electrical.Analog.Interfaces.PositivePin pin_p annotation (
    Placement(transformation(extent = {{50, 90}, {70, 110}})));
  Modelica.Electrical.Analog.Interfaces.NegativePin pin_n annotation (
    Placement(transformation(extent = {{-70, 90}, {-50, 110}})));
  Modelica.Electrical.Analog.Basic.Resistor resistor(
    R=driveData.RA,
    T_ref=driveData.TARef,
    alpha=driveData.alpha20,
    useHeatPort = true) annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {60, 70})));
  Modelica.Electrical.Analog.Basic.Inductor inductor(L=driveData.LA)
    annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {60, 30})));
  Modelica.Electrical.Analog.Basic.RotationalEMF emf(useSupport = true, k = driveData.kPhi)
    annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}})));
  Modelica.Mechanics.Rotational.Components.Inertia inertiaR(J=driveData.JR)
    annotation (
    Placement(transformation(extent = {{20, -10}, {40, 10}})));
  Modelica.Mechanics.Rotational.Components.Inertia inertiaS(J=driveData.JS)
    annotation (Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {-10, -40})));
  Modelica.Mechanics.Rotational.Sensors.RelSpeedSensor relSpeedSensor annotation (
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 270, origin = {50, -20})));
  Modelica.Mechanics.Rotational.Sensors.RelAngleSensor relAngleSensor annotation (
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 270, origin = {70, -60})));
equation
  connect(emf.flange, inertiaR.flange_a) annotation (
    Line(points = {{10, 0}, {20, 0}}, color = {0, 0, 0}));
  connect(emf.n, pin_n) annotation (
    Line(points = {{0, -10}, {-60, -10}, {-60, 100}}, color = {0, 0, 255}));
  connect(pin_p, resistor.p) annotation (
    Line(points = {{60, 100}, {60, 80}}, color = {0, 0, 255}));
  connect(resistor.n, inductor.p) annotation (
    Line(points = {{60, 60}, {60, 40}}, color = {0, 0, 255}));
  connect(inductor.n, emf.p) annotation (
    Line(points = {{60, 20}, {0, 20}, {0, 10}}, color = {0, 0, 255}));
  connect(inertiaR.flange_b, relSpeedSensor.flange_b) annotation (
    Line(points = {{40, 0}, {50, 0}, {50, -10}}, color = {0, 0, 0}));
  connect(inertiaR.flange_b, relAngleSensor.flange_b) annotation (
    Line(points = {{40, 0}, {70, 0}, {70, -50}}, color = {0, 0, 0}));
  connect(relSpeedSensor.w_rel, w) annotation (
    Line(points = {{39, -20}, {-80, -20}, {-80, 0}, {-110, 0}}, color = {0, 0, 127}));
  connect(relAngleSensor.phi_rel, pos) annotation (
    Line(points = {{59, -60}, {-110, -60}}, color = {0, 0, 127}));
  connect(internalSupport, relSpeedSensor.flange_a) annotation (
    Line(points = {{0, -80}, {50, -80}, {50, -30}}, color = {0, 0, 0}));
  connect(internalSupport, relAngleSensor.flange_a) annotation (
    Line(points = {{0, -80}, {70, -80}, {70, -70}}, color = {0, 0, 0}));
  connect(inertiaR.flange_b, flange) annotation (
    Line(points = {{40, 0}, {100, 0}}, color = {0, 0, 0}));
  connect(resistor.heatPort, internalHeatPort) annotation (
    Line(points = {{50, 70}, {-40, 70}, {-40, -70}, {-100, -70}, {-100, -80}}, color = {191, 0, 0}));
  connect(internalSupport, inertiaS.flange_b) annotation (
    Line(points = {{0, -80}, {-10, -80}, {-10, -50}}, color = {0, 0, 0}));
  connect(inertiaS.flange_a, emf.support) annotation (Line(points = {{-10, -30}, {-10, 0}}, color = {0, 0, 0}));
  annotation (
    Icon(graphics={  Text(extent = {{-150, -110}, {150, -150}}, textString = "%name", textColor = {0, 0, 255}),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=0,
          endAngle=30,
          closure=EllipseClosure.Radial,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=90,
          endAngle=120,
          closure=EllipseClosure.Radial,
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=30,
          endAngle=60,
          closure=EllipseClosure.Radial,
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=60,
          endAngle=90,
          closure=EllipseClosure.Radial,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=120,
          endAngle=150,
          closure=EllipseClosure.Radial,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=150,
          endAngle=180,
          closure=EllipseClosure.Radial,
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=180,
          endAngle=210,
          closure=EllipseClosure.Radial,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=210,
          endAngle=240,
          closure=EllipseClosure.Radial,
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=240,
          endAngle=270,
          closure=EllipseClosure.Radial,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=300,
          endAngle=330,
          closure=EllipseClosure.Radial,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=270,
          endAngle=300,
          closure=EllipseClosure.Radial,
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-100,20},{-60,-20}},
          lineColor={135,135,135},
          startAngle=330,
          endAngle=360,
          closure=EllipseClosure.Radial,
          fillColor={135,135,135},
          fillPattern=FillPattern.Solid),
        Line(points={{-80,-20},{-80,-60},{-100,-60}}, color={135,135,135}),
        Rectangle(
          extent={{-15,10},{15,-10}},
          fillColor={0,255,0},
          fillPattern=FillPattern.Solid,
          origin={-30,-15},
          rotation=90),
        Rectangle(
          extent={{-15,10},{15,-10}},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid,
          origin={-30,15},
          rotation=90)}),
    Documentation(info = "<html>
<p>
The machine model consists of:
</p>
<ul>
<li>armature terminals</li>
<li>temperature dependent armature resistance</li>
<li>armature inductance</li>
<li>electro-mechanical converter, modeling induced voltage and torque</li>
<li>inertia of the rotor</li>
</ul>
<p>
Note: The temperature can be fixed, or it has to be provided at the heatPort where losses are dissipated.
</p>
<p>
Note: The stator can be implicitely fixed, or it has to be fixed externally at the support connector. 
</p>
</html>"));
end Dcpm;
