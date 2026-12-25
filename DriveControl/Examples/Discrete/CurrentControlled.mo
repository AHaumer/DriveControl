within DriveControl.Examples.Discrete;
model CurrentControlled "Current controlled DCPM"
  extends Modelica.Icons.Example;
  import Modelica.Constants.pi;
  parameter DriveControl.DataRecords.UniteMY1020GD driveData
    annotation (Placement(transformation(extent={{20,-40},{40,-20}})));
  DriveControl.PowerElectronics.SwitchingInverter inverter(fSw=driveData.fSw,
      VBat=driveData.VBat) annotation (Placement(transformation(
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
  Modelica.Mechanics.Rotational.Sources.LinearSpeedDependentTorque loadTorque(
    tau_nominal = -driveData.tauNominal,
    TorqueDirection = false,
    w_nominal = driveData.wNominal) annotation (
    Placement(transformation(extent = {{100, -10}, {80, 10}})));
  Blocks.Discrete.LimitedPI currentController(
    samplePeriod=driveData.TS,
    startTime=0.001*driveData.TS,
    kp=driveData.kpI,
    Ti=driveData.TiI,
    feedForward=DriveControl.Types.FeedForward.Constant,
    limitation=DriveControl.Types.Limitation.Symmetric,
    kComp=driveData.kPhi,
    yMax=driveData.VBat,
    initType=Modelica.Blocks.Types.Init.InitialOutput)
    annotation (Placement(transformation(extent={{-20,20},{0,40}})));
  Modelica.Blocks.Sources.Step refTorque(height = driveData.tauNominal, offset = 0, startTime = 0.1) annotation (
    Placement(transformation(extent = {{-80, 20}, {-60, 40}})));
  Modelica.Electrical.Analog.Basic.Ground ground annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {10, 50})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage constantVoltage(V = driveData.VBat) annotation (
    Placement(transformation(extent = {{40, 50}, {20, 70}})));
  Modelica.Blocks.Math.Gain tau2i(k = 1/driveData.kPhi) annotation (
    Placement(transformation(extent = {{-50, 20}, {-30, 40}})));
equation
  connect(loadTorque.flange, loadInertia.flange_b) annotation (
    Line(points = {{80, 0}, {70, 0}}, color = {0, 0, 0}));
  connect(dcpm.w, currentController.compensation) annotation (
    Line(points = {{19, 0}, {-10, 0}, {-10, 18}}, color = {0, 0, 127}));
  connect(currentController.y, inverter.VARef) annotation (
    Line(points = {{1, 30}, {18, 30}}, color = {0, 0, 127}));
  connect(inverter.IAAct, currentController.u_m) annotation (
    Line(points = {{19, 24}, {10, 24}, {10, 10}, {-16, 10}, {-16, 18}}, color = {0, 0, 127}));
  connect(inverter.nMot, dcpm.pin_n) annotation (
    Line(points = {{24, 20}, {24, 18}, {24, 18}, {24, 10}}, color = {0, 0, 255}));
  connect(inverter.pMot, dcpm.pin_p) annotation (
    Line(points = {{36, 20}, {36, 20}, {36, 10}}, color = {0, 0, 255}));
  connect(ground.p, inverter.nBat) annotation (
    Line(points = {{20, 50}, {24, 50}, {24, 40}}, color = {0, 0, 255}));
  connect(constantVoltage.n, ground.p) annotation (
    Line(points = {{20, 60}, {20, 50}}, color = {0, 0, 255}));
  connect(constantVoltage.p, inverter.pBat) annotation (
    Line(points = {{40, 60}, {40, 50}, {36, 50}, {36, 40}}, color = {0, 0, 255}));
  connect(dcpm.flange, loadInertia.flange_a) annotation (
    Line(points = {{40, 0}, {50, 0}}, color = {0, 0, 0}));
  connect(inverter.VBAct, currentController.y_Max) annotation (
    Line(points = {{19, 36}, {2, 36}}, color = {0, 0, 127}));
  connect(refTorque.y, tau2i.u) annotation (
    Line(points = {{-59, 30}, {-52, 30}}, color = {0, 0, 127}));
  connect(tau2i.y, currentController.u) annotation (
    Line(points = {{-29, 30}, {-22, 30}}, color = {0, 0, 127}));
  annotation (
    experiment(Interval = 0.0001, Tolerance = 1e-6, StartTime = 0, StopTime = 1),
    Documentation(info = "<html>
<p>
The machine is fed by an inverter which is in turn fed from a battery (constants voltage).
The machine is mechanically coupled with a load inertia and a linearly speed dependent load torque. 
The inverter is commaned by the output of the current controller. 
This results in a neglectable overshot and a constant current. 
The drive accelerates until an equilibrium between motor torque and load torque is reached.
</p>
</html>"));
end CurrentControlled;
