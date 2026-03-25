import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:math' as math;
import 'dart:ui' as ui;

void main() {
  runApp(const CotizadorApp());
}

class CotizadorApp extends StatelessWidget {
  const CotizadorApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cotizador Publicitario',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const CotizadorScreen(),
    );
  }
}

class CotizadorScreen extends StatefulWidget {
  const CotizadorScreen({Key? key}) : super(key: key);

  @override
  State<CotizadorScreen> createState() => _CotizadorScreenState();
}

class _CotizadorScreenState extends State<CotizadorScreen> {
  final TextEditingController _baseController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();
  final TextEditingController _anchoFondoController = TextEditingController();
  
  String _productoSeleccionado = 'Letrero LED';
  bool _mostrarResultado = false;
  
  final Map<String, ProductConfig> _productos = {
    'Letrero LED': ProductConfig(
      nombre: 'Letrero LED',
      precioPorM2: 15000.0,
      precioMinimo: 5000.0,
      color: const Color(0xFFEF4444),
      profundidad: 15.0,
    ),
    'Impresión Banner': ProductConfig(
      nombre: 'Impresión Banner',
      precioPorM2: 800.0,
      precioMinimo: 500.0,
      color: const Color(0xFF3B82F6),
      profundidad: 2.0,
    ),
    'Banner Iluminado': ProductConfig(
      nombre: 'Banner Iluminado',
      precioPorM2: 3500.0,
      precioMinimo: 2000.0,
      color: const Color(0xFFFBBF24),
      profundidad: 8.0,
    ),
    'Triangular': ProductConfig(
      nombre: 'Triangular',
      precioPorM2: 2500.0,
      precioMinimo: 1500.0,
      color: const Color(0xFF8B5CF6),
      profundidad: 10.0,
    ),
    'Solo Estructura': ProductConfig(
      nombre: 'Solo Estructura',
      precioPorM2: 1200.0,
      precioMinimo: 800.0,
      color: const Color(0xFF6B7280),
      profundidad: 5.0,
    ),
  };

  @override
  void initState() {
    super.initState();
    // Escuchar cambios en los controladores para actualizar la vista en tiempo real
    _baseController.addListener(() {
      setState(() {});
    });
    _alturaController.addListener(() {
      setState(() {});
    });
    _anchoFondoController.addListener(() {
      setState(() {});
    });
  }

  ResultadoCotizacion? _calcularPrecio() {
    final base = double.tryParse(_baseController.text);
    final altura = double.tryParse(_alturaController.text);
    final anchoFondo = double.tryParse(_anchoFondoController.text);

    // Para Impresión Banner solo se necesita base y altura
    if (_productoSeleccionado == 'Impresión Banner') {
      if (base == null || altura == null || base <= 0 || altura <= 0) {
        return null;
      }
    } else {
      if (base == null || altura == null || anchoFondo == null || 
          base <= 0 || altura <= 0 || anchoFondo <= 0) {
        return null;
      }
    }

    final areaM2 = (base * altura) / 10000.0;
    
    final config = _productos[_productoSeleccionado]!;
    double precio = areaM2 * config.precioPorM2;

    if (precio < config.precioMinimo) {
      precio = config.precioMinimo;
    }

    return ResultadoCotizacion(
      producto: config.nombre,
      base: base,
      altura: altura,
      anchoFondo: anchoFondo,
      area: areaM2,
      precio: precio,
    );
  }

  void _calcular() {
    setState(() {
      _mostrarResultado = true;
    });
  }

  void _limpiar() {
    setState(() {
      _baseController.clear();
      _alturaController.clear();
      _anchoFondoController.clear();
      _mostrarResultado = false;
    });
  }

  @override
  void dispose() {
    _baseController.dispose();
    _alturaController.dispose();
    _anchoFondoController.dispose();
    super.dispose();
  }

