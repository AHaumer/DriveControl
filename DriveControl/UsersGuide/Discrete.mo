within DriveControl.UsersGuide;
class Discrete "Discrete Controllers"
  extends Modelica.Icons.Information;
  annotation (preferredView="info",Documentation(info="<html>
<p>
For discrete controllers the parameters of the continuous controllers can be used, provided that 
the switching period (and delays caused by sampling) <code>T<sub>s</sub>=1/f<sub>s</sub> &#x226A; T<sub>A</sub></code> is substantially smaller 
than the smallest time constant of the drive, normally the armature time constant.
</p>
<p>
There are two versions of the examples:
</p>
<ul>
<li><a href=\"modelica://DriveControl.Blocks.Continuous\">Continuous controller</a> with <a href=\"modelica://DriveControl.PowerElectronics.AveragingInverter\">averaging inverter</a></li>
<li><a href=\"modelica://DriveControl.Blocks.Discrete\">Discrete controller</a> with <a href=\"modelica://DriveControl.PowerElectronics.AveragingInverter\">switching inverter</a></li></li>
</ul>
</html>"));
end Discrete;
