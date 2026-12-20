within DriveControl.Examples.GenericDrives;
model TorqueControlled "Test the torque controlled GenericDrive"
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
  Modelica.Mechanics.Rotational.Sources.QuadraticSpeedDependentTorque loadTorque(
    tau_nominal=-driveData.tauNom,
    TorqueDirection=false,
    w_nominal=driveData.wNom)
    annotation (Placement(transformation(extent={{100,-10},{80,10}})));
  Modelica.Blocks.Sources.Step tauRef(height=driveData.tauNom, startTime=0.1)
    annotation (Placement(transformation(extent={{-60,20},{-40,40}})));
  Modelica.Electrical.Machines.Utilities.Coupling
                      coupling
    annotation (Placement(transformation(extent={{20,-10},{40,10}})));
equation
  connect(loadTorque.flange, loadInertia.flange_b)
    annotation (Line(points={{80,0},{70,0}}, color={0,0,0}));
  connect(drive.flange, coupling.flange_a)
    annotation (Line(points={{10,0},{20,0}},   color={0,0,0}));
  connect(coupling.flange_b,loadInertia. flange_a)
    annotation (Line(points={{40,0},{50,0}}, color={0,0,0}));
  connect(tauRef.y, drive.tauRef)
    annotation (Line(points={{-39,30},{0,30},{0,12}}, color={0,0,127}));
  annotation (
    experiment(
      StopTime=1.0,
      Interval=0.0001,
      Tolerance=1e-06),
    Documentation(info="<html>
<p>
A Generic drive is commanded by a reference torque and accelerates from standstill his own inertia as well as the load's inerta 
until it reaches a balance between drive torque and quadratic speed dependent load torque.
</p>
</html>"));
end TorqueControlled;
