within DriveControl.Blocks.Continuous;
block Integrator
  "Output the integral of the input signal with optional hold"
  import Modelica.Blocks.Types.Init;
  parameter Modelica.Units.SI.Time Ti=1 "Integral time constant";
  parameter Boolean use_hold = true "= true, if hold port enabled"
    annotation(Evaluate=true);
  parameter Init initType=Init.InitialState
    "Type of initialization (1: no init, 2: steady state, 3,4: initial output)" annotation(Evaluate=true,
      Dialog(group="Initialization"));
  parameter Real y_start=0 "Initial or guess value of output (= state)"
    annotation (Dialog(group="Initialization"));
  extends Modelica.Blocks.Interfaces.SISO;
  Modelica.Blocks.Interfaces.BooleanInput hold if use_hold
    "Optional connector of hold signal" annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        rotation=90,
        origin={60,-120})));
protected
  Modelica.Blocks.Interfaces.BooleanOutput local_hold annotation(HideResult=true);
initial equation
  if initType == Init.SteadyState then
     der(y) = 0;
  elseif initType == Init.InitialState or
         initType == Init.InitialOutput then
    y = y_start;
  end if;
equation
  if use_hold then
    connect(hold, local_hold);
  else
    local_hold = false;
  end if;
  der(y) = if local_hold then 0 else u/Ti;
  annotation (
    Documentation(info="<html>
<p>
This blocks computes output <strong>y</strong> as
<em>integral</em> of the input <strong>u</strong> multiplied with
the gain <em>k</em>:
</p>
<blockquote><pre>
    k
y = - u
    s
</pre></blockquote>

<p>
It might be difficult to initialize the integrator in steady state.
This is discussed in the description of package
<a href=\"modelica://Modelica.Blocks.Continuous#info\">Continuous</a>.
</p>

<p>
If the <em>hold</em> port is enabled, then the output input to the integrator is set to 0.
</p>
</html>"),
         Icon(coordinateSystem(
          preserveAspectRatio=true,
          extent={{-100.0,-100.0},{100.0,100.0}}),
        graphics={
          Line(
            points={{-80.0,78.0},{-80.0,-90.0}},
            color={192,192,192}),
          Polygon(
            lineColor={192,192,192},
            fillColor={192,192,192},
            fillPattern=FillPattern.Solid,
            points={{-80.0,90.0},{-88.0,68.0},{-72.0,68.0},{-80.0,90.0}}),
          Line(
            points={{-90.0,-80.0},{82.0,-80.0}},
            color={192,192,192}),
          Polygon(
            lineColor={192,192,192},
            fillColor={192,192,192},
            fillPattern=FillPattern.Solid,
            points={{90.0,-80.0},{68.0,-72.0},{68.0,-88.0},{90.0,-80.0}}),
          Text(
            textColor={192,192,192},
            extent={{0.0,-70.0},{60.0,-10.0}},
            textString="I"),
          Text(
            extent={{-140,-140},{60,-100}},
          textString="Ti=%Ti",
          textColor={0,0,0}),
          Line(
            points={{-80,-80},{80,80}},
            color={0,0,127}),
          Line(
            visible=use_hold,
            points={{60,-100},{60,-80}},
            color={255,0,255},
            pattern=LinePattern.Dot),
          Text(
            visible=use_hold,
            extent={{-22,-76},{100,-100}},
          textString="hold",
          textColor={0,0,0})}));
end Integrator;
