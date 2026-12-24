within DriveControl.Machines;
model GenericDrive "Acts like a current controlled drive"
  extends Modelica.Electrical.Machines.Icons.Drive;
  parameter DriveControl.DataRecords.GenericDriveData driveData annotation (
      choicesAllMatching=true, Placement(transformation(extent={{-10,60},{10,80}})));
  extends Modelica.Mechanics.Rotational.Interfaces.PartialOneFlangeAndSupport;
  output SI.Torque tauEl=torque.tau "Electical torque";
  output SI.Torque tauSh=-flange.tau "Shaft torque";
  output SI.Power pShaft=tauSh*w "Mechanical shaft power";
  Modelica.Blocks.Interfaces.RealOutput w(unit="rad/s", displayUnit="rpm", start=0)
    "Shaft speed w.r.t. housing" annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-110,0})));
  Modelica.Blocks.Interfaces.RealOutput phi(
    unit="rad",
    displayUnit="deg",
    start=0) "Shaft angle w.r.t. housing" annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=180,
        origin={-110,-60})));
  output SI.AngularAcceleration a=der(w) "Shaft acceleration w.r.t. housing";
  Modelica.Blocks.Interfaces.RealInput tauRef(unit="N.m") "Reference torque"
    annotation (Placement(
        transformation(
        extent={{-20,-20},{20,20}},
        rotation=270,
        origin={0,120})));
  Modelica.Blocks.Continuous.SecondOrder secondOrder(
    k=1,
    w=sqrt(2)/driveData.Tsub,
    D=1/sqrt(2),
    initType=Modelica.Blocks.Types.Init.InitialOutput)
    annotation (Placement(transformation(extent={{-40,-10},{-20,10}})));
  Modelica.Mechanics.Rotational.Sources.Torque torque(useSupport=true)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Mechanics.Rotational.Components.Inertia inertiaRotor(J=driveData.Jr)
    annotation (Placement(transformation(extent={{20,-10},{40,10}})));
  Modelica.Mechanics.Rotational.Components.Inertia inertiaStator(J=driveData.Js)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=270,
        origin={0,-30})));
  Modelica.Mechanics.Rotational.Sensors.RelSpeedSensor relSpeedSensor
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={60,-30})));
  Modelica.Blocks.Nonlinear.VariableLimiter variableLimiter
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={-50,20})));
  Blocks.FieldWeakening fieldWeakening(
    wBase=driveData.wBase,
    tauLim=driveData.tauLim,
    tauMax=driveData.tauMax) annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=90,
        origin={-80,20})));
  Modelica.Blocks.Math.Gain neg(k=-1)
    annotation (Placement(transformation(extent={{-80,50},{-60,70}})));
  Modelica.Mechanics.Rotational.Sensors.RelAngleSensor relAngleSensor
    annotation (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=0,
        origin={60,-80})));
equation
  connect(secondOrder.y, torque.tau)
    annotation (Line(points={{-19,0},{-12,0}},
                                             color={0,0,127}));
  connect(torque.flange, inertiaRotor.flange_a)
    annotation (Line(points={{10,0},{20,0}}, color={0,0,0}));
  connect(inertiaRotor.flange_b, flange)
    annotation (Line(points={{40,0},{100,0}}, color={0,0,0}));
  connect(torque.support,inertiaStator .flange_a)
    annotation (Line(points={{0,-10},{0,-20}}, color={0,0,0}));
  connect(inertiaStator.flange_b, internalSupport)
    annotation (Line(points={{0,-40},{0,-80}}, color={0,0,0}));
  connect(inertiaRotor.flange_b, relSpeedSensor.flange_b) annotation (Line(
        points={{40,0},{80,0},{80,-30},{70,-30}},            color={0,0,0}));
  connect(internalSupport, relSpeedSensor.flange_a)
    annotation (Line(points={{0,-80},{40,-80},{40,-30},{50,-30}},
                                                           color={0,0,0}));
  connect(relSpeedSensor.w_rel, w) annotation (Line(points={{60,-41},{60,-50},{
          -80,-50},{-80,0},{-110,0}},
                             color={0,0,127}));
  connect(variableLimiter.y, secondOrder.u)
    annotation (Line(points={{-50,9},{-50,0},{-42,0}}, color={0,0,127}));
  connect(relSpeedSensor.w_rel, fieldWeakening.u) annotation (Line(points={{60,-41},
          {60,-50},{-80,-50},{-80,8}},  color={0,0,127}));
  connect(fieldWeakening.y, variableLimiter.limit1) annotation (Line(points
        ={{-80,31},{-80,40},{-58,40},{-58,32}}, color={0,0,127}));
  connect(tauRef, variableLimiter.u) annotation (Line(points={{0,120},{0,80},
          {-50,80},{-50,32}}, color={0,0,127}));
  connect(neg.y, variableLimiter.limit2) annotation (Line(points={{-59,60},
          {-42,60},{-42,32}}, color={0,0,127}));
  connect(fieldWeakening.y, neg.u) annotation (Line(points={{-80,31},{-80,
          40},{-90,40},{-90,60},{-82,60}}, color={0,0,127}));
  connect(internalSupport, relAngleSensor.flange_a)
    annotation (Line(points={{0,-80},{50,-80}},
                                                 color={0,0,0}));
  connect(inertiaRotor.flange_b, relAngleSensor.flange_b) annotation (Line(
        points={{40,0},{80,0},{80,-80},{70,-80}},            color={0,0,0}));
  connect(relAngleSensor.phi_rel, phi)
    annotation (Line(points={{60,-69},{60,-60},{-110,-60}},
                                                    color={0,0,127}));
  annotation (Icon(graphics={           Text(
        extent={{-150,-110},{150,-150}},
        textString="%name",
        textColor={0,0,255}),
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
        Line(points={{-80,-20},{-80,-60},{-100,-60}}, color={135,135,135})}),
                           Documentation(info="<html>
<p>
This is a model of a generic drive that behaves like a current controlled drive. 
The reference torque is limited and delayed by a second order block. 
The torque limit is calculated according to the field weakening. 
The limited and delayed torque is applied to the own inertia and to the shaft.
</p>
</html>"));
end GenericDrive;
