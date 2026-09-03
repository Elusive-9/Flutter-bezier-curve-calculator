import 'package:flutter/material.dart';
import 'package:flex_color_picker/flex_color_picker.dart';

import 'package:flutter_bezier_curves/model/control_points.dart';
import 'package:flutter_bezier_curves/model/draw_curve.dart';
import 'package:flutter_bezier_curves/model/draw_grid.dart';
import 'package:flutter_bezier_curves/model/point_text_field.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double parameter = 0.6;
  List<ControlPoints> points = [];
  Color newPointColor = const Color(0x2AC8C8C8);

  final TextEditingController xController = TextEditingController();
  final TextEditingController yController = TextEditingController();

  @override
  void initState() {
    super.initState();
    points = ControlPoints.controlPointsArray;
  }

  @override
  void dispose() {
    xController.dispose();
    yController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            if (orientation == Orientation.landscape) {
              return Row(
                children: [
                  Expanded(
                    flex: 40,
                    child: Column(
                      children: [
                        Expanded(child: pointsMenuSide()),
                        parameterSlider(),
                      ],
                    ),
                  ),
        
                  Expanded(flex: 60, child: drawGraphic()),
                ],
              );
            }
        
            return Column(
              children: [
                Expanded(flex: 40, child: pointsMenuSide()),
        
                parameterSlider(),
        
                Expanded(flex: 60, child: drawGraphic()),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget drawGraphic() {
    return InteractiveViewer(
      constrained: false,
      minScale: 0.1,
      maxScale: 5.0,
      boundaryMargin: EdgeInsets.zero,
      child: SizedBox(
        width: DrawGrid.canvasSize,
        height: DrawGrid.canvasSize,
        child: ColoredBox(
          color: const Color.fromARGB(255, 30, 30, 30),
          child: Stack(
            children: [
              CustomPaint(
                size: const Size(DrawGrid.canvasSize, DrawGrid.canvasSize),
                painter: DrawGrid(),
              ),

              CustomPaint(
                size: const Size(DrawGrid.canvasSize, DrawGrid.canvasSize),
                painter: DrawCurve(parameter: parameter, points: points),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget parameterSlider() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0x241E1E1E),
        border: Border.all(color: const Color(0xFF3C3C3C), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            const Text(
              't',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'JetBrainsMono'),
            ),

            Expanded(
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: const Color(0xFF606060),
                  inactiveTrackColor: const Color(0x33202020),
                  thumbColor: const Color(0xFF606060),
                  overlayColor: const Color(0x33202020),
                  valueIndicatorColor: const Color(0xFF4A4A4A),
                  valueIndicatorTextStyle: const TextStyle(
                    fontSize: 0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'JetBrainsMono',
                  ),
                ),
                child: Slider(
                  value: parameter,
                  min: 0.0,
                  max: 1.0,
                  divisions: 10,
                  label: parameter.toStringAsFixed(1),
                  onChanged: (value) {
                    setState(() {
                      parameter = value;
                    });
                  },
                ),
              ),
            ),

            SizedBox(
              width: 45,
              child: Text(
                parameter.toStringAsFixed(1),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'JetBrainsMono',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget pointsMenuSide() {
    return Container(
      color: const Color(0x231E1E1E),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            color: const Color(0xEF1E1E1E),
            child: const Text(
              textAlign: TextAlign.center,
              'Контролни точки на полигона',
              style: TextStyle(
                color: Color(0xFFA0A0A0),
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'JetBrainsMono',
              ),
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 160,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                mainAxisExtent: 230,
              ),
              itemCount: points.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return addPointCard();
                }

                final pointIndex = index - 1;
                return pointCard(pointIndex);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget addPointCard() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(150),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF3C3C3C), width: 1),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'ДОБАВИ ТОЧКА',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF000000),
              fontWeight: FontWeight.bold,
              fontSize: 14,
              fontFamily: 'JetBrainsMono',
            ),
          ),

          const SizedBox(height: 16),

          addTextField(xController, 'x'),

          const SizedBox(height: 16),

          addTextField(yController, 'y'),

          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              colorPicker(newPointColor, (color) {
                newPointColor = color;
              }),

              const SizedBox(width: 10),

              GestureDetector(
                onTap: addPoint,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.grey.withAlpha(150),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF000000), width: 1),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.add,
                      size: 25,
                      color: Color(0xFFFFFFFF),
                      shadows: [
                        Shadow(
                          color: Color(0xFF000000),
                          blurRadius: 2,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget pointCard(int pointIndex) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: points[pointIndex].color.withAlpha(150),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF3C3C3C), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          RichText(
            text: TextSpan(
              style: const TextStyle(
                color: Color(0xFF000000),
                fontWeight: FontWeight.bold,
                fontSize: 26,
                fontFamily: 'JetBrainsMono'
              ),
              children: [
                const TextSpan(text: 'P'),
                WidgetSpan(
                  alignment: PlaceholderAlignment.bottom,
                  child: Text(
                    '$pointIndex',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'JetBrainsMono',
                    ),
                  ),
                ),
              ],
            ),
          ),

          PointTextField(
            hint: 'x(${points[pointIndex].posX})',
            color: const Color(0xFF000000),
            onChanged: (value) {
              setState(() {
                points[pointIndex].posX = value;
              });
            },
          ),

          const SizedBox(height: 5),

          PointTextField(
            hint: 'y(${points[pointIndex].posY})',
            color: const Color(0xFF000000),
            onChanged: (value) {
              setState(() {
                points[pointIndex].posY = value;
              });
            },
          ),

          const SizedBox(height: 5),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              colorPicker(points[pointIndex].color, (color) {
                points[pointIndex].color = color;
              }),

              const SizedBox(width: 10),

              GestureDetector(
                onTap: () {
                  removePoint(points[pointIndex]);
                },
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: points[pointIndex].color.withAlpha(100),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF000000), width: 1),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.remove,
                      size: 25,
                      color: Color(0xFFFFFFFF),
                      shadows: [
                        Shadow(
                          color: Color(0xFF000000),
                          blurRadius: 2,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget addTextField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      textAlign: TextAlign.center,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Color(0xFF000000),
          fontSize: 20,
          fontWeight: FontWeight.w600,
          fontFamily: 'JetBrainsMono',
        ),
        border: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF000000), width: 1),
        ),
        isDense: true,
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF000000), width: 1),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF000000), width: 1),
        ),
      ),
      style: TextStyle(fontFamily: 'JetBrainsMono'),
    );
  }

  Widget colorPicker(Color color, Function(Color) onColorChanged) {
    return GestureDetector(
      onTap: () async {
        Color? newColor = await showColorPickerDialog(context, color);

        // ignore: unnecessary_null_comparison
        if (newColor != null) {
          setState(() {
            onColorChanged(newColor);
          });
        }
      },
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF000000), width: 1),
        ),
      ),
    );
  }

  void addPoint() {
    double? x = double.tryParse(xController.text);
    double? y = double.tryParse(yController.text);

    if (x != null && y != null) {
      setState(() {
        ControlPoints.addPoint(x, y, newPointColor);
        points = ControlPoints.controlPointsArray;

        xController.clear();
        yController.clear();
      });
    }
  }

  void removePoint(ControlPoints point) {
    setState(() {
      ControlPoints.removePoint(point);
      points = ControlPoints.controlPointsArray;
    });
  }
}
