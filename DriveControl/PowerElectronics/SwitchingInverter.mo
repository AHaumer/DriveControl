within DriveControl.PowerElectronics;
model SwitchingInverter "Inverter with switching PE"
  extends Modelica.Blocks.Icons.DiscreteBlock;
  extends BaseClasses.PartialInverter(
    v1 = meanV1.y,
    i1 = meanI1.y,
    v2 = meanV2.y,
    i2 = samplerI2.y);
  parameter SI.Frequency fSw = 2e3 "Switching frequency";
  parameter SI.Time TS=1/fSw "Switching/Sampling period"
    annotation(Dialog(enable=false));
  parameter SI.Time startTime = 0 "Start time";
  parameter SI.Voltage VBat "Nominal battery voltage";
  HBridge hBridge annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}})));
  Blocks.Discrete.Pwm pwm(fSw=fSw, startTime=startTime) annotation (Placement(
        transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={0,-40})));
  Blocks.Discrete.Mean meanI1(samplePeriod=TS, startTime=startTime) annotation
    (Placement(transformation(
        extent={{-10,10},{10,-10}},
        rotation=270,
        origin={-90,0})));
  Blocks.Discrete.Mean meanV1(
    samplePeriod=TS,
    startTime=startTime,
    y0=VBat) annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-50,0})));
  Modelica.Blocks.Discrete.Sampler samplerI2(samplePeriod=TS,      startTime = startTime) annotation (
    Placement(transformation(extent = {{-10, 10}, {10, -10}}, rotation = 270, origin = {50, 0})));
  Blocks.Discrete.Mean meanV2(samplePeriod=TS, startTime=startTime) annotation
    (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={90,0})));
equation
  connect(hBridge.dc_p2, multiSensorMot.pc) annotation (
    Line(points = {{10, 6}, {30, 6}, {30, 60}, {60, 60}}, color = {0, 0, 255}));
  connect(hBridge.dc_n2, nMot) annotation (
    Line(points = {{10, -6}, {30, -6}, {30, -60}, {100, -60}}, color = {0, 0, 255}));
  connect(nBat, hBridge.dc_n1) annotation (
    Line(points = {{-100, -60}, {-30, -60}, {-30, -6}, {-10, -6}}, color = {0, 0, 255}));
  connect(multiSensorBat.nc, hBridge.dc_p1) annotation (
    Line(points = {{-60, 60}, {-30, 60}, {-30, 6}, {-10, 6}}, color = {0, 0, 255}));
  connect(pwm.vRef, VARef) annotation (
    Line(points={{0,-52},{0,-120}},      color = {0, 0, 127}));
  connect(hBridge.fire_p, pwm.fireL) annotation (
    Line(points={{-6,-12},{-6,-29}},      color = {255, 0, 255}));
  connect(hBridge.fire_n, pwm.fireR) annotation (
    Line(points={{6,-12},{6,-29}},      color = {255, 0, 255}));
  connect(multiSensorBat.v, meanV1.u) annotation (
    Line(points={{-64,49},{-64,40},{-50,40},{-50,12}},          color = {0, 0, 127}));
  connect(meanV1.y, VBAct) annotation (
    Line(points={{-50,-11},{-50,-70},{-60,-70},{-60,-110}},          color = {0, 0, 127}));
  connect(multiSensorMot.v, meanV2.u) annotation (
    Line(points = {{76, 49}, {76, 40}, {90, 40}, {90, 12}}, color = {0, 0, 127}));
  connect(multiSensorMot.i, samplerI2.u) annotation (
    Line(points = {{64, 49}, {64, 40}, {50, 40}, {50, 12}}, color = {0, 0, 127}));
  connect(samplerI2.y, IAAct) annotation (
    Line(points = {{50, -11}, {50, -20}, {60, -20}, {60, -110}}, color = {0, 0, 127}));
  connect(meanV1.y, pwm.vMax) annotation (
    Line(points={{-50,-11},{-50,-70},{-6,-70},{-6,-52}},          color = {0, 0, 127}));
  connect(multiSensorBat.i, meanI1.u) annotation (
    Line(points = {{-76, 49}, {-76, 40}, {-90, 40}, {-90, 12}}, color = {0, 0, 127}));
  annotation (
    defaultComponentName = "inverter",
    Icon(graphics={  Line(points = {{-100, -100}, {100, 100}}, color = {0, 0, 127}), Rectangle(extent = {{-40, 40}, {40, -40}}, lineColor = {223, 211, 169}, fillColor = {223, 211, 169}, fillPattern = FillPattern.Solid), Line(points = {{-40, 0}, {-28, 0}}, color = {217, 67, 180}), Line(points = {{-28, 20}, {-28, -20}}, color = {217, 67, 180}), Line(points = {{-20, 20}, {-20, -20}}, color = {217, 67, 180}), Line(points = {{-20, 4}, {0, 24}, {0, 40}}, color = {217, 67, 180}), Line(points = {{0, -24}, {10, -24}, {10, 24}, {0, 24}}, color = {217, 67, 180}), Line(points = {{0, 8}, {20, 8}}, color = {217, 67, 180}), Line(points = {{10, 8}, {0, -8}, {20, -8}, {10, 8}}, color = {217, 67, 180}), Line(points = {{-4, -20}, {-10, -8}, {-16, -14}, {-4, -20}}, color = {217, 67, 180}), Line(points = {{-20, -4}, {0, -24}, {0, -40}}, color = {217, 67, 180})}));
end SwitchingInverter;
