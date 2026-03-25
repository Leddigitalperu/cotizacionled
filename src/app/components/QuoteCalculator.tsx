import { useState } from 'react';
import { Calculator, Ruler, Eye } from 'lucide-react';
import { Card, CardContent, CardHeader, CardTitle } from './ui/card';
import { Label } from './ui/label';
import { Input } from './ui/input';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from './ui/select';
import { Button } from './ui/button';
import { Isometric3DView } from './Isometric3DView';

type ProductType = 'led' | 'banner' | 'banner-iluminado' | 'triangular' | 'estructura';

interface PriceConfig {
  name: string;
  pricePerM2: number;
  minPrice: number;
  color: string;
  depth: number;
}

const PRODUCT_PRICES: Record<ProductType, PriceConfig> = {
  'led': {
    name: 'Letrero LED',
    pricePerM2: 15000,
    minPrice: 5000,
    color: '#EF4444',
    depth: 15,
  },
  'banner': {
    name: 'Impresión Banner',
    pricePerM2: 800,
    minPrice: 500,
    color: '#3B82F6',
    depth: 2,
  },
  'banner-iluminado': {
    name: 'Banner Iluminado',
    pricePerM2: 3500,
    minPrice: 2000,
    color: '#FBBF24',
    depth: 8,
  },
  'triangular': {
    name: 'Triangular',
    pricePerM2: 2500,
    minPrice: 1500,
    color: '#8B5CF6',
    depth: 10,
  },
  'estructura': {
    name: 'Solo Estructura',
    pricePerM2: 1200,
    minPrice: 800,
    color: '#6B7280',
    depth: 5,
  },
};

