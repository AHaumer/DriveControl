within ;
package DriveControl "Library to demonstrate control of electrical drives"
  extends Modelica.Icons.Package;
  import Modelica.Units.SI;
  import Modelica.Units.Conversions.from_rpm;
  import Modelica.Constants.pi;

  annotation (uses(Modelica(version="4.1.0")),
    version="3.0.0", versionDate="2026-12-20",
    preferredView="info", Documentation(info="<html>
<p><a href=\"https://www.oth-regensburg.de/en/faculties/electrical-engineering-and-information-technology.html\"><img src=\"modelica://DriveControl/Resources/Images/OTH_EI.png\" align=\"middle\"></a> 
   <a href=\"http://www.edrives.eu/\"><img src=\"modelica://DriveControl/Resources/Images/EDrives.png\" align=\"middle\"></a></p>
<p>
This library demonstrates the <b>control of electric drives</b>.<br> 
It is a substantially enhanced version used for the <a href=\"modelica://DriveControl/Resources/Documents/DriveControl2p.pdf\">tutorial</a> 
held at the <a href=\"https://2017.international.conference.modelica.org/\">12<sup>th</sup> Modelica Conference 2017</a> in Prague.
</p>
</html>"),
    conversion(noneFromVersion="4.0.0"),
    Icon(graphics={
        Rectangle(
          extent={{-50,60},{-70,-60}},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={128,128,128}),
        Rectangle(
          extent={{-50,60},{70,-60}},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={215,215,215}),
        Rectangle(
          extent={{70,10},{100,-10}},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={95,95,95}),
        Polygon(
          points={{-60,-90},{-50,-90},{-20,-20},{30,-20},{60,-90},{70,-90},{70,-100},
              {-60,-100},{-60,-90}},
          fillPattern=FillPattern.Solid)}));
end DriveControl;
