# Metodología: Detección Automática de Tipo de Contenido

**Objetivo:** Determinar automáticamente si el contenido debe ser **narrativo** (blog post) o **orientado a conversión** (landing page) basado en la intención de búsqueda y objetivos.

---

## 🎯 **Criterios de Detección**

### **Blog Post → Modo Narrativo**

**Indicadores primarios:**
- **Tipo especificado:** `"tipo_contenido": "blog-post"`
- **Intención búsqueda:** "informacional", "navegacional"
- **Keywords:** Incluyen "cómo", "qué es", "guía", "tutorial"
- **Objetivo:** Educación, autoridad, generación leads indirecta

**Indicadores secundarios:**
- **Competencia SERP:** Dominada por contenido educativo/informativo
- **People Also Ask:** Preguntas fundamentales y educativas
- **Customer Journey:** Awareness y consideration principalmente
- **Long-tail presence:** Muchas variaciones de pregunta

### **Landing Page → Modo Conversión**

**Indicadores primarios:**
- **Tipo especificado:** `"landing-page"`, `"service-page"`
- **Intención búsqueda:** "comercial", "transaccional"
- **Keywords:** Incluyen "agencia", "servicio", "empresa", "contratar"
- **Objetivo:** Conversión directa, generación leads inmediata

**Indicadores secundarios:**
- **Competencia SERP:** Dominada por páginas comerciales
- **CPC alto:** >5€ indica intención comercial fuerte
- **Customer Journey:** Decision y action principalmente
- **Local intent:** Búsquedas con ubicación geográfica

---

## 📝 **Proceso de Detección Automática**

### **Paso 1: Análisis del briefing**
```javascript
function detectarTipoContenido(briefing) {
  // Factor 1: Tipo explícito (peso: 40%)
  if (briefing.tipo_contenido === "blog-post") return "narrativo";
  if (briefing.tipo_contenido === "landing-page") return "conversion";
  
  // Factor 2: Intención keyword (peso: 30%)
  const intencion = briefing.keyword_data.keyword_principal.intencion;
  if (intencion === "informacional") return "narrativo";
  if (intencion === "comercial") return "conversion";
  
  // Factor 3: Análisis keyword (peso: 20%)
  const keyword = briefing.keyword_data.keyword_principal.keyword;
  if (contienePalabrasNarrativas(keyword)) return "narrativo";
  if (contienePalabrasComerciales(keyword)) return "conversion";
  
  // Factor 4: Análisis SERP (peso: 10%)
  if (competenciaDominantementeEducativa(briefing.analisis_serp)) return "narrativo";
  
  return "narrativo"; // Default para informacional
}
```

### **Paso 2: Configuración específica**

**Para Blog Post Narrativo:**
```json
{
  "enfoque": "narrativo",
  "metodologia": "blog-post-narrativo.md",
  "template": "blog-post-brief-template.json",
  "estructura": {
    "introduccion": "Historia específica + identificación",
    "desarrollo": "Casos reales integrados",
    "conclusion": "Transformación + motivación"
  },
  "tono": {
    "estilo": "conversacional + storytelling",
    "primera_persona": true,
    "casos_especificos": "obligatorio",
    "listas_minimas": true
  }
}
```

**Para Landing Page Conversión:**
```json
{
  "enfoque": "conversion",
  "metodologia": "landing-page-conversion.md", 
  "template": "landing-page-brief-template.json",
  "estructura": {
    "introduccion": "Problema + solución + CTA",
    "desarrollo": "Beneficios + pruebas sociales",
    "conclusion": "Urgencia + CTA final"
  },
  "tono": {
    "estilo": "persuasivo + autoridad",
    "enfoque_beneficios": true,
    "ctas_prominentes": true,
    "pruebas_sociales": "obligatorio"
  }
}
```

---

## 🔍 **Señales Específicas**