  bool _mostrarVista3D() {
    final base = double.tryParse(_baseController.text) ?? 0;
    final altura = double.tryParse(_alturaController.text) ?? 0;
    final anchoFondo = double.tryParse(_anchoFondoController.text) ?? 0;
    
    if (_productoSeleccionado == 'Impresión Banner') {
      return base > 0 && altura > 0;
    } else {
      return base > 0 && altura > 0 && anchoFondo > 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final resultado = _mostrarResultado ? _calcularPrecio() : null;
    final base = double.tryParse(_baseController.text) ?? 0;
    final altura = double.tryParse(_alturaController.text) ?? 0;
    final anchoFondo = double.tryParse(_anchoFondoController.text) ?? 0;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFEFF6FF), Color(0xFFE0E7FF)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildHeader(),
                const SizedBox(height: 24),
                
                // Vista 3D Preview - SE MUESTRA cuando hay valores válidos
                if (_mostrarVista3D()) ...[
                  _build3DPreview(base, altura, anchoFondo),
                  const SizedBox(height: 16),
                ],
                
                _buildMainCard(resultado),
                const SizedBox(height: 16),
                _buildPriceTable(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: Colors.indigo[700],
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.calculate,
            size: 32,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Cotizador Publicitario',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Calcula el precio de tus productos publicitarios',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF6B7280),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _build3DPreview(double base, double altura, double anchoFondo) {
    final config = _productos[_productoSeleccionado]!;
    final fondo = config.profundidad;
    
    // Para Impresión Banner, usar base como ancho
    final anchoParaVista = _productoSeleccionado == 'Impresión Banner' ? base : anchoFondo;
    
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.view_in_ar, color: Colors.indigo[700]),
                const SizedBox(width: 8),
                const Text(
                  'Vista Previa 3D',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 300,
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Interactive3DView(
                  width: anchoParaVista,
                  height: altura,
                  depth: fondo,
                  color: config.color,
                  productType: config.nombre,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _productoSeleccionado == 'Impresión Banner'
                  ? '${base.toStringAsFixed(0)} cm (base) × ${altura.toStringAsFixed(0)} cm (alto)'
                  : '${base.toStringAsFixed(0)} cm (base) × ${altura.toStringAsFixed(0)} cm (alto) × ${anchoFondo.toStringAsFixed(0)} cm (ancho)',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              '🖱️ Arrastra para rotar el modelo',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainCard(ResultadoCotizacion? resultado) {
    final esImpresionBanner = _productoSeleccionado == 'Impresión Banner';
    
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.straighten, color: Color(0xFF4F46E5)),
                SizedBox(width: 8),
                Text(
                  'Datos del Producto',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            const Text(
              'Tipo de Producto',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF374151),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFD1D5DB)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _productoSeleccionado,
                  isExpanded: true,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  items: _productos.keys.map((String producto) {
                    return DropdownMenuItem<String>(
                      value: producto,
                      child: Text(producto),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _productoSeleccionado = newValue!;
                      _mostrarResultado = false;
                    });
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Base (cm)',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF374151),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _baseController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          hintText: '100',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _mostrarResultado = false;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Altura (cm)',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF374151),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _alturaController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          hintText: '100',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _mostrarResultado = false;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            // Campo Ancho solo visible si NO es Impresión Banner
            if (!esImpresionBanner) ...[
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ancho (cm)',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF374151),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _anchoFondoController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      hintText: '200',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _mostrarResultado = false;
                      });
                    },
                  ),
                ],
              ),
            ],
            
            const SizedBox(height: 20),
            
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _puedeCalcular() ? _calcular : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4F46E5),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      disabledBackgroundColor: Colors.grey[300],
                    ),
                    child: const Text(
                      'Calcular Precio',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: _limpiar,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF4F46E5),
                    side: const BorderSide(color: Color(0xFF4F46E5)),
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 20,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Limpiar',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            
            if (_mostrarResultado)
              _buildResultado(resultado),
          ],
        ),
      ),
    );
  }

  bool _puedeCalcular() {
    if (_productoSeleccionado == 'Impresión Banner') {
      return _baseController.text.isNotEmpty && _alturaController.text.isNotEmpty;
    } else {
      return _baseController.text.isNotEmpty && 
             _alturaController.text.isNotEmpty && 
             _anchoFondoController.text.isNotEmpty;
    }
  }

  Widget _buildResultado(ResultadoCotizacion? resultado) {
    if (resultado == null) {
      return Container(
        margin: const EdgeInsets.only(top: 20),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.red[50],
          border: Border.all(color: Colors.red[200]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Error en las medidas',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF991B1B),
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Por favor ingresa valores válidos mayores a cero.',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF991B1B),
              ),
            ),
          ],
        ),
      );
    }

    final formatoMoneda = NumberFormat.currency(
      locale: 'es_MX',
      symbol: '\$',
      decimalDigits: 2,
    );

    final dimensiones = _productoSeleccionado == 'Impresión Banner'
        ? '${resultado.base} x ${resultado.altura} cm'
        : '${resultado.base} x ${resultado.altura} x ${resultado.anchoFondo} cm';

    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6366F1), Color(0xFF9333EA)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Resultado de Cotización',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          _buildResultadoFila('Producto:', resultado.producto),
          const SizedBox(height: 8),
          _buildResultadoFila('Dimensiones:', dimensiones),
          const SizedBox(height: 8),
          _buildResultadoFila(
            'Área:',
            '${resultado.area.toStringAsFixed(2)} m²',
          ),
          const SizedBox(height: 16),
          Container(
            height: 1,
            color: const Color(0xFF8B5CF6),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Precio Total:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                formatoMoneda.format(resultado.precio),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResultadoFila(String label, String valor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFFE0E7FF),
          ),
        ),
        Text(
          valor,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceTable() {
    final formatoMoneda = NumberFormat.currency(
      locale: 'es_MX',
      symbol: '\$',
      decimalDigits: 0,
    );

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Precios de Referencia',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 12),
            ..._productos.values.map((config) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: config.color,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              config.nombre,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF374151),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '${formatoMoneda.format(config.precioPorM2)}/m²',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (config != _productos.values.last)
                    const Divider(color: Color(0xFFE5E7EB)),
                ],
              );
            }).toList(),
            const SizedBox(height: 12),
            const Text(
              '* Los precios son estimados y pueden variar según especificaciones del proyecto.',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Vista 3D Interactiva
class Interactive3DView extends StatefulWidget {
  final double width;
  final double height;
  final double depth;
  final Color color;
  final String productType;

  const Interactive3DView({
    Key? key,
    required this.width,
    required this.height,
    required this.depth,
    required this.color,
    required this.productType,
  }) : super(key: key);

  @override
  State<Interactive3DView> createState() => _Interactive3DViewState();
}

class _Interactive3DViewState extends State<Interactive3DView> {
  double rotationX = 30.0;
  double rotationY = 45.0;
  Offset? lastPosition;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (details) {
        lastPosition = details.localPosition;
      },
      onPanUpdate: (details) {
        setState(() {
          final delta = details.localPosition - lastPosition!;
          rotationY += delta.dx * 0.5;
          rotationX += delta.dy * 0.5;
          lastPosition = details.localPosition;
        });
      },
      child: CustomPaint(
        painter: Model3DPainter(
          width: widget.width,
          height: widget.height,
          depth: widget.depth,
          color: widget.color,
          productType: widget.productType,
          rotationX: rotationX,
          rotationY: rotationY,
        ),
        size: Size.infinite,
      ),
    );
  }
}

