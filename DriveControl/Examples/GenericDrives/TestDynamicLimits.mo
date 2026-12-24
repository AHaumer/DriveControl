within DriveControl.Examples.GenericDrives;
model TestDynamicLimits "Test the speed controlled GenericDrive"
  extends Modelica.Icons.Example;
  parameter DriveControl.DataRecords.GenericDriveData driveData(Jr=0.01, JL=
        0.01)
    annotation (Placement(transformation(extent={{-10,60},{10,80}})));
  DriveControl.Machines.GenericDrive drive(
    driveData=driveData,
    useSupport=false,
    phi(fixed=true),
    w(fixed=true))
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Mechanics.Rotational.Components.Inertia loadInertia(J=driveData.JL)
    annotation (Placement(transformation(extent={{50,-10},{70,10}})));
  Modelica.Blocks.Sources.Pulse wRef(
    amplitude=1.5*driveData.wBase,
    period=1,
    nperiod=1,                                             startTime=0.1)
    annotation (Placement(transformation(extent={{-60,20},{-40,40}})));
  Blocks.GenericSpeedController speedController(driveData=driveData, initType=
        Modelica.Blocks.Types.Init.InitialOutput)
    annotation (Placement(transformation(extent={{-30,20},{-10,40}})));
  Modelica.Electrical.Machines.Utilities.Coupling
                      coupling
    annotation (Placement(transformation(extent={{20,-10},{40,10}})));
equation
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
  annotation (
    experiment(
      StopTime=1.0,
      Interval=0.0001,
      Tolerance=1e-06),
    Documentation(info="<html>
<p>
The drive has an unrealistic small inertia and is loaded with a small load inertia but no load torque.
The speed controller is commanded to reach 1.5-times base speed, thus going to the field weakening region, 
then down to stand-still. Therefore the limits of the speed controller's output change dynamically rather fast.
This is used to check whether the anti-windup measures work as expected.
</p>
</html>"));
end TestDynamicLimits;
