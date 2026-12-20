within DriveControl.Examples.Continuous;
model VoltageSupplied "Voltage supplied DCPM"
  extends Modelica.Icons.Example;
  parameter DriveControl.DataRecords.UniteMY1020GD driveData
    annotation (Placement(transformation(extent={{20,-40},{40,-20}})));
  DriveControl.PowerElectronics.AveragingInverter inverter(Td=driveData.Td)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={30,30})));
  DriveControl.Machines.Dcpm dcpm(
    driveData=driveData,
    iA(fixed=true),
    w(fixed=true),
    pos(fixed=true))
    annotation (Placement(transformation(extent={{20,-10},{40,10}})));
  Modelica.Mechanics.Rotational.Components.Inertia loadInertia(J = driveData.JL) annotation (
    Placement(transformation(extent = {{50, -10}, {70, 10}})));
  Modelica.Electrical.Analog.Basic.Ground ground annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {10, 50})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage constantVoltage(V = driveData.VBat) annotation (
    Placement(transformation(extent = {{40, 50}, {20, 70}})));
  Modelica.Blocks.Sources.Step refVoltage(height = driveData.VANominal, offset = 0, startTime = 0.1) annotation (
    Placement(transformation(extent = {{-20, 20}, {0, 40}})));
  Modelica.Mechanics.Rotational.Sources.LinearSpeedDependentTorque loadTorque(
    tau_nominal=-driveData.tauNominal,                                                                             TorqueDirection = false, w_nominal = driveData.wNominal) annotation (
    Placement(transformation(extent = {{100, -10}, {80, 10}})));
equation
  connect(inverter.nMot, dcpm.pin_n) annotation (
    Line(points = {{24, 20}, {24, 18}, {24, 18}, {24, 10}}, color = {0, 0, 255}));
  connect(inverter.pMot, dcpm.pin_p) annotation (
    Line(points = {{36, 20}, {36, 10}}, color = {0, 0, 255}));
  connect(ground.p, inverter.nBat) annotation (
    Line(points = {{20, 50}, {24, 50}, {24, 40}}, color = {0, 0, 255}));
  connect(constantVoltage.n, ground.p) annotation (
    Line(points = {{20, 60}, {20, 50}}, color = {0, 0, 255}));
  connect(constantVoltage.p, inverter.pBat) annotation (
    Line(points = {{40, 60}, {40, 50}, {36, 50}, {36, 40}}, color = {0, 0, 255}));
  connect(dcpm.flange, loadInertia.flange_a) annotation (
    Line(points = {{40, 0}, {50, 0}}, color = {0, 0, 0}));
  connect(loadInertia.flange_b, loadTorque.flange) annotation (
    Line(points = {{70, 0}, {80, 0}}, color = {0, 0, 0}));
  connect(refVoltage.y, inverter.VARef) annotation (
    Line(points = {{1, 30}, {18, 30}}, color = {0, 0, 127}));
  annotation (
    experiment(StartTime = 0, StopTime = 1, Interval = 0.0001, Tolerance = 1e-6),
    Documentation(info = "<html>
<p>
The machine is fed by an inverter which is in turn fed from a battery (constants voltage).
The machine is mechanically coupled with a load inertia and a linearly speed dependent load torque. 
The inverter is commaned by a refercne voltage step. 
Of course, this results in a high current peak at the beginning which is not desired.
The drive accelerates until an equilibrium between motor torque and load torque is reached.
</p>
</html>"));
end VoltageSupplied;
