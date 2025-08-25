# 🔍 Sistema de Filtrado Keywords por Relevancia

## 🎯 Problema Identificado

Las **keywords sugeridas** tradicionales incluyen muchos términos **irrelevantes** que:
- ❌ No encajan con la intención de la keyword principal
- ❌ No pueden rankear en la misma URL
- ❌ Generan canibalización de contenido
- ❌ Desperdician esfuerzo de optimización

## ✅ Solución: Filtro de Relevancia Inteligente

### **Criterios de Filtrado por Relevancia**

#### 🎯 **Relevancia ALTA (Score 90-100)**
```
✅ Misma intención comercial exacta
✅ Sinónimos directos de keyword principal
✅ Variaciones geográficas relevantes
✅ Modificadores que mantienen intención

Ejemplos para "agencia seo local":
- "consultora seo local" (sinónimo profesional)
- "empresa seo local" (sinónimo empresarial) 
- "agencia posicionamiento local" (sinónimo técnico)
```

#### 🟡 **Relevancia MEDIA (Score 70-89)**
```
✅ Intención compatible pero no idéntica
✅ Tema relacionado directo
✅ Puede coexistir en misma página
✅ Aporta valor semántico

Ejemplos para "agencia seo local":
- "servicios seo local" (servicio vs agencia)
- "consultoria seo local" (consultoría vs agencia)
- "especialista seo local" (individual vs empresa)
```

#### 🔴 **Relevancia BAJA (Score <70) - EXCLUIR**
```
❌ Intención completamente diferente
❌ Tema off-topic o muy genérico
❌ Requiere contenido/URL separada
❌ Genera confusión temática

Ejemplos para "agencia seo local":
- "qué es seo local" (informacional vs comercial)
- "curso seo local" (educativo vs servicio)
- "herramientas seo local" (software vs agencia)
- "seo nacional" (nacional vs local)
```

## 📊 Algoritmo de Scoring

### **Factores de Relevancia (Peso %)**

```python
relevancia_score = (
    intencion_match * 40% +      # Coincidencia intención
    tema_coherencia * 25% +      # Coherencia temática  
    sinonimo_score * 20% +       # Nivel sinonimia
    url_compatibilidad * 15%     # Puede rankear misma URL
)
```

#### **1. Intención Match (40% peso)**
```
Comercial + Comercial = 100 puntos
Comercial + Navegacional = 75 puntos  
Comercial + Informacional = 25 puntos
Comercial + Transaccional = 60 puntos
```

#### **2. Coherencia Temática (25% peso)**
```
100 puntos: Mismo sector exacto
75 puntos: Sector relacionado directo
50 puntos: Industria similar
25 puntos: Área de negocio distinta
0 puntos: Completamente off-topic
```

#### **3. Sinónimo Score (20% peso)**
```
100 puntos: Sinónimo directo
75 puntos: Variación semántica próxima
50 puntos: Término relacionado
25 puntos: Conexión débil
0 puntos: Sin relación semántica
```

#### **4. URL Compatibilidad (15% peso)**
```
100 puntos: Perfecta para misma URL
75 puntos: Compatible con esfuerzo
50 puntos: Requiere sección separada
25 puntos: Mejor en página diferente
0 puntos: Necesita URL completamente distinta
```

## 🔄 Implementación en Workflow

### **Paso 1: Scoring Automático**
```
Para cada keyword sugerida:
1. Analizar intención vs keyword principal
2. Evaluar coherencia temática
3. Calcular distancia semántica
4. Determinar compatibilidad URL
5. Generar score final (0-100)
```

### **Paso 2: Filtrado por Umbral**
```
Score ≥90: INCLUIR automáticamente (alta prioridad)
Score 70-89: INCLUIR con revisión (media prioridad)  
Score <70: EXCLUIR automáticamente
```

### **Paso 3: Validación Manual Opcional**
```
Mostrar keywords borderline (70-79) para validación:
"¿Incluir estas keywords de relevancia media?"
- keyword_1 (score: 75) - Razón: intención compatible
- keyword_2 (score: 72) - Razón: tema relacionado
```

## 📋 Ejemplos Prácticos

### **Caso: "agencia seo local"**

#### ✅ **INCLUIR (Score Alto)**
```
"consultora seo local" - Score: 95
→ Intención: comercial (match 100%)
→ Tema: SEO local (coherencia 100%) 
→ Sinónimo: consultora=agencia (score 90%)
→ URL: misma landing perfecta (100%)
```

#### 🟡 **REVISAR (Score Medio)**  
```
"servicios seo local" - Score: 78
→ Intención: comercial (match 100%)
→ Tema: SEO local (coherencia 100%)
→ Sinónimo: servicios≠agencia (score 60%)
→ URL: compatible con sección (75%)
```

#### ❌ **EXCLUIR (Score Bajo)**
```
"qué es seo local" - Score: 35
→ Intención: informacional vs comercial (25%)
→ Tema: SEO local (coherencia 100%)
→ Sinónimo: pregunta≠agencia (score 0%)
→ URL: necesita blog separado (0%)
```

## 🎯 Output Mejorado

### **Keywords Finales por Relevancia**
```markdown
## Keywords ALTA Prioridad (Score 90-100)
- agencia seo local (880 vol) - Score: 100 - Fuente: Principal
- consultora seo local (720 vol) - Score: 95 - Fuente: Competidor
- empresa seo local (650 vol) - Score: 92 - Fuente: Competidor

## Keywords MEDIA Prioridad (Score 70-89)  
- servicios seo local (590 vol) - Score: 78 - Fuente: Sugerida
- especialista seo local (320 vol) - Score: 74 - Fuente: Sugerida

## Keywords EXCLUIDAS (Score <70)
- qué es seo local (1200 vol) - Score: 35 - Razón: Intención diferente
- curso seo local (800 vol) - Score: 42 - Razón: Tema educativo vs comercial
```

## ✅ **Beneficios Sistema Filtrado**

1. **Foco Láser**: Solo keywords que realmente aportan
2. **No Canibalización**: Keywords compatibles para misma URL  
3. **ROI Optimizado**: Esfuerzo en keywords con potencial real
4. **Intención Clara**: Contenido coherente y efectivo
5. **Ranking Mejor**: Google entiende temática específica

Este filtro **garantiza que cada keyword incluida tenga potencial real** de rankear en la URL objetivo sin conflictos.