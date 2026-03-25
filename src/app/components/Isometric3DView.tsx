import { useEffect, useRef, useState } from 'react';

interface Isometric3DViewProps {
  width: number;
  height: number;
  depth: number;
  color: string;
  productType: string;
}

export function Isometric3DView({ width, height, depth, color, productType }: Isometric3DViewProps) {
  const canvasRef = useRef<HTMLCanvasElement>(null);
  const [rotation, setRotation] = useState({ x: 30, y: 45 });
  const [isDragging, setIsDragging] = useState(false);
  const [lastPos, setLastPos] = useState({ x: 0, y: 0 });

  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;

    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    // Limpiar canvas
    ctx.clearRect(0, 0, canvas.width, canvas.height);

    // Escalar para que quepa en el canvas
    const maxDim = Math.max(width, height);
    const scale = (canvas.width * 0.5) / maxDim;
    
    const scaledWidth = width * scale;
    const scaledHeight = height * scale;
    const scaledDepth = depth * scale * 2;

    // Centro del canvas
    const centerX = canvas.width / 2;
    const centerY = canvas.height / 2;

    // Convertir ángulos a radianes
    const angleX = (rotation.x * Math.PI) / 180;
    const angleY = (rotation.y * Math.PI) / 180;

    // Proyección 3D a 2D con rotación
    const project3D = (x: number, y: number, z: number): [number, number] => {
      // Rotar alrededor del eje Y
      let rotatedX = x * Math.cos(angleY) - z * Math.sin(angleY);
      let rotatedZ = x * Math.sin(angleY) + z * Math.cos(angleY);
      
      // Rotar alrededor del eje X
      let rotatedY = y * Math.cos(angleX) - rotatedZ * Math.sin(angleX);
      rotatedZ = y * Math.sin(angleX) + rotatedZ * Math.cos(angleX);
      
      // Proyección isométrica
      const isoX = rotatedX;
      const isoY = rotatedY - rotatedZ * 0.5;
      
      return [centerX + isoX, centerY - isoY];
    };

    // Dibujar según el tipo de producto
    if (productType === 'Triangular') {
      drawTriangularSign(ctx, project3D, scaledWidth, scaledHeight, scaledDepth, color);
    } else {
      drawRectangularSign(ctx, project3D, scaledWidth, scaledHeight, scaledDepth, color, productType);
    }

  }, [width, height, depth, color, productType, rotation]);

  // Dibujar letrero rectangular/plano
  const drawRectangularSign = (
    ctx: CanvasRenderingContext2D,
    project3D: (x: number, y: number, z: number) => [number, number],
    scaledWidth: number,
    scaledHeight: number,
    scaledDepth: number,
    color: string,
    productType: string
  ) => {
    // 8 vértices del cubo
    const [p1x, p1y] = project3D(-scaledWidth/2, scaledHeight/2, -scaledDepth/2);
    const [p2x, p2y] = project3D(scaledWidth/2, scaledHeight/2, -scaledDepth/2);
    const [p3x, p3y] = project3D(scaledWidth/2, -scaledHeight/2, -scaledDepth/2);
    const [p4x, p4y] = project3D(-scaledWidth/2, -scaledHeight/2, -scaledDepth/2);
    const [p5x, p5y] = project3D(-scaledWidth/2, scaledHeight/2, scaledDepth/2);
    const [p6x, p6y] = project3D(scaledWidth/2, scaledHeight/2, scaledDepth/2);
    const [p7x, p7y] = project3D(scaledWidth/2, -scaledHeight/2, scaledDepth/2);
    const [p8x, p8y] = project3D(-scaledWidth/2, -scaledHeight/2, scaledDepth/2);

    // Calcular Z promedio para cada cara (para ordenar por profundidad)
    const faces = [
      { name: 'front', points: [[p1x, p1y], [p2x, p2y], [p3x, p3y], [p4x, p4y]], z: -scaledDepth/2, opacity: 1 },
      { name: 'back', points: [[p6x, p6y], [p5x, p5y], [p8x, p8y], [p7x, p7y]], z: scaledDepth/2, opacity: 0.4 },
      { name: 'top', points: [[p5x, p5y], [p6x, p6y], [p2x, p2y], [p1x, p1y]], z: scaledHeight/2, opacity: 0.7 },
      { name: 'bottom', points: [[p4x, p4y], [p3x, p3y], [p7x, p7y], [p8x, p8y]], z: -scaledHeight/2, opacity: 0.5 },
      { name: 'left', points: [[p5x, p5y], [p1x, p1y], [p4x, p4y], [p8x, p8y]], z: -scaledWidth/2, opacity: 0.6 },
      { name: 'right', points: [[p2x, p2y], [p6x, p6y], [p7x, p7y], [p3x, p3y]], z: scaledWidth/2, opacity: 0.5 },
    ];

    // Dibujar caras de atrás hacia adelante
    faces.sort((a, b) => a.z - b.z);

    faces.forEach(face => {
      ctx.fillStyle = hexToRgba(color, face.opacity);
      ctx.beginPath();
      ctx.moveTo(face.points[0][0], face.points[0][1]);
      face.points.forEach(([x, y]) => ctx.lineTo(x, y));
      ctx.closePath();
      ctx.fill();
      
      ctx.strokeStyle = 'rgba(0, 0, 0, 0.3)';
      ctx.lineWidth = 1.5;
      ctx.stroke();
    });

    // Efectos especiales
    if (productType === 'Letrero LED') {
      drawLEDPoints(ctx, p1x, p1y, p2x, p2y, p3x, p3y, p4x, p4y);
    } else if (productType === 'Banner Iluminado') {
      drawLightEffect(ctx, p1x, p1y, p2x, p2y, p3x, p3y, p4x, p4y);
    }
  };

  // Dibujar letrero triangular (prisma triangular)
  const drawTriangularSign = (
    ctx: CanvasRenderingContext2D,
    project3D: (x: number, y: number, z: number) => [number, number],
    scaledWidth: number,
    scaledHeight: number,
    scaledDepth: number,
    color: string
  ) => {
    // Prisma triangular vertical (columna de 3 caras)
    // - Altura (scaledHeight): altura vertical del prisma
    // - Ancho (scaledWidth): longitud de cada lado del triángulo
    // - Fondo (scaledDepth): radio del triángulo (distancia del centro a los vértices)
    
    // Ángulos para triángulo equilátero (120° entre vértices)
    const angle1 = Math.PI / 2; // 90° - frente (adelante)
    const angle2 = angle1 + (2 * Math.PI / 3); // +120° - atrás izquierda
    const angle3 = angle2 + (2 * Math.PI / 3); // +120° - atrás derecha
    
    // VÉRTICES SUPERIORES (tapa triangular arriba)
    const [v1Tx, v1Ty] = project3D(
      scaledDepth * Math.cos(angle1),
      scaledHeight / 2,
      scaledDepth * Math.sin(angle1)
    );
    const [v2Tx, v2Ty] = project3D(
      scaledDepth * Math.cos(angle2),
      scaledHeight / 2,
      scaledDepth * Math.sin(angle2)
    );
    const [v3Tx, v3Ty] = project3D(
      scaledDepth * Math.cos(angle3),
      scaledHeight / 2,
      scaledDepth * Math.sin(angle3)
    );
    
    // VÉRTICES INFERIORES (base triangular abajo)
    const [v1Bx, v1By] = project3D(
      scaledDepth * Math.cos(angle1),
      -scaledHeight / 2,
      scaledDepth * Math.sin(angle1)
    );
    const [v2Bx, v2By] = project3D(
      scaledDepth * Math.cos(angle2),
      -scaledHeight / 2,
      scaledDepth * Math.sin(angle2)
    );
    const [v3Bx, v3By] = project3D(
      scaledDepth * Math.cos(angle3),
      -scaledHeight / 2,
      scaledDepth * Math.sin(angle3)
    );

    // Calcular Z promedio para cada cara (para ordenamiento correcto)
    const z1 = (scaledDepth * Math.cos(angle1) + scaledDepth * Math.cos(angle2)) / 2;
    const z2 = (scaledDepth * Math.cos(angle2) + scaledDepth * Math.cos(angle3)) / 2;
    const z3 = (scaledDepth * Math.cos(angle3) + scaledDepth * Math.cos(angle1)) / 2;

    const faces = [
      // 3 caras rectangulares verticales
      { name: 'face1', points: [[v1Tx, v1Ty], [v1Bx, v1By], [v2Bx, v2By], [v2Tx, v2Ty]], z: z1, opacity: 0.85 },
      { name: 'face2', points: [[v2Tx, v2Ty], [v2Bx, v2By], [v3Bx, v3By], [v3Tx, v3Ty]], z: z2, opacity: 0.75 },
      { name: 'face3', points: [[v3Tx, v3Ty], [v3Bx, v3By], [v1Bx, v1By], [v1Tx, v1Ty]], z: z3, opacity: 0.8 },
      
      // Tapa triangular superior (arriba)
      { name: 'top', points: [[v1Tx, v1Ty], [v2Tx, v2Ty], [v3Tx, v3Ty]], z: scaledHeight / 2, opacity: 0.6 },
      
      // Base triangular inferior (abajo)
      { name: 'bottom', points: [[v3Bx, v3By], [v2Bx, v2By], [v1Bx, v1By]], z: -scaledHeight / 2, opacity: 0.5 },
    ];

    faces.sort((a, b) => a.z - b.z);

    faces.forEach(face => {
      ctx.fillStyle = hexToRgba(color, face.opacity);
      ctx.beginPath();
      ctx.moveTo(face.points[0][0], face.points[0][1]);
      face.points.forEach(([x, y]) => ctx.lineTo(x, y));
      ctx.closePath();
      ctx.fill();
      
      ctx.strokeStyle = 'rgba(0, 0, 0, 0.3)';
      ctx.lineWidth = 1.5;
      ctx.stroke();
    });

    // Agregar aristas verticales más marcadas
    ctx.strokeStyle = 'rgba(0, 0, 0, 0.7)';
    ctx.lineWidth = 2.5;
    
    // Aristas verticales
    ctx.beginPath();
    ctx.moveTo(v1Tx, v1Ty);
    ctx.lineTo(v1Bx, v1By);
    ctx.stroke();
    
    ctx.beginPath();
    ctx.moveTo(v2Tx, v2Ty);
    ctx.lineTo(v2Bx, v2By);
    ctx.stroke();
    
    ctx.beginPath();
    ctx.moveTo(v3Tx, v3Ty);
    ctx.lineTo(v3Bx, v3By);
    ctx.stroke();
    
    // Triángulo superior
    ctx.beginPath();
    ctx.moveTo(v1Tx, v1Ty);
    ctx.lineTo(v2Tx, v2Ty);
    ctx.lineTo(v3Tx, v3Ty);
    ctx.closePath();
    ctx.stroke();
    
    // Triángulo inferior
    ctx.beginPath();
    ctx.moveTo(v1Bx, v1By);
    ctx.lineTo(v2Bx, v2By);
    ctx.lineTo(v3Bx, v3By);
    ctx.closePath();
    ctx.stroke();
  };

  // Dibujar puntos LED
  const drawLEDPoints = (
    ctx: CanvasRenderingContext2D,
    p1x: number, p1y: number,
    p2x: number, p2y: number,
    p3x: number, p3y: number,
    p4x: number, p4y: number
  ) => {
    ctx.fillStyle = '#FDE047';
    ctx.shadowColor = '#FBBF24';
    ctx.shadowBlur = 5;

    const rows = 3;
    const cols = 5;

    for (let i = 0; i < rows; i++) {
      for (let j = 0; j < cols; j++) {
        const t1 = (i + 1) / (rows + 1);
        const t2 = (j + 1) / (cols + 1);
        
        const x = p1x + (p2x - p1x) * t2 + (p4x - p1x) * t1;
        const y = p1y + (p2y - p1y) * t2 + (p4y - p1y) * t1;
        
        ctx.beginPath();
        ctx.arc(x, y, 3, 0, Math.PI * 2);
        ctx.fill();
      }
    }

    ctx.shadowBlur = 0;
  };

  // Dibujar efecto de luz
  const drawLightEffect = (
    ctx: CanvasRenderingContext2D,
    p1x: number, p1y: number,
    p2x: number, p2y: number,
    p3x: number, p3y: number,
    p4x: number, p4y: number
  ) => {
    const centerX = (p1x + p2x + p3x + p4x) / 4;
    const centerY = (p1y + p2y + p3y + p4y) / 4;

    const gradient = ctx.createRadialGradient(centerX, centerY, 0, centerX, centerY, 60);
    gradient.addColorStop(0, 'rgba(255, 255, 255, 0.6)');
    gradient.addColorStop(1, 'rgba(255, 255, 255, 0)');

    ctx.fillStyle = gradient;
    ctx.beginPath();
    ctx.arc(centerX, centerY, 60, 0, Math.PI * 2);
    ctx.fill();
  };

  const hexToRgba = (hex: string, alpha: number): string => {
    const r = parseInt(hex.slice(1, 3), 16);
    const g = parseInt(hex.slice(3, 5), 16);
    const b = parseInt(hex.slice(5, 7), 16);
    return `rgba(${r}, ${g}, ${b}, ${alpha})`;
  };

  // Eventos de mouse para rotación
  const handleMouseDown = (e: React.MouseEvent<HTMLCanvasElement>) => {
    setIsDragging(true);
    setLastPos({ x: e.clientX, y: e.clientY });
  };

  const handleMouseMove = (e: React.MouseEvent<HTMLCanvasElement>) => {
    if (!isDragging) return;

    const deltaX = e.clientX - lastPos.x;
    const deltaY = e.clientY - lastPos.y;

    setRotation(prev => ({
      x: prev.x + deltaY * 0.5,
      y: prev.y + deltaX * 0.5,
    }));

    setLastPos({ x: e.clientX, y: e.clientY });
  };

  const handleMouseUp = () => {
    setIsDragging(false);
  };

  // Eventos táctiles para móviles
  const handleTouchStart = (e: React.TouchEvent<HTMLCanvasElement>) => {
    setIsDragging(true);
    setLastPos({ x: e.touches[0].clientX, y: e.touches[0].clientY });
  };

  const handleTouchMove = (e: React.TouchEvent<HTMLCanvasElement>) => {
    if (!isDragging) return;

    const deltaX = e.touches[0].clientX - lastPos.x;
    const deltaY = e.touches[0].clientY - lastPos.y;

    setRotation(prev => ({
      x: prev.x + deltaY * 0.5,
      y: prev.y + deltaX * 0.5,
    }));

    setLastPos({ x: e.touches[0].clientX, y: e.touches[0].clientY });
  };

  const handleTouchEnd = () => {
    setIsDragging(false);
  };

  return (
    <div className="relative">
      <canvas
        ref={canvasRef}
        width={350}
        height={250}
        className="w-full h-full cursor-grab active:cursor-grabbing"
        onMouseDown={handleMouseDown}
        onMouseMove={handleMouseMove}
        onMouseUp={handleMouseUp}
        onMouseLeave={handleMouseUp}
        onTouchStart={handleTouchStart}
        onTouchMove={handleTouchMove}
        onTouchEnd={handleTouchEnd}
      />
      <div className="absolute bottom-2 right-2 bg-black/50 text-white text-xs px-2 py-1 rounded">
        🖱️ Arrastra para rotar
      </div>
    </div>
  );
}