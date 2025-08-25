# 🗂️ Sistema de Agrupación Keywords por URL

## 🎯 Objetivo: Una URL = Un Cluster Temático

### **Principio Fundamental**
```
✅ Cada URL debe rankear para UN grupo coherente de keywords
❌ Evitar canibalización entre URLs del mismo sitio
✅ Maximizar relevancia temática por página
❌ No dispersar esfuerzo SEO en múltiples intenciones
```

## 📊 Criterios de Agrupación

### **1. Intención de Búsqueda (Peso: 50%)**
```
MISMO CLUSTER si intención coincide:
- Comercial + Comercial ✅
- Informacional + Informacional ✅  
- Transaccional + Transaccional ✅
- Navegacional + Navegacional ✅

CLUSTERS SEPARADOS si intención difiere:
- Comercial vs Informacional ❌
- Transaccional vs Navegacional ❌
```

### **2. Coherencia Temática (Peso: 30%)**
```
MISMO CLUSTER si tema específico coincide:
- "agencia seo local" + "consultora seo local" ✅
- "seo local madrid" + "seo local barcelona" ✅

CLUSTERS SEPARADOS si tema amplio:
- "seo local" vs "seo nacional" ❌
- "agencia seo" vs "curso seo" ❌
```

### **3. Tipo de Contenido (Peso: 20%)**
```
MISMO CLUSTER si formato compatible:
- Landing comercial + servicios relacionados ✅
- Blog informativo + guías relacionadas ✅

CLUSTERS SEPARADOS si formato diferente:
- Landing comercial vs Blog educativo ❌
- Página producto vs FAQ general ❌
```

## 🎯 Tipos de Clusters por URL

### **CLUSTER 1: Landing Page Comercial**
```
Intención: Comercial/Transaccional
Objetivo: Convertir visitantes en leads/clientes
Keywords tipo:
- "agencia seo local"
- "consultora seo local" 
- "empresa seo local"
- "contratar seo local"

URL ejemplo: /agencia-seo-local
Contenido: Servicios, precios, testimonios, CTA
```

### **CLUSTER 2: Blog Post Informacional**
```
Intención: Informacional
Objetivo: Educar y atraer tráfico top-funnel
Keywords tipo:
- "qué es seo local"
- "cómo hacer seo local"
- "beneficios seo local"
- "guía seo local"

URL ejemplo: /blog/que-es-seo-local-guia-completa
Contenido: Definiciones, tutoriales, ejemplos
```

### **CLUSTER 3: Página de Servicio Específico**
```
Intención: Comercial específica
Objetivo: Detallar servicio concreto
Keywords tipo:
- "optimización google my business"
- "gestión reseñas google"
- "link building local"

URL ejemplo: /servicios/optimizacion-google-my-business
Contenido: Servicio específico, proceso, casos
```

### **CLUSTER 4: Página Geográfica**
```
Intención: Navegacional/Local
Objetivo: Capturar búsquedas por ubicación
Keywords tipo:
- "agencia seo madrid"
- "consultora seo madrid"
- "posicionamiento web madrid"

URL ejemplo: /agencia-seo-madrid
Contenido: Servicios locales, casos zona, contacto
```

### **CLUSTER 5: FAQ/Preguntas**
```
Intención: Informacional específica
Objetivo: Responder dudas frecuentes
Keywords tipo:
- "cuánto cuesta seo local"
- "qué incluye seo local"
- "cuánto tiempo seo local"

URL ejemplo: /preguntas-frecuentes-seo-local
Contenido: Q&A optimizada para snippets
```

## ⚙️ Algoritmo de Clustering

### **Paso 1: Análisis de Intención**
```python
def analizar_intencion(keyword):
    if any(word in keyword for word in ['qué es', 'cómo', 'guía', 'tutorial']):
        return 'informacional'
    elif any(word in keyword for word in ['contratar', 'precio', 'coste']):
        return 'transaccional'  
    elif any(word in keyword for word in ['agencia', 'empresa', 'consultora']):
        return 'comercial'
    elif any(word in keyword for word in ['madrid', 'barcelona', 'valencia']):
        return 'navegacional'
    return 'comercial'  # default
```

