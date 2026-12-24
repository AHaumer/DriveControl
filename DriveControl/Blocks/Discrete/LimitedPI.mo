within DriveControl.Blocks.Discrete;
block LimitedPI "Discrete limited PI-controller with anti-windup and optonal feed-forward"
  extends Modelica.Blocks.Interfaces.DiscreteSISO;
  extends BaseClasses.PartialLimitedPI;
  import DriveControl.Types.AntiWindup;
  import Modelica.Blocks.Types.Init;
  discrete Real controlError "Control error (set point - measurement)";
protected
  discrete Real preView;
  discrete Real cropped(start = 0);
  discrete Real integralPart(start = 0);
initial equation
  if initType == Init.SteadyState then
    controlError = 0;
  elseif initType == Init.InitialState then
    integralPart = x_start;
  elseif initType == Init.InitialOutput then
    y = y_start;
  end if;
algorithm
  when {sampleTrigger, initial()} then
    controlError := u - u_m;
    if useI then
      //preview output with explicit Euler without influence of limitation
      preView := kp*(controlError + pre(integralPart) + controlError*samplePeriod/Ti) + kFFInt*compInt;
      cropped := preView - min(max(preView, y_MinInt), y_MaxInt);
      //explicit Euler with influence of previewed limitation
      integralPart := pre(integralPart) +
        (if antiWindup==AntiWindup.BackCalc or cropped<=0 then
        (controlError - cropped*kBC/kp)*samplePeriod/Ti else 0);
    else
      preView := 0;
      cropped := 0;
      integralPart := 0;
    end if;
    y := min(max((kp*(controlError + integralPart) + kFFInt*compInt), y_MinInt), y_MaxInt);
  end when;
  annotation (
    Icon(coordinateSystem(preserveAspectRatio = false)),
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
