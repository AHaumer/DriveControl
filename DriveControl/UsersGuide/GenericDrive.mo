within DriveControl.UsersGuide;
class GenericDrive "GenericDrive"
  extends Modelica.Icons.Information;
  annotation (preferredView="info",Documentation(info="<html>
<p>
The transfer function of every correctly current-controlled (according to the magnitude optimum) electric drive 
equals a second-order with a characteristic time substitute constant <code>T<sub>sub</sub></code>.
</p>
<p>
The torque of every electric drive is limited twice: 1. due to its maximum torque (<code>tauMax</code> which in field weakening is dependent on the inverse square of speed) 
and 2. due to the current limit of the power electronics (<code>tauLim</code> which in field weakening is dependent on the inverse of speed).
</p>
<p>
Therefore, a correctly current-controlled electric drive - neglecting switching effects from power electronics as torque ripple - 
can be modeled as a source of torque with limited torque and a second order delay of torque request.
</p>
<p>
On top, a speed controller (parameterized according to the symmetrical optimum) can be added. 
The parameters are calculated automatically. 
The user can choose the type of anti-windup: Clamped or Back-Calculation (wi´hich is the recommended default). 
</p>
<p>
Knowing only a few data shown in the <a href=\"modelica://DriveControl.DataRecords.GenericDriveData\">GenericDriveData</a> record, 
it is possible to use a controlled elctric drive in your system.
</p>
</html>"));
end GenericDrive;
