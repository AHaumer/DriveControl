within DriveControl.Examples.Discrete;
model PositionControlled "Position controlled DCPM"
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
  Modelica.Mechanics.Rotational.Sources.TorqueStep loadTorque(stepTorque = -driveData.tauNominal, offsetTorque = 0, startTime = 0.7) annotation (
    Placement(transformation(extent = {{100, -10}, {80, 10}})));
  DriveControl.Blocks.Discrete.LimitedPI currentController(
    samplePeriod=driveData.TS,
    startTime=0.001*driveData.TS,
    kp=driveData.kpI,
    Ti=driveData.TiI,
    feedForward=DriveControl.Types.FeedForward.Constant,
    kComp=driveData.kPhi,
    limitation=DriveControl.Types.Limitation.Symmetric,
    yMax=driveData.VBat,
    initType=Modelica.Blocks.Types.Init.InitialOutput)
    annotation (Placement(transformation(extent={{-20,20},{0,40}})));
  Modelica.Blocks.Math.Gain tau2i(k = 1/driveData.kPhi) annotation (
    Placement(transformation(extent = {{-50, 20}, {-30, 40}})));
  DriveControl.Blocks.Discrete.LimitedPI speedController(
    samplePeriod=driveData.TS,
    startTime=0.001*driveData.TS,
    kp=driveData.kpw,
    Ti=driveData.Tiw,
    yMax=driveData.tauMax,
    initType=Modelica.Blocks.Types.Init.InitialOutput)
    annotation (Placement(transformation(extent={{-80,20},{-60,40}})));
  DriveControl.Blocks.Discrete.SlewRateLimiter slewRateLimiter(
    samplePeriod=driveData.TS,
    startTime=0.001*driveData.TS,
    Rising=driveData.aMax,
    Falling=-driveData.aMax)
    annotation (Placement(transformation(extent={{-110,20},{-90,40}})));
  DriveControl.Blocks.Discrete.LimitedPI positionController(
    samplePeriod=driveData.TS,
    startTime=0.001*driveData.TS,
    kp=driveData.kpP,
    useI=false,
    feedForward=DriveControl.Types.FeedForward.Constant,
    kComp=driveData.kffP,
    yMax=driveData.wMax,
    initType=Modelica.Blocks.Types.Init.NoInit)
    annotation (Placement(transformation(extent={{-140,20},{-120,40}})));
  DriveControl.Blocks.KinematicP2P refPosition(
    yEnd=10*2*pi,
    vMax=driveData.wMax,
    aMax=driveData.aMax)
    annotation (Placement(transformation(extent={{-180,20},{-160,40}})));
  Modelica.Electrical.Analog.Basic.Ground ground annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {10, 50})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage constantVoltage(V = driveData.VBat) annotation (
    Placement(transformation(extent = {{40, 50}, {20, 70}})));
equation
  connect(loadTorque.flange, loadInertia.flange_b) annotation (
    Line(points = {{80, 0}, {70, 0}}, color = {0, 0, 0}));
  connect(dcpm.w, currentController.compensation) annotation (
    Line(points = {{19, 0}, {-10, 0}, {-10, 18}}, color = {0, 0, 127}));
  connect(tau2i.y, currentController.u) annotation (
    Line(points = {{-29, 30}, {-22, 30}}, color = {0, 0, 127}));
  connect(speedController.y, tau2i.u) annotation (
    Line(points = {{-59, 30}, {-52, 30}}, color = {0, 0, 127}));
  connect(dcpm.w, speedController.u_m) annotation (
    Line(points = {{19, 0}, {-76, 0}, {-76, 18}}, color = {0, 0, 127}));
  connect(slewRateLimiter.y, speedController.u) annotation (
    Line(points = {{-89, 30}, {-82, 30}}, color = {0, 0, 127}));
  connect(positionController.y, slewRateLimiter.u) annotation (
    Line(points = {{-119, 30}, {-112, 30}}, color = {0, 0, 127}));
  connect(dcpm.pos, positionController.u_m) annotation (
    Line(points = {{19, -6}, {-136, -6}, {-136, 18}}, color = {0, 0, 127}));
  connect(inverter.nMot, dcpm.pin_n) annotation (
    Line(points = {{24, 20}, {24, 18}, {24, 18}, {24, 10}}, color = {0, 0, 255}));
  connect(currentController.y, inverter.VARef) annotation (
    Line(points = {{1, 30}, {18, 30}}, color = {0, 0, 127}));
  connect(inverter.IAAct, currentController.u_m) annotation (
    Line(points = {{19, 24}, {8, 24}, {8, 10}, {-16, 10}, {-16, 18}}, color = {0, 0, 127}));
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
  connect(inverter.pMot, dcpm.pin_p)
    annotation (Line(points={{36,20},{36,10}}, color={0,0,255}));
  connect(refPosition.y, positionController.u)
    annotation (Line(points={{-159,30},{-142,30}}, color={0,0,127}));
  connect(refPosition.v, positionController.compensation) annotation (Line(
        points={{-159,24},{-150,24},{-150,10},{-130,10},{-130,18}}, color={0,0,
          127}));
  annotation (
    experiment(StartTime = 0, StopTime = 1, Interval = 0.0001, Tolerance = 1e-6),
    Diagram(coordinateSystem(extent = {{-180, -100}, {100, 100}})),
    Icon(coordinateSystem(extent = {{-100, -100}, {100, 100}})),
    Documentation(info = "<html>
<p>
The machine is fed by an inverter which is in turn fed from a battery (constants voltage).
The machine is mechanically coupled with a load inertia and a load torque step. 
The inverter is commaned by the output of the current controller. 
The reference current is commanded by the speed controller.
The reference speed is commanded by the positions controller.
The reference trajectory is given by a point-to-point source in an optimal way.
The drive accelerates until the desired position is reached and holds this position even when the load torque step is applied.
</p>
</html>"));
end PositionControlled;