### **Palabras clave narrativas**
```
Primarias: "cómo", "qué es", "guía", "tutorial", "aprende"
Secundarias: "consejos", "tips", "estrategias", "técnicas"
Long-tail: "cómo hacer X", "qué es Y", "guía para Z"
```

### **Palabras clave comerciales**
```
Primarias: "agencia", "servicio", "empresa", "consultora"
Secundarias: "contratar", "precio", "coste", "presupuesto"
Long-tail: "agencia X en Y", "empresa de Z", "servicio X"
```

### **Análisis PAA (People Also Ask)**
```
Narrativo: 
- "¿Qué es X?"
- "¿Cómo funciona Y?" 
- "¿Cuáles son los tipos de Z?"

Comercial:
- "¿Cuánto cuesta X?"
- "¿Dónde contratar Y?"
- "¿Qué empresa hace Z?"
```

---

## 🎨 **Adaptación del Briefing**

### **Cuando detectamos Blog Post:**

**Añadir automáticamente:**
```json
{
  "casos_especificos": [
    {
      "template": "nombre_especifico + contexto + antes/después"
    }
  ],
  "elementos_narrativos": [
    "Experiencias personales del autor",
    "Historias de transformación",
    "Insights únicos basados en experiencia"
  ],
  "estructura_narrativa": {
    "introduccion": "Historia que conecta con pain point",
    "desarrollo": "Casos integrados en explicaciones", 
    "conclusion": "Transformación + motivación"
  }
}
```

**Modificar CTAs:**
```json
{
  "ctas_estrategicos": [
    {
      "tipo": "lead_magnet",
      "integracion": "Surge naturalmente de historia"
    },
    {
      "tipo": "secondary", 
      "integracion": "Conectado con caso de éxito"
    }
  ]
}
```

### **Cuando detectamos Landing Page:**

**Añadir automáticamente:**
```json
{
  "elementos_conversion": [
    "Beneficios específicos destacados",
    "Pruebas sociales prominentes",
    "Garantías y risk reversal",
    "Urgencia/escasez cuando apropiado"
  ],
  "estructura_conversion": {
    "introduccion": "Problema + agitación + solución",
    "desarrollo": "Beneficios + características + pruebas",
    "conclusion": "Urgencia + CTA multiple"
  }
}
```

---

## ⚙️ **Implementación en Comandos**

### **En `/content-brief`:**
```bash
# El comando detecta automáticamente y ajusta el briefing
/content-brief seo-shopify blog-post

# Output incluirá:
{
  "tipo_contenido": "blog-post",
  "enfoque_narrativo": true,
  "metodologia_aplicada": "blog-post-narrativo.md"
}
```

### **En `/generate-content`:**
```bash
# Lee el briefing y aplica la metodología correspondiente
/generate-content content-briefs/seo-shopify-blog.json

# Si detecta "enfoque_narrativo": true
# → Aplica plantillas narrativas
# → Usa frases conversacionales  
# → Integra casos específicos
# → CTAs naturales
```

---

## 📊 **Validación Post-Generación**

### **Para contenido narrativo:**
- [ ] ¿Incluye al menos 3 casos específicos con nombres?
- [ ] ¿Usa tono conversacional ("Te voy a contar...")?
- [ ] ¿Las transiciones fluyen naturalmente?
- [ ] ¿Los CTAs surgen orgánicamente de la narrativa?
- [ ] ¿Evita exceso de listas y bullet points?

### **Para contenido comercial:**
- [ ] ¿Los beneficios están claramente destacados?
- [ ] ¿Los CTAs son prominentes y persuasivos?
- [ ] ¿Incluye elementos de confianza/autoridad?
- [ ] ¿La estructura guía hacia la conversión?
- [ ] ¿Responde objeciones principales?

---

**Resultado:** Detección automática que asegura que cada tipo de contenido reciba el enfoque editorial más efectivo para sus objetivos específicos.

*Esta metodología elimina contenido genérico asegurando que blog posts sean narrativos y engaging, mientras landing pages sean persuasivos y orientados a conversión.*