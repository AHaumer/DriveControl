within DriveControl.BaseClasses;
partial model PartialInverter "Base inverter parts"
  SI.Voltage v1=0 "Battery voltage";
  SI.Current i1=0 "Battery current";
  SI.Voltage v2=0 "Motor voltage";
  SI.Current i2=0 "Motor current";
  Modelica.Blocks.Interfaces.RealInput VARef annotation (
    Placement(transformation(extent = {{-20, -20}, {20, 20}}, rotation = 90, origin = {0, -120})));
  Modelica.Blocks.Interfaces.RealOutput IAAct annotation (
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 90, origin = {60, -110})));
  Modelica.Electrical.Analog.Interfaces.NegativePin nMot annotation (
    Placement(transformation(extent = {{90, -50}, {110, -70}})));
  Modelica.Electrical.Analog.Interfaces.PositivePin pMot annotation (
    Placement(transformation(extent = {{110, 50}, {90, 70}})));
  Modelica.Electrical.Analog.Sensors.MultiSensor multiSensorMot annotation (
    Placement(transformation(extent = {{60, 50}, {80, 70}})));
  Modelica.Electrical.Analog.Interfaces.PositivePin pBat annotation (
    Placement(transformation(extent = {{-110, 50}, {-90, 70}})));
  Modelica.Electrical.Analog.Interfaces.NegativePin nBat annotation (
    Placement(transformation(extent = {{-90, -50}, {-110, -70}})));
  Modelica.Electrical.Analog.Sensors.MultiSensor multiSensorBat annotation (
    Placement(transformation(extent = {{-80, 50}, {-60, 70}})));
  Modelica.Blocks.Interfaces.RealOutput VBAct annotation (
    Placement(transformation(extent = {{10, -10}, {-10, 10}}, rotation = 90, origin = {-60, -110})));
equation
  connect(multiSensorMot.nc, pMot) annotation (
    Line(points = {{80, 60}, {100, 60}}, color = {0, 0, 255}));
  connect(multiSensorMot.pc, multiSensorMot.pv) annotation (
    Line(points = {{60, 60}, {60, 70}, {70, 70}}, color = {0, 0, 255}));
  connect(pBat, multiSensorBat.pc) annotation (
    Line(points = {{-100, 60}, {-80, 60}}, color = {0, 0, 255}));
  connect(multiSensorBat.pc, multiSensorBat.pv) annotation (
    Line(points = {{-80, 60}, {-80, 70}, {-70, 70}}, color = {0, 0, 255}));
  connect(multiSensorBat.nv, nBat) annotation (
    Line(points = {{-70, 50}, {-70, -60}, {-100, -60}}, color = {0, 0, 255}));
  connect(multiSensorMot.nv, nMot) annotation (
    Line(points = {{70, 50}, {70, -60}, {100, -60}}, color = {0, 0, 255}));
  annotation (
    Icon(graphics={  Line(points = {{-100, -100}, {100, 100}}, color = {0, 0, 127}), Rectangle(extent = {{-40, 40}, {40, -40}}, lineColor = {255, 255, 255}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid), Line(points = {{-40, 0}, {-28, 0}}, color = {0, 0, 255}), Line(points = {{-28, 20}, {-28, -20}}, color = {0, 0, 255}), Line(points = {{-20, 20}, {-20, -20}}, color = {0, 0, 255}), Line(points = {{-20, 4}, {0, 24}, {0, 40}}, color = {0, 0, 255}), Line(points = {{0, -24}, {10, -24}, {10, 24}, {0, 24}}, color = {0, 0, 255}), Line(points = {{0, 8}, {20, 8}}, color = {0, 0, 255}), Line(points = {{10, 8}, {0, -8}, {20, -8}, {10, 8}}, color = {0, 0, 255}), Line(points = {{-4, -20}, {-10, -8}, {-16, -14}, {-4, -20}}, color = {0, 0, 255}), Line(points = {{-20, -4}, {0, -24}, {0, -40}}, color = {0, 0, 255})}));
end PartialInverter;