### **Paso 2: Cálculo Similitud Temática**
```python
def similitud_tematica(kw1, kw2):
    palabras_comunes = set(kw1.split()) & set(kw2.split())
    total_palabras = len(set(kw1.split()) | set(kw2.split()))
    return len(palabras_comunes) / total_palabras
```

### **Paso 3: Agrupación por Clustering**
```python
clusters = []
for keyword in keywords_filtradas:
    cluster_asignado = False
    
    for cluster in clusters:
        if (keyword.intencion == cluster.intencion and 
            similitud_tematica(keyword.text, cluster.tema_principal) > 0.6):
            cluster.add_keyword(keyword)
            cluster_asignado = True
            break
    
    if not cluster_asignado:
        clusters.append(new_cluster(keyword))
```

## 📋 Output: Keywords Agrupadas

### **Ejemplo Práctico: "agencia seo local"**

```markdown
## 🎯 CLUSTER 1: Landing Comercial Principal
**URL objetivo:** /agencia-seo-local
**Intención:** Comercial/Transaccional  
**Palabras clave:**
- agencia seo local (880 vol, dif 15) - Principal
- consultora seo local (720 vol, dif 12) - Compatible  
- empresa seo local (650 vol, dif 18) - Compatible
- contratar seo local (320 vol, dif 20) - Transaccional compatible

**Justificación agrupación:** Todas keywords comerciales buscando providers de servicio SEO local. Pueden rankear en misma landing page sin canibalización.

## 📚 CLUSTER 2: Blog Educativo
**URL objetivo:** /blog/que-es-seo-local-guia-completa
**Intención:** Informacional
**Palabras clave:**
- qué es seo local (1200 vol, dif 22) - Principal
- cómo hacer seo local (890 vol, dif 25) - Compatible
- beneficios seo local (560 vol, dif 18) - Compatible
- guía seo local (480 vol, dif 20) - Compatible

**Justificación agrupación:** Keywords educativas para usuarios en fase awareness. Blog post extenso puede rankear para todas sin conflictos.

## 📍 CLUSTER 3: Páginas Geográficas  
**URL objetivo:** /agencia-seo-madrid
**Intención:** Navegacional/Local
**Palabras clave:**
- agencia seo madrid (3600 vol, dif 57) - Principal
- consultora seo madrid (720 vol, dif 12) - Compatible
- posicionamiento web madrid (720 vol, dif 75) - Compatible

**Justificación agrupación:** Todas incluyen modificador geográfico Madrid. Landing específica para esta ubicación.
```

## ✅ Beneficios Sistema Clustering

### **1. Eliminación Canibalización**
- Una URL por cluster = sin competencia interna
- Google entiende claramente qué página mostrar
- Mejor distribución de link juice interno

### **2. Maximización Relevancia**
- Contenido hiperenfocado en intención específica
- Mejor CTR por coincidencia con expectativa usuario
- Señales más claras para algoritmo Google

### **3. Optimización Recursos**
- Esfuerzo SEO concentrado por URL
- Menos páginas que optimizar y mantener
- ROI más claro por cluster

### **4. Estrategia Contenido Clara**
- Cada cluster = un tipo de contenido diferente
- Brief específico por URL objetivo
- Estructura lógica del sitio

## 🔄 Implementación en /kw-research

```markdown
## 🎲 3. CLUSTERS DE KEYWORDS (Por URL Objetivo)

### 3.1 Landing Page Comercial (/agencia-seo-local)
> **Para qué:** Convertir usuarios con intención comercial directa
> **Contenido:** Servicios, precios, testimonios, CTAs  
> **Keywords:** [tabla con keywords comerciales agrupadas]

### 3.2 Blog Post Educativo (/blog/seo-local-guia)  
> **Para qué:** Atraer tráfico informacional y educar audiencia
> **Contenido:** Guías, tutoriales, definiciones
> **Keywords:** [tabla con keywords informacionales agrupadas]

### 3.3 Páginas Geográficas (/seo-madrid, /seo-barcelona)
> **Para qué:** Capturar búsquedas locales específicas  
> **Contenido:** Servicios por zona, casos locales
> **Keywords:** [tabla con keywords navegacionales por ciudad]
```

Esta metodología **garantiza que cada keyword tenga su lugar óptimo** sin conflictos internos.