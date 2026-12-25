within DriveControl.PowerElectronics;
model HBridge "Model of a H-bridge"
  extends Modelica.Electrical.PowerConverters.Icons.Converter;
  extends Modelica.Electrical.PowerConverters.Interfaces.DCDC.DCtwoPin1;
  extends Modelica.Electrical.PowerConverters.Interfaces.DCDC.DCtwoPin2;
  parameter SI.Resistance RonTransistor = 1e-05 "Transistor closed resistance" annotation (
    Dialog(tab = "Semiconductors"));
  parameter SI.Conductance GoffTransistor = 1e-05 "Transistor opened conductance" annotation (
    Dialog(tab = "Semiconductors"));
  parameter SI.Voltage VkneeTransistor = 0 "Transistor threshold voltage" annotation (
    Dialog(tab = "Semiconductors"));
  parameter SI.Resistance RonDiode = 1e-05 "Diode closed resistance" annotation (
    Dialog(tab = "Semiconductors"));
  parameter SI.Conductance GoffDiode = 1e-05 "Diode opened conductance" annotation (
    Dialog(tab = "Semiconductors"));
  parameter SI.Voltage VkneeDiode = 0 "Diode threshold voltage" annotation (
    Dialog(tab = "Semiconductors"));
  Modelica.Blocks.Interfaces.BooleanInput fire_p "Firing signal of positive potential transistor" annotation (
    Placement(transformation(extent = {{-20, -20}, {20, 20}}, rotation = 90, origin = {-60, -120})));
  Modelica.Blocks.Interfaces.BooleanInput fire_n "Firing signal of negative potential transistor" annotation (
    Placement(transformation(extent = {{-20, -20}, {20, 20}}, rotation = 90, origin = {60, -120})));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor transistorHS_p(
    final Ron = RonTransistor,
    final Goff = GoffTransistor,
    final Vknee = VkneeTransistor,
    final useHeatPort = false) annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {-60, 30})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diodeHS_p(
    final Ron = RonDiode,
    final Goff = GoffDiode,
    final Vknee = VkneeDiode,
    final useHeatPort = false) annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 90, origin = {-80, 30})));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor transistorLS_p(
    final Ron = RonTransistor,
    final Goff = GoffTransistor, final Vknee = VkneeTransistor,
    final useHeatPort = false) annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {-60, -30})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diodeLS_p(final Ron = RonDiode,
    final Goff = GoffDiode, final Vknee = VkneeDiode, final useHeatPort = false) annotation (
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 90, origin = {-80, -30})));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor transistorHS_n(
    final Ron = RonTransistor,
    final Goff = GoffTransistor,
    final Vknee = VkneeTransistor,
    final useHeatPort = false) annotation (
    Placement(transformation(extent = {{-10, 10}, {10, -10}}, rotation = 270, origin = {60, 30})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diodeHS_n(
    final Ron = RonDiode,
    final Goff = GoffDiode,
    final Vknee = VkneeDiode,
    final useHeatPort = false) annotation (
    Placement(transformation(extent = {{-10, 10}, {10, -10}}, rotation = 90, origin = {80, 30})));
  Modelica.Electrical.Analog.Ideal.IdealGTOThyristor transistorLS_n(
    final Ron = RonTransistor,
    final Goff = GoffTransistor,
    final Vknee = VkneeTransistor,
    final useHeatPort = false) annotation (
    Placement(transformation(extent = {{-10, 10}, {10, -10}}, rotation = 270, origin = {60, -30})));
  Modelica.Electrical.Analog.Ideal.IdealDiode diodeLS_n(
    final Ron = RonDiode,
    final Goff = GoffDiode,
    final Vknee = VkneeDiode,
    final useHeatPort = false) annotation (
    Placement(transformation(extent = {{-10, 10}, {10, -10}}, rotation = 90, origin = {80, -30})));
  Modelica.Blocks.Logical.Not not_p annotation (
    Placement(transformation(extent = {{-20, -50}, {-40, -30}})));
  Modelica.Blocks.Logical.Not not_n annotation (
    Placement(transformation(extent = {{20, -50}, {40, -30}})));
equation
  connect(transistorHS_p.p, diodeHS_p.n) annotation (
    Line(points = {{-60, 40}, {-80, 40}}, color = {0, 0, 255}));
  connect(transistorHS_n.p, diodeHS_n.n) annotation (
    Line(points = {{60, 40}, {80, 40}}, color = {0, 0, 255}));
  connect(transistorLS_n.n, diodeLS_n.p) annotation (
    Line(points = {{60, -40}, {80, -40}}, color = {0, 0, 255}));
  connect(transistorLS_n.p, diodeLS_n.n) annotation (
    Line(points = {{60, -20}, {80, -20}}, color = {0, 0, 255}));
  connect(transistorHS_n.n, diodeHS_n.p) annotation (
    Line(points = {{60, 20}, {80, 20}}, color = {0, 0, 255}));
  connect(transistorLS_p.n, diodeLS_p.p) annotation (
    Line(points = {{-60, -40}, {-80, -40}}, color = {0, 0, 255}));
  connect(transistorLS_p.p, diodeLS_p.n) annotation (
    Line(points = {{-60, -20}, {-80, -20}}, color = {0, 0, 255}));
  connect(transistorHS_p.n, diodeHS_p.p) annotation (
    Line(points = {{-60, 20}, {-80, 20}}, color = {0, 0, 255}));
  connect(transistorHS_p.n, transistorLS_p.p) annotation (
    Line(points = {{-60, 20}, {-60, -20}}, color = {0, 0, 255}));
  connect(dc_p1, transistorHS_p.p) annotation (
    Line(points = {{-100, 60}, {-60, 60}, {-60, 40}}, color = {0, 0, 255}));
  connect(dc_n1, transistorLS_p.n) annotation (
    Line(points = {{-100, -60}, {-60, -60}, {-60, -40}}, color = {0, 0, 255}));
  connect(dc_n1, transistorLS_n.n) annotation (
    Line(points = {{-100, -60}, {60, -60}, {60, -40}}, color = {0, 0, 255}));
  connect(dc_p1, transistorHS_n.p) annotation (
    Line(points = {{-100, 60}, {60, 60}, {60, 40}}, color = {0, 0, 255}));
  connect(transistorHS_p.n, dc_p2) annotation (
    Line(points = {{-60, 20}, {-60, 10}, {100, 10}, {100, 60}}, color = {0, 0, 255}));
  connect(transistorLS_n.p, dc_n2) annotation (
    Line(points = {{60, -20}, {60, -10}, {100, -10}, {100, -60}}, color = {0, 0, 255}));
  connect(transistorHS_n.n, transistorLS_n.p) annotation (
    Line(points = {{60, 20}, {60, -20}}, color = {0, 0, 255}));
  connect(fire_p, not_p.u) annotation (
    Line(points = {{-60, -120}, {-60, -80}, {-10, -80}, {-10, -40}, {-18, -40}}, color = {255, 0, 255}));
  connect(fire_n, not_n.u) annotation (
    Line(points = {{60, -120}, {60, -80}, {10, -80}, {10, -40}, {18, -40}}, color = {255, 0, 255}));
  connect(transistorHS_p.heatPort, diodeHS_p.heatPort) annotation (
    Line(points = {{-70, 30}, {-70, 30}}, color = {191, 0, 0}));
  connect(fire_p, transistorHS_p.fire) annotation (
    Line(points = {{-60, -120}, {-60, -80}, {-10, -80}, {-10, 20}, {-48, 20}}, color = {255, 0, 255}));
  connect(not_n.y, transistorLS_n.fire) annotation (
    Line(points = {{41, -40}, {48, -40}}, color = {255, 0, 255}));
  connect(not_p.y, transistorLS_p.fire) annotation (
    Line(points = {{-41, -40}, {-48, -40}}, color = {255, 0, 255}));
  connect(fire_n, transistorHS_n.fire) annotation (
    Line(points = {{60, -120}, {60, -80}, {10, -80}, {10, 20}, {48, 20}}, color = {255, 0, 255}));
  annotation (
    Icon(coordinateSystem(preserveAspectRatio = false), graphics={  Rectangle(extent = {{-40, 40}, {40, -40}}, lineColor = {255, 255, 255}, fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid, origin = {0, 0}, rotation = 90), Line(points = {{-40, 0}, {-28, 0}}, color = {255, 85, 170}), Line(points = {{-28, 20}, {-28, -20}}, color = {255, 85, 170}), Line(points = {{-20, 20}, {-20, -20}}, color = {255, 85, 170}), Line(points = {{-20, 4}, {0, 24}, {0, 40}}, color = {255, 85, 170}), Line(points = {{0, -24}, {10, -24}, {10, 24}, {0, 24}}, color = {255, 85, 170}), Line(points = {{0, 8}, {20, 8}}, color = {255, 85, 170}), Line(points = {{10, 8}, {0, -8}, {20, -8}, {10, 8}}, color = {255, 85, 170}), Line(points = {{-4, -20}, {-10, -8}, {-16, -14}, {-4, -20}}, color = {255, 85, 170}), Line(points = {{-20, -4}, {0, -24}, {0, -40}}, color = {255, 85, 170})}),
    Diagram(coordinateSystem(preserveAspectRatio = false)),
    Documentation(info = "<html>
</html>"));
end HBridge;