// Painter para el modelo 3D
class Model3DPainter extends CustomPainter {
  final double width;
  final double height;
  final double depth;
  final Color color;
  final String productType;
  final double rotationX;
  final double rotationY;

  Model3DPainter({
    required this.width,
    required this.height,
    required this.depth,
    required this.color,
    required this.productType,
    required this.rotationX,
    required this.rotationY,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final maxDim = math.max(width, height);
    final scale = (size.width * 0.5) / maxDim;
    
    final scaledWidth = width * scale;
    final scaledHeight = height * scale;
    final scaledDepth = depth * scale * 2;

    final centerX = size.width / 2;
    final centerY = size.height / 2;

    final angleX = rotationX * math.pi / 180;
    final angleY = rotationY * math.pi / 180;

    Offset project3D(double x, double y, double z) {
      // Rotar alrededor del eje Y
      var rotatedX = x * math.cos(angleY) - z * math.sin(angleY);
      var rotatedZ = x * math.sin(angleY) + z * math.cos(angleY);
      
      // Rotar alrededor del eje X
      var rotatedY = y * math.cos(angleX) - rotatedZ * math.sin(angleX);
      rotatedZ = y * math.sin(angleX) + rotatedZ * math.cos(angleX);
      
      final isoX = rotatedX;
      final isoY = rotatedY - rotatedZ * 0.5;
      
      return Offset(centerX + isoX, centerY - isoY);
    }

    if (productType == 'Triangular') {
      _drawTriangularForward(canvas, project3D, scaledWidth, scaledHeight, scaledDepth);
    } else {
      _drawRectangular(canvas, project3D, scaledWidth, scaledHeight, scaledDepth);
    }
  }

  // Dibujar triangular con punta hacia ADELANTE
  void _drawTriangularForward(
    Canvas canvas,
    Offset Function(double, double, double) project3D,
    double w,
    double h,
    double d,
  ) {
    // Prisma triangular vertical (columna de 3 caras)
    final angle1 = math.pi / 2;
    final angle2 = angle1 + (2 * math.pi / 3);
    final angle3 = angle2 + (2 * math.pi / 3);
    
    // VÉRTICES SUPERIORES
    final v1Top = project3D(d * math.cos(angle1), h/2, d * math.sin(angle1));
    final v2Top = project3D(d * math.cos(angle2), h/2, d * math.sin(angle2));
    final v3Top = project3D(d * math.cos(angle3), h/2, d * math.sin(angle3));
    
    // VÉRTICES INFERIORES
    final v1Bot = project3D(d * math.cos(angle1), -h/2, d * math.sin(angle1));
    final v2Bot = project3D(d * math.cos(angle2), -h/2, d * math.sin(angle2));
    final v3Bot = project3D(d * math.cos(angle3), -h/2, d * math.sin(angle3));

    final z1 = (d * math.cos(angle1) + d * math.cos(angle2)) / 2;
    final z2 = (d * math.cos(angle2) + d * math.cos(angle3)) / 2;
    final z3 = (d * math.cos(angle3) + d * math.cos(angle1)) / 2;

    final faces = [
      _Face([v1Top, v1Bot, v2Bot, v2Top], z1, 0.85),
      _Face([v2Top, v2Bot, v3Bot, v3Top], z2, 0.75),
      _Face([v3Top, v3Bot, v1Bot, v1Top], z3, 0.8),
      _Face([v1Top, v2Top, v3Top], h/2, 0.6),
      _Face([v3Bot, v2Bot, v1Bot], -h/2, 0.5),
    ];

    faces.sort((a, b) => a.z.compareTo(b.z));

    for (final face in faces) {
      _drawFace(canvas, face.points, color, face.opacity);
    }

    final paint = Paint()
      ..color = Colors.black.withOpacity(0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    canvas.drawLine(v1Top, v1Bot, paint);
    canvas.drawLine(v2Top, v2Bot, paint);
    canvas.drawLine(v3Top, v3Bot, paint);
    
    canvas.drawLine(v1Top, v2Top, paint);
    canvas.drawLine(v2Top, v3Top, paint);
    canvas.drawLine(v3Top, v1Top, paint);
    
    canvas.drawLine(v1Bot, v2Bot, paint);
    canvas.drawLine(v2Bot, v3Bot, paint);
    canvas.drawLine(v3Bot, v1Bot, paint);
  }

  void _drawRectangular(
    Canvas canvas,
    Offset Function(double, double, double) project3D,
    double w,
    double h,
    double d,
  ) {
    final p1 = project3D(-w/2, h/2, -d/2);
    final p2 = project3D(w/2, h/2, -d/2);
    final p3 = project3D(w/2, -h/2, -d/2);
    final p4 = project3D(-w/2, -h/2, -d/2);
    final p5 = project3D(-w/2, h/2, d/2);
    final p6 = project3D(w/2, h/2, d/2);
    final p7 = project3D(w/2, -h/2, d/2);
    final p8 = project3D(-w/2, -h/2, d/2);

    final faces = [
      _Face([p1, p2, p3, p4], -d/2, 1.0),
      _Face([p6, p5, p8, p7], d/2, 0.4),
      _Face([p5, p6, p2, p1], h/2, 0.7),
      _Face([p4, p3, p7, p8], -h/2, 0.5),
      _Face([p5, p1, p4, p8], -w/2, 0.6),
      _Face([p2, p6, p7, p3], w/2, 0.5),
    ];

    faces.sort((a, b) => a.z.compareTo(b.z));

    for (final face in faces) {
      _drawFace(canvas, face.points, color, face.opacity);
    }

    if (productType == 'Letrero LED') {
      _drawLEDPoints(canvas, p1, p2, p3, p4);
    } else if (productType == 'Banner Iluminado') {
      _drawLightEffect(canvas, p1, p2, p3, p4);
    }
  }

  void _drawFace(Canvas canvas, List<Offset> points, Color baseColor, double opacity) {
    final path = Path()
      ..moveTo(points[0].dx, points[0].dy);
    
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    path.close();

    final paint = Paint()
      ..color = baseColor.withOpacity(opacity)
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, paint);

    paint
      ..color = Colors.black.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawPath(path, paint);
  }

  void _drawLEDPoints(Canvas canvas, Offset p1, Offset p2, Offset p3, Offset p4) {
    final paint = Paint()
      ..color = const Color(0xFFFDE047)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);

    const rows = 3;
    const cols = 5;

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        final t1 = (i + 1) / (rows + 1);
        final t2 = (j + 1) / (cols + 1);
        
        final x = p1.dx + (p2.dx - p1.dx) * t2 + (p4.dx - p1.dx) * t1;
        final y = p1.dy + (p2.dy - p1.dy) * t2 + (p4.dy - p1.dy) * t1;
        
        canvas.drawCircle(Offset(x, y), 3, paint);
      }
    }
  }

  void _drawLightEffect(Canvas canvas, Offset p1, Offset p2, Offset p3, Offset p4) {
    final centerX = (p1.dx + p2.dx + p3.dx + p4.dx) / 4;
    final centerY = (p1.dy + p2.dy + p3.dy + p4.dy) / 4;

    final paint = Paint()
      ..shader = ui.Gradient.radial(
        Offset(centerX, centerY),
        60,
        [
          Colors.white.withOpacity(0.6),
          Colors.transparent,
        ],
      );

    canvas.drawCircle(Offset(centerX, centerY), 60, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _Face {
  final List<Offset> points;
  final double z;
  final double opacity;

  _Face(this.points, this.z, this.opacity);
}

// Modelos de datos
class ProductConfig {
  final String nombre;
  final double precioPorM2;
  final double precioMinimo;
  final Color color;
  final double profundidad;

  ProductConfig({
    required this.nombre,
    required this.precioPorM2,
    required this.precioMinimo,
    required this.color,
    required this.profundidad,
  });
}

class ResultadoCotizacion {
  final String producto;
  final double base;
  final double altura;
  final double? anchoFondo;
  final double area;
  final double precio;

  ResultadoCotizacion({
    required this.producto,
    required this.base,
    required this.altura,
    this.anchoFondo,
    required this.area,
    required this.precio,
  });
}