export function QuoteCalculator() {
  const [productType, setProductType] = useState<ProductType>('led');
  const [base, setBase] = useState<string>('');
  const [altura, setAltura] = useState<string>('');
  const [anchoFondo, setAnchoFondo] = useState<string>('');
  const [showResult, setShowResult] = useState(false);

  const calculatePrice = () => {
    const baseNum = parseFloat(base);
    const alturaNum = parseFloat(altura);
    const anchoFondoNum = parseFloat(anchoFondo);

    // Para Impresión Banner solo se necesita base y altura
    if (productType === 'banner') {
      if (isNaN(baseNum) || isNaN(alturaNum) || baseNum <= 0 || alturaNum <= 0) {
        return null;
      }
    } else {
      if (isNaN(baseNum) || isNaN(alturaNum) || isNaN(anchoFondoNum) || baseNum <= 0 || alturaNum <= 0 || anchoFondoNum <= 0) {
        return null;
      }
    }

    // Convert cm to m2
    const areaM2 = (baseNum * alturaNum) / 10000;
    
    const config = PRODUCT_PRICES[productType];
    let price = areaM2 * config.pricePerM2;
    
    // Apply minimum price
    if (price < config.minPrice) {
      price = config.minPrice;
    }

    return {
      area: areaM2,
      price: price,
      productName: config.name,
    };
  };

  const handleCalculate = () => {
    setShowResult(true);
  };

  const handleReset = () => {
    setBase('');
    setAltura('');
    setAnchoFondo('');
    setShowResult(false);
  };

  const result = calculatePrice();
  const baseNum = parseFloat(base) || 0;
  const alturaNum = parseFloat(altura) || 0;
  const anchoFondoNum = parseFloat(anchoFondo) || 0;
  const config = PRODUCT_PRICES[productType];
  const fondoNum = config.depth;

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100 p-4">
      <div className="max-w-md mx-auto py-6">
        <div className="text-center mb-6">
          <div className="inline-flex items-center justify-center w-16 h-16 bg-indigo-600 rounded-full mb-3">
            <Calculator className="w-8 h-8 text-white" />
          </div>
          <h1 className="text-3xl font-bold text-gray-900 mb-2">
            Cotizador Publicitario
          </h1>
          <p className="text-gray-600">
            Calcula el precio de tus productos publicitarios
          </p>
        </div>

        {/* Vista Previa 3D */}
        {baseNum > 0 && alturaNum > 0 && (productType === 'banner' || anchoFondoNum > 0) && (
          <Card className="shadow-xl mb-6">
            <CardHeader>
              <CardTitle className="flex items-center gap-2">
                <Eye className="w-5 h-5" />
                Vista Previa 3D
              </CardTitle>
            </CardHeader>
            <CardContent>
              <div className="bg-gray-50 rounded-lg border border-gray-200 p-4 flex items-center justify-center">
                <Isometric3DView
                  width={productType === 'banner' ? baseNum : anchoFondoNum}
                  height={alturaNum}
                  depth={fondoNum}
                  color={config.color}
                  productType={config.name}
                />
              </div>
              <p className="text-center text-sm text-gray-600 mt-3">
                {productType === 'banner' 
                  ? `${baseNum.toFixed(0)} cm (base) × ${alturaNum.toFixed(0)} cm (alto)`
                  : `${baseNum.toFixed(0)} cm (base) × ${alturaNum.toFixed(0)} cm (alto) × ${anchoFondoNum.toFixed(0)} cm (ancho)`
                }
              </p>
            </CardContent>
          </Card>
        )}

        <Card className="shadow-xl">
          <CardHeader>
            <CardTitle className="flex items-center gap-2">
              <Ruler className="w-5 h-5" />
              Datos del Producto
            </CardTitle>
          </CardHeader>
          <CardContent className="space-y-4">
            <div className="space-y-2">
              <Label htmlFor="product-type">Tipo de Producto</Label>
              <Select
                value={productType}
                onValueChange={(value) => {
                  setProductType(value as ProductType);
                  setShowResult(false);
                }}
              >
                <SelectTrigger id="product-type">
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  <SelectItem value="led">Letrero LED</SelectItem>
                  <SelectItem value="banner">Impresión Banner</SelectItem>
                  <SelectItem value="banner-iluminado">Banner Iluminado</SelectItem>
                  <SelectItem value="triangular">Triangular</SelectItem>
                  <SelectItem value="estructura">Solo Estructura</SelectItem>
                </SelectContent>
              </Select>
            </div>

            <div className="grid grid-cols-2 gap-4">
              <div className="space-y-2">
                <Label htmlFor="base">Base (cm)</Label>
                <Input
                  id="base"
                  type="number"
                  placeholder="100"
                  value={base}
                  onChange={(e) => {
                    setBase(e.target.value);
                    setShowResult(false);
                  }}
                  min="0"
                  step="0.1"
                />
              </div>

              <div className="space-y-2">
                <Label htmlFor="altura">Altura (cm)</Label>
                <Input
                  id="altura"
                  type="number"
                  placeholder="100"
                  value={altura}
                  onChange={(e) => {
                    setAltura(e.target.value);
                    setShowResult(false);
                  }}
                  min="0"
                  step="0.1"
                />
              </div>

              {/* Campo Ancho solo visible si NO es Impresión Banner */}
              {productType !== 'banner' && (
                <div className="space-y-2 col-span-2">
                  <Label htmlFor="anchoFondo">Ancho (cm)</Label>
                  <Input
                    id="anchoFondo"
                    type="number"
                    placeholder="200"
                    value={anchoFondo}
                    onChange={(e) => {
                      setAnchoFondo(e.target.value);
                      setShowResult(false);
                    }}
                    min="0"
                    step="0.1"
                  />
                </div>
              )}
            </div>

            <div className="flex gap-2">
              <Button
                onClick={handleCalculate}
                disabled={productType === 'banner' ? (!base || !altura) : (!base || !altura || !anchoFondo)}
                className="flex-1"
              >
                Calcular Precio
              </Button>
              <Button
                onClick={handleReset}
                variant="outline"
              >
                Limpiar
              </Button>
            </div>

            {showResult && result && (
              <div className="mt-6 p-4 bg-gradient-to-r from-indigo-500 to-purple-600 rounded-lg text-white space-y-3">
                <h3 className="font-semibold text-lg">Resultado de Cotización</h3>
                <div className="space-y-2">
                  <div className="flex justify-between items-center">
                    <span className="text-indigo-100">Producto:</span>
                    <span className="font-medium">{result.productName}</span>
                  </div>
                  <div className="flex justify-between items-center">
                    <span className="text-indigo-100">Dimensiones:</span>
                    <span className="font-medium">{altura} x {anchoFondo} cm</span>
                  </div>
                  <div className="flex justify-between items-center">
                    <span className="text-indigo-100">Área:</span>
                    <span className="font-medium">{result.area.toFixed(2)} m²</span>
                  </div>
                  <div className="border-t border-indigo-400 pt-2 mt-2">
                    <div className="flex justify-between items-center">
                      <span className="text-lg font-semibold">Precio Total:</span>
                      <span className="text-2xl font-bold">
                        ${result.price.toLocaleString('es-MX', { minimumFractionDigits: 2, maximumFractionDigits: 2 })}
                      </span>
                    </div>
                  </div>
                </div>
              </div>
            )}

            {showResult && !result && (
              <div className="mt-6 p-4 bg-red-50 border border-red-200 rounded-lg text-red-800">
                <p className="font-medium">Error en las medidas</p>
                <p className="text-sm">Por favor ingresa valores válidos mayores a cero.</p>
              </div>
            )}
          </CardContent>
        </Card>

        <div className="mt-6 bg-white rounded-lg shadow-md p-4">
          <h3 className="font-semibold text-gray-900 mb-3">Precios de Referencia</h3>
          <div className="space-y-2 text-sm">
            {Object.entries(PRODUCT_PRICES).map(([key, config]) => (
              <div key={key} className="flex justify-between items-center py-2 border-b border-gray-100 last:border-0">
                <span className="text-gray-700">{config.name}</span>
                <span className="font-medium text-gray-900">
                  ${config.pricePerM2.toLocaleString('es-MX')}/m²
                </span>
              </div>
            ))}
          </div>
          <p className="text-xs text-gray-500 mt-3">
            * Los precios son estimados y pueden variar según especificaciones del proyecto.
          </p>
        </div>
      </div>
    </div>
  );
}