# 🎯 Metodología: Análisis Keywords de Competidores

## 📋 Proceso de Extracción Keywords Competencia

### 1. **Identificación Competidores Top 10**
```
Para cada competidor del SERP:
→ Extraer domain
→ Analizar página específica que rankea  
→ Obtener keywords de esa URL específica
→ No keywords genéricas del dominio completo
```

### 2. **Extracción Keywords DataForSEO**
```
Tool: dataforseo_labs_google_ranked_keywords
Parámetros:
- target: URL específica competidor (no dominio completo)
- location_name: "Spain" 
- language_code: "es"
- limit: 100 (por competidor)
- filters: [["keyword_data.keyword_info.search_volume",">",50]]
```

### 3. **Filtrado por Relevancia Temática**

#### ✅ **INCLUIR si:**
- **Intención coincidente** con keyword principal
- **Temática relacionada** directamente  
- **Pueden rankear juntas** en misma URL
- **Volumen mínimo** 50 búsquedas/mes
- **No branded** (sin nombre marca competidor)

#### ❌ **EXCLUIR si:**
- **Off-topic** (temática diferente)
- **Intención diferente** (ej: informacional vs comercial)
- **Muy genéricas** (ej: "marketing" si buscamos "seo local")
- **Muy específicas** de competidor (ej: "dobuss precios")
- **Sin volumen** o datos insuficientes

### 4. **Análisis de Intención por Keyword**

```
Para cada keyword extraída:
→ Analizar SERP actual
→ Identificar intención dominante:
   • Informacional: "qué es", "cómo hacer", guías
   • Comercial: "mejores", "comparar", reviews  
   • Transaccional: "comprar", "contratar", precios
   • Navegacional: marca + ubicación
→ Validar vs intención keyword principal
```

### 5. **Agrupación por URL Objetivo**

#### **Criterios Agrupación:**
- **Misma intención** de búsqueda
- **Tema coherente** para una sola página
- **Dificultad similar** (±20 puntos)
- **No canibalización** entre keywords

#### **Grupos Típicos:**
```
LANDING PAGE COMERCIAL:
- "agencia seo local" (principal)
- "consultora seo local" (relevante)
- "empresa seo local" (relevante)
❌ "qué es seo local" (diferente intención → blog)

BLOG POST INFORMACIONAL:
- "qué es seo local" (principal)
- "cómo hacer seo local" (relevante)
- "beneficios seo local" (relevante)  
❌ "contratar seo local" (diferente intención → landing)
```

## 🎯 Implementación en /kw-research

### **Paso 1: Extracción Competidores**
```
Para cada URL en top 10 SERP:
1. Usar dataforseo_labs_google_ranked_keywords
2. Extraer top 50 keywords de esa URL específica
3. Filtrar por volumen mínimo (>50)
4. Eliminar branded keywords
```

### **Paso 2: Análisis Relevancia**
```
Para cada keyword extraída:
1. Analizar intención vs keyword principal
2. Verificar coherencia temática  
3. Calcular "relevance score" (1-100)
4. Solo mantener score >70
```

### **Paso 3: Suggested Keywords Filtradas**
```
Para keywords sugeridas tradicionales:
1. Aplicar mismo filtro relevancia
2. Priorizar keywords competencia >suggested
3. Solo incluir suggested si aportan valor único
4. Máximo 20% del total final
```

### **Paso 3.5: Sinónimos Naturales (NUEVO)**
```
Para cada keyword principal:
1. Identificar términos base y generar sinónimos
2. Buscar variaciones semánticas naturales
3. Validar volumen >50 con DataForSEO
4. Integrar en clusters según intención
5. Documentar como fuente "Sinónimo"

Ejemplos:
"agencia seo ecommerce" → "agencia seo tienda online"
"seo ecommerce" → "seo tienda online", "tienda online seo"
```

### **Paso 4: Clustering Final**
```
Agrupar por:
1. Intención primaria (comercial/informacional/etc)
2. Temática específica
3. Dificultad SEO compatible
4. Potencial misma URL

Resultado: 3-5 clusters máximo
Cada cluster = 1 URL objetivo
```

## 📊 Output Mejorado

### **Archivo CSV Keywords:**
```csv
keyword,volumen,dificultad,cpc,intencion,fuente,url_objetivo,cluster,relevancia_score
"agencia seo local",880,15,3.32,comercial,competidor_1,landing-comercial,comercial-principal,95
"consultora seo local",720,12,8.84,comercial,competidor_3,landing-comercial,comercial-principal,88
"qué es seo local",1200,22,1.45,informacional,competidor_2,blog-informacional,educativo,92
```

### **Sección Briefing: Keywords por Fuente**
```markdown
## 3.1 Keywords de Competidores (PRIORIDAD ALTA)
- agencia seo local (880 vol, dif 15) - Competidor: AgenciaSEOLocal.es
- consultora seo local (720 vol, dif 12) - Competidor: Dobuss.es
- empresa seo local (650 vol, dif 18) - Competidor: Bigseo.com

## 3.2 Keywords Sugeridas Filtradas (RELEVANTES)
- posicionamiento seo local (590 vol, dif 25) - Relevancia: 85%
- especialista seo local (320 vol, dif 15) - Relevancia: 78%

## 3.3 Sinónimos Naturales (COBERTURA COMPLETA)
- agencia seo tienda online (90 vol, dif 45) - Sinónimo: 95%
- seo tienda online (90 vol, dif 49) - Sinónimo: 92%
```

## ✅ **Beneficios Nueva Metodología**

1. **Keywords Probadas**: Si competencia rankea, sabemos que funcionan
2. **Intención Validada**: Eliminamos keywords irrelevantes
3. **Agrupación Estratégica**: Una URL por cluster = no canibalización  
4. **Foco Competitivo**: Atacamos donde competencia está débil
5. **ROI Mayor**: Keywords con volumen real y oportunidad comprobada
6. **Cobertura Completa**: Sinónimos naturales capturan lenguaje real usuarios

Esta metodología **garantiza keywords rankeables** porque están **validadas por el mercado real** y **cubren el lenguaje natural** que usan los usuarios target.