within DriveControl.Blocks;
block FieldWeakening
  "Calculates admissible torque in field weakening"
  extends Modelica.Blocks.Interfaces.SISO(u(unit="rad/s"), y(unit="N.m"));
  parameter SI.AngularVelocity wBase(displayUnit="rpm") "Base speed";
  parameter SI.Torque tauLim "Torque limit (PE)";
  parameter SI.Torque tauMax "Maximum Torque (machine)";
equation
  assert(tauLim<tauMax, "Check parameters: tauLim<tauMax?");
  if noEvent(abs(u)<=wBase) then
    y=min(tauLim, tauMax);
  else
    y=min(tauLim*abs(wBase/abs(u)), tauMax*(wBase/u)^2);
  end if;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Polygon(
            lineColor={192,192,192},
            fillColor={192,192,192},
            fillPattern=FillPattern.Solid,
            points={{-80,90},{-88,68},{-72,68},{-80,90}}),
          Line(
            points={{-80,78},{-80,-90}},
            color={192,192,192}),
          Line(
            points={{-90,-80},{82,-80}},
            color={192,192,192}),
          Polygon(
            lineColor={192,192,192},
            fillColor={192,192,192},
            fillPattern=FillPattern.Solid,
            points={{90,-80},{68,-72},{68,-88},{90,-80}}),
        Line(points={{-80,40},{0,40}}, color={0,0,0}),
        Line(points={{0,40},{10,22.9},{20,10},{30,0},{40,-8},{50,-14.5},{60,-20}},
            color={0,0,0})}),                                    Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
This block calulates the torque limit in the field weakening region. 
As long as speed <code>|u|</code> is below base speed <code>wBase</code> (the beginning of the field weakening regtion), 
torque is limited to the monimum of <code>tauLim</code> which stems from the power electronics and 
<code>tauMax</code> which is the break-down torque of the machine. 
When speed is above base speed, <code>tauLim</code> decreases with <code>wBase/u</code> and 
<code>tauMax</code> decreases with <code>(wBase/u)<sup>2</sup></code>. 
The torque limit is the result presented at the output <code>y</code>.
</p>
</html>"));
end FieldWeakening;
