within DriveControl.Blocks;
block GenericSpeedController "Speed controller for GenericDrive"
  extends Modelica.Blocks.Interfaces.SISO;
  import Modelica.Blocks.Types.Init;
  import DriveControl.Types.AntiWindup;
  parameter DriveControl.DataRecords.GenericDriveData driveData annotation (
      choicesAllMatching=true, Placement(transformation(extent={{-10,60},{10,80}})));
  parameter AntiWindup antiWindup=AntiWindup.BackCalc "Type of Ant-Windup"
    annotation (Dialog(tab="Advanced", group="Anti-Windup"));
  parameter Real eps=1e-6 "Epsilon for integrator hold (anti-windup)"
    annotation(Dialog(tab="Advanced", group="Anti-Windup", enable=antiWindup==AntiWindup.Clamped));
  parameter Real kBC(final min=100*Modelica.Constants.eps)=1 "Factor for back-calculation"
    annotation(Dialog(tab="Advanced", group="Anti-Windup", enable=antiWindup==AntiWindup.BackCalc));
  parameter Modelica.Blocks.Types.Init initType=Modelica.Blocks.Types.Init.NoInit
    "Type of initialization (1: no init, 2: steady state, 3: initial state, 4: initial output)"
    annotation(Evaluate=true,
      Dialog(group="Initialization"));
  parameter Real x_start=0 "Initial or guess value of state"
    annotation (Dialog(group="Initialization"));
  parameter Real y_start=0 "Initial value of output"
    annotation(Dialog(enable=initType == Init.SteadyState or initType == Init.InitialOutput, group=
          "Initialization"));
  Modelica.Blocks.Interfaces.RealInput u_m "Connector of measured signal"
    annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={0,-120})));
  Continuous.SlewRateLimiter          slewRateLimiter(limitation=DriveControl.Types.Limitation.Symmetric)
    annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));
  Continuous.LimitedPI          limitedPI(
    kp=driveData.kpw,
    eps=eps,
    kBC=kBC,
    Ti=driveData.Tiw,
    antiWindup=antiWindup,
    limitation=DriveControl.Types.Limitation.Symmetric,
    initType=initType,
    x_start=x_start,
    y_start=y_start)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  DriveControl.Blocks.FieldWeakening fieldWeakening(
    wBase=driveData.wBase,
    tauLim=driveData.tauLim,
    tauMax=driveData.tauMax) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=0,
        origin={20,-80})));
  Modelica.Blocks.Math.Gain gain(k=1/(driveData.Jr + driveData.JL))
    annotation (Placement(transformation(extent={{-20,-50},{-40,-30}})));
equation
  connect(u, slewRateLimiter.u)
    annotation (Line(points={{-120,0},{-62,0}}, color={0,0,127}));
  connect(slewRateLimiter.y, limitedPI.u)
    annotation (Line(points={{-39,0},{-12,0}}, color={0,0,127}));
  connect(u_m, limitedPI.u_m) annotation (Line(points={{0,-120},{0,-20},{-6,-20},
          {-6,-12}}, color={0,0,127}));
  connect(u_m, fieldWeakening.u) annotation (Line(points={{0,-120},{0,-80},{8,
          -80}},
                     color={0,0,127}));
  connect(limitedPI.y, y)
    annotation (Line(points={{11,0},{110,0}}, color={0,0,127}));
  connect(gain.y, slewRateLimiter.rising)
    annotation (Line(points={{-41,-40},{-56,-40},{-56,-12}}, color={0,0,127}));
  connect(gain.u, fieldWeakening.y) annotation (Line(points={{-18,-40},{40,-40},
          {40,-80},{31,-80}}, color={0,0,127}));
  connect(fieldWeakening.y, limitedPI.y_Max) annotation (Line(points={{31,-80},
          {40,-80},{40,6},{12,6}}, color={0,0,127}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Polygon(
          points={{-80,90},{-88,68},{-72,68},{-80,90}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-80,78},{-80,-90}}, color={192,192,192}),
        Line(points={{-80,-80},{-80,-20},{40.8594,66.3281},{60,66}},color = {0,0,127}),
        Line(points={{-90,-80},{82,-80}}, color={192,192,192}),
        Polygon(
          points={{90,-80},{68,-72},{68,-88},{90,-80}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid)}),
    Documentation(info="<html>
<p>
Proportional - Integral - controller with anti-windup according to symmetrical optium.
<p>
The limit of the output (reference torque) is calculated according to the field weakening torque limit.
</p>
<p>
The same limit is used for the slew rate limit of the input (reference speed).
</p>
</html>"));
end GenericSpeedController;
