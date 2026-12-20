within DriveControl.Examples.GenericDrives;
model SpeedControlled "Test the speed controlled GenericDrive"
  extends Modelica.Icons.Example;
  parameter DriveControl.DataRecords.GenericDriveData driveData
    annotation (Placement(transformation(extent={{-10,60},{10,80}})));
  DriveControl.Machines.GenericDrive drive(
    driveData=driveData,
    useSupport=false,
    phi(fixed=true),
    w(fixed=true))
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Mechanics.Rotational.Components.Inertia loadInertia(J=driveData.JL)
    annotation (Placement(transformation(extent={{50,-10},{70,10}})));
  Modelica.Mechanics.Rotational.Sources.TorqueStep loadTorque(
    stepTorque=driveData.tauNom,
    offsetTorque=0,
    startTime=0.75)
    annotation (Placement(transformation(extent={{100,-10},{80,10}})));
  Modelica.Blocks.Sources.Step wRef(height=driveData.wNom, startTime=0.1)
    annotation (Placement(transformation(extent={{-60,20},{-40,40}})));
  Blocks.GenericSpeedController speedController(driveData=driveData, initType=
        Modelica.Blocks.Types.Init.InitialOutput)
    annotation (Placement(transformation(extent={{-30,20},{-10,40}})));
  Modelica.Electrical.Machines.Utilities.Coupling
                      coupling
    annotation (Placement(transformation(extent={{20,-10},{40,10}})));
equation
  connect(loadTorque.flange,loadInertia. flange_b)
    annotation (Line(points={{80,0},{70,0}}, color={0,0,0}));
  connect(speedController.y, drive.tauRef)
    annotation (Line(points={{-9,30},{0,30},{0,12}}, color={0,0,127}));
  connect(drive.w, speedController.u_m)
    annotation (Line(points={{-11,0},{-20,0},{-20,18}}, color={0,0,127}));
  connect(wRef.y, speedController.u)
    annotation (Line(points={{-39,30},{-32,30}}, color={0,0,127}));
  connect(drive.flange, coupling.flange_a)
    annotation (Line(points={{10,0},{20,0}},   color={0,0,0}));
  connect(coupling.flange_b,loadInertia. flange_a)
    annotation (Line(points={{40,0},{50,0}}, color={0,0,0}));
  annotation (preferredView="info",
    experiment(
      StopTime=1.0,
      Interval=0.0001,
      Tolerance=1e-06),
    Documentation(info="<html>
<p>
A Generic drive is commanded by a speed controller and accelerates from standstill his own inertia as well as the load's inerta to nominal speed. 
After that, a load torque step of nominal torque is applied. Have a look at the speed signal in detail: 
The speed controller recovers speed quickly to nominal speed.
</p>
<h4>Note</h4>
<p>
Be careful when defining the sign of the torque parameter for mechanical rotational sources:
</p>
<p>
Sources independent of angular velocity: ConstantTorque, TorqueStep<br>
<code>
tau = tau_parameter;<br>
tau = -flange.tau;<br>
p   = flange.tau*w; //positive means power consumption
</code><br>
<code>tau_parameter&gt;0</code> and <code>w&gt;0</code> leads to power delivery.<br>
<code>tau_parameter&gt;0</code> and <code>w&lt;0</code> leads to power consumption.<br>
</p>
<p>
Sources dependent on angular velocity: InverseSpeedDependentTorque, LinearSpeedDependentTorque, QuadraticSpeedDependentTorque, SignTorque<br>
For <code>w_parameter&gt;0</code> (if present) and <code>TorqueDirection=false</code>:<br>
<code>
tau = tau_parameter<b>*sign(w)</b>*<i>f</i>(|w|);<br>
tau = -flange.tau;<br>
p   = flange.tau*w; // positive means power consumption
</code><br>
<code>tau_parameter&gt;0</code> and <code>w&gt;0</code> leads to power delivery.<br>
<code>tau_parameter&gt;0</code> and <code>w&lt;0</code> leads to power consumption.<br>
</p>
<h4>Rules of signs</h4>
<p>
Positive direction of rotation = clockwise looking from inside of the machine to outside / to the shaft end.<br>
For electric machines, turning right means counter-clockwise rotation looking from outside to the machine's shaft end.</br>
Looking at the coupling: If the machine turns right, the load has to turn left.<br>
Torque is counted positive if it accelerates a device (e.g. an inertia) in positive direction (it acts \"into\" the device).<br>
If the machine turns right and it's shaft torque accelerates the load, 
the machine's torque is counted negative in the machine's shaft connector.<br>
If the load shall brake the machine, it's torque has to be &gt; 0. 
The load is turning left (due to the coupling), the mechanical power = torque * angular velocity is &lt; 0 (consumed).<br>
In Modelica the passive sign convention is used.
</p>
</html>"));
end SpeedControlled;
