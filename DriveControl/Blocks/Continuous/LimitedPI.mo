within DriveControl.Blocks.Continuous;
block LimitedPI
  "Continuous limited PI-controller with anti-windup and optional feed-forward"
  extends BaseClasses.PartialLimitedPI;
  import DriveControl.Types.AntiWindup;
  import Modelica.Blocks.Types.Init;
protected
  Real preView "preview output without limitation";
  Real cropped(start = 0) "targeted output - limited output";
  Real integralPart(start = 0) "integrator state";
initial equation
  if useI then
    if initType == Init.SteadyState then
      der(integralPart) = 0;
    elseif initType == Init.InitialState then
      integralPart = x_start;
    elseif initType == Init.InitialOutput then
      integralPart = (min(max(y_start, y_MinInt), y_MaxInt) - kFFInt*compInt)/kp - (u - u_m);
    end if;
  end if;
equation
  assert(y_MaxInt>y_MinInt, "Limits are erroneous");
  e = u - u_m;
  if useI then
    preView = kp*(e + integralPart) + kFFInt*compInt;
    y = min(max(preView, y_MinInt), y_MaxInt);
    cropped = preView - y;
    holdInt =(preView>y_MaxInt and e>0) or (preView<y_MinInt and e<0);
    if antiWindup==AntiWindup.BackCalc then
      der(integralPart) = (e - cropped*kBC/kp)/Ti;
    else//antiWindup==AntiWindup.Clamped
      der(integralPart) = (if holdInt then 0 else e/Ti);
    end if;
  else
    preView = kp*e + kFFInt*compInt;
    y = min(max(preView, y_MinInt), y_MaxInt);
    cropped = preView - y;
    holdInt = false;
    integralPart = 0;
  end if;
  annotation (
    Icon(coordinateSystem(preserveAspectRatio = false), graphics={
      Polygon(points = {{-80, 90}, {-88, 68}, {-72, 68}, {-80, 90}}, lineColor={175,175,175}, fillColor={175,175,175}, fillPattern=FillPattern.Solid),
      Polygon(points = {{90, -80}, {68, -72}, {68, -88}, {90, -80}}, lineColor={175,175,175}, fillColor={175,175,175}, fillPattern=FillPattern.Solid),
      Line(points = {{-80, 78}, {-80, -90}}, color={175,175,175}),
      Line(points = {{-90, -80}, {82, -80}}, color={175,175,175}),
      Line(visible = useI, points={{-80,-80},{-80,-20},{40,65},{60,65}}, color = {0, 0, 127}),
      Text(extent = {{0, 6}, {60, -56}}, textColor = {192, 192, 192}, textString = "PI", visible = useI),
      Line(visible = not useI, points = {{-80, -80}, {-80, 24}, {56, 24}}, color = {0, 0, 127}),
      Text(extent = {{0, 6}, {60, -56}}, textColor = {192, 192, 192}, textString = "P", visible = not useI)}),
    Documentation(info = "<html>
<p>
Continuous Proportional - Integral - controller with optional feed-forward and limitation at the output.
</p>
<p>
When the output is limited, the controller cannot bring the control error to zero and the integrator will not stop integrating.
To avoid this <strong>WindUp</strong> - effect, an <strong>Anti-WindUp</strong> loop is implemented. 
First, a preview without limitation is calculated. Then the cropped part due to limitation is deduced from the input of the integrator. 
Thus the final output of the controller avoiding WindUp can be calculated.
</p>
</html>"));
end LimitedPI;
