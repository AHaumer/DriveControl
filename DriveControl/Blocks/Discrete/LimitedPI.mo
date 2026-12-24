within DriveControl.Blocks.Discrete;
block LimitedPI  "Discrete limited PI-controller with anti-windup and optional feed-forward"
  extends BaseClasses.PartialLimitedPI;
  extends Modelica.Blocks.Interfaces.DiscreteBlock;
  import DriveControl.Types.AntiWindup;
  import Modelica.Blocks.Types.Init;
protected
  discrete Real preView "preview output without limitation";
  discrete Real cropped(start = 0) "targeted output - limited output";
  discrete Real integralPart(start = 0) "integrator state";
initial equation
  if useI then
    if initType == Init.SteadyState then
      e = 0;
    elseif initType == Init.InitialState then
      integralPart = x_start;
    elseif initType == Init.InitialOutput then
      integralPart = (min(max(y_start, y_MinInt), y_MaxInt) - kFFInt*compInt)/kp - (u - u_m);
    end if;
  end if;
equation
  assert(not useI or Ti>samplePeriod, "samplePeriod larger than integral time constant");
  assert(y_MaxInt>y_MinInt, "Limits are erroneous");
algorithm
  when {sampleTrigger, initial()} then
    e :=u - u_m;
    if useI then
      //preview output with explicit Euler without influence of limitation
      preView := kp*(e + pre(integralPart) + e*samplePeriod/Ti) + kFFInt*compInt;
      cropped := preView - min(max(preView, y_MinInt), y_MaxInt);
      holdInt :=(preView>y_MaxInt and e>0) or (preView<y_MinInt and e<0);
      //explicit Euler with influence of previewed limitation
      if antiWindup==AntiWindup.BackCalc then
        integralPart := pre(integralPart) + (e - cropped*kBC/kp)*samplePeriod/Ti;
      else//antiWindup==AntiWindup.Clamped
        integralPart := pre(integralPart) +
          (if holdInt then 0 else e*samplePeriod/Ti);
      end if;
    else
      preView := kp*e + kFFInt*compInt;
      cropped := preView - min(max(preView, y_MinInt), y_MaxInt);
      holdInt := false;
      integralPart :=0;
    end if;
    y := min(max((kp*(e + integralPart) + kFFInt*compInt), y_MinInt), y_MaxInt);
  end when;
  annotation (
    Icon(coordinateSystem(preserveAspectRatio = false), graphics={
      Polygon(points = {{-80, 90}, {-88, 68}, {-72, 68}, {-80, 90}},
        lineColor={175,175,175}, fillColor={175,175,175}, fillPattern=FillPattern.Solid),
      Polygon(points = {{90, -80}, {68, -72}, {68, -88}, {90, -80}},
        lineColor={175,175,175}, fillColor={175,175,175}, fillPattern=FillPattern.Solid),
      Line(points = {{-80, 78}, {-80, -90}}, color={175,175,175}),
      Line(points = {{-90, -80}, {82, -80}}, color={175,175,175}),
      Line(visible = useI, points={{-80,-80},{-80,-20},{40,65},{60,65}}, color = {0, 0, 127}),
      Text(extent = {{0, 6}, {60, -56}}, textColor={175,175,175}, visible = useI, textString="PI"),
      Line(visible = not useI, points = {{-80, -80}, {-80, 24}, {56, 24}}, color = {0, 0, 127}),
      Text(extent = {{0, 6}, {60, -56}}, textColor = {192, 192, 192}, textString = "P", visible = not useI)}),
    Documentation(info = "<html>
<p>
Discrete Proportional - Integral - controller with optional feed-forward and limitation at the output.
</p>
<p>
The integration is substituted by the Euler formula:
<pre>integralPart = pre(integralPart) + controlError/Ti*Tsample;</pre>
</p>
<p>
When the output is limited, the controller cannot bring the control error to zero and the integrator will not stop integrating.
To avoid this <strong>WindUp</strong> - effect, an <strong>Anti-WindUp</strong> loop is implemented. 
First, a preview without limitation is calculated. Then the cropped part due to limitation is deduced from the input of the integrator. 
Thus the final output of the controller avoiding WindUp can be calculated.
</p>
</html>"));
end LimitedPI;
