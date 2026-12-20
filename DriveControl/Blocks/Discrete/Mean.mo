within DriveControl.Blocks.Discrete;
block Mean "Calculate mean over period defined by trigger"
  extends Modelica.Blocks.Interfaces.DiscreteSISO;
  parameter Real x0 = 0 "Start value of integrator state";
  parameter Real y0 = 0 "Start value of output";
  parameter Boolean yGreaterOrEqualZero = false "= true, if output y is guaranteed to be >= 0 for the exact solution" annotation (
    Evaluate = true,
    Dialog(tab = "Advanced"));
protected
  Integer k(start = 0, fixed = true) "Count of trigger events";
  discrete Modelica.Units.SI.Time t "Time instant of trigger events";
  Real x "Integrator state";
  discrete Real y_last "Last sampled mean value";
initial equation
  x = x0;
  t = time;
  y_last = y0;
equation
  //continuous integrator starts with first trigger event
  der(x) = if k < 1 then 0 else u;
  //works the same with internal sampleTrigger or external trigger
  when sampleTrigger then
    k = pre(k) + 1;
    t = time;
    //frist output after first period, i.e. with second trigger event
    if pre(k) < 1 then
      y_last = pre(y_last);
    else
      y_last = if not yGreaterOrEqualZero then pre(x)/(t - pre(t)) else max(0.0, pre(x)/(t - pre(t)));
    end if;
    reinit(x, 0);
  end when;
  y = y_last;
  annotation (
    Documentation(info = "<html>
<p>
This block calculates the mean of the input signal u over the given period 1/f:
</p>
<blockquote><pre>
1 T
- &int; u(t) dt
T 0
</pre></blockquote>
<p>
Note: The output is updated after each period defined by 1/f.
</p>

<p>
If parameter <strong>yGreaterOrEqualZero</strong> in the Advanced tab is <strong>true</strong> (default = <strong>false</strong>),
then the modeller provides the information that the mean of the input signal is guaranteed
to be &ge; 0 for the exact solution. However, due to inaccuracies in the numerical integration scheme,
the output might be slightly negative. If this parameter is set to true, then the output is
explicitly set to 0.0, if the mean value results in a negative value.
</p>
</html>"),
    Icon(graphics={  Text(extent = {{-80, 60}, {80, 20}}, textString = "mean")}));
end Mean;
