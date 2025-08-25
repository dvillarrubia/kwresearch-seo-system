# Workflow Completo SEO

Ejecuta el flujo completo de investigación, briefing, generación, análisis y mejoras automáticas en una sola operación.

## Usage

```
/workflow-completo [keyword-principal] [tipo-contenido] [nivel-optimizacion]
```

## Arguments

- `keyword-principal`: Keyword principal para investigación (e.g., "seo shopify", "agencia seo madrid")
- `tipo-contenido`: Tipo de contenido a generar
  - `blog-post`: Artículo narrativo de blog
  - `landing-page`: Página comercial optimizada para conversión
  - `service-page`: Página de servicio específico
  - `guide`: Guía completa/tutorial extenso
- `nivel-optimizacion`: Profundidad del proceso de optimización
  - `standard`: Investigación + Generación + Análisis basic
  - `advanced`: Investigación + Generación + Análisis deep + Mejoras quick
  - `expert`: Investigación + Generación + Análisis competitor + Mejoras deep

## Examples

```bash
# Workflow estándar para blog post
/workflow-completo "seo shopify" blog-post standard

# Workflow avanzado con mejoras automáticas
/workflow-completo "agencia seo madrid" landing-page advanced

# Workflow experto con análisis competitivo completo
/workflow-completo "marketing digital para ecommerce" guide expert
```

## Proceso Automatizado

### **Nivel Standard (15-20 minutos)**
1. **Investigación SEO** (`/kw-research`)
   - Análisis SERP y competencia
   - Extracción keywords secundarias
   - Identificación PAA y gaps
   
2. **Briefing Enriquecido** (`/content-brief`)
   - Estructura basada en datos reales
   - Audiencia y tono específicos
   - Contexto competitivo integrado
   
3. **Generación de Contenido** (`/generate-content`)
   - Contenido optimizado 2500-3500 palabras
   - Keywords integradas naturalmente
   - Estructura SEO-friendly
   
4. **Análisis Basic** (`/content-analyze`)
   - Keyword optimization score
   - Entity coverage básico
   - Métricas de calidad fundamentales

### **Nivel Advanced (25-35 minutos)**
Incluye todo lo del nivel Standard, más:

5. **🔬 Análisis Profundo Con Cálculos Reales**
   ```bash
   # Comandos bash ejecutados automáticamente:
   wc -w contenido/[keyword]-content.md
   grep -i "[keyword]" contenido/[keyword]-content.md | wc -l
   tr ' ' '\n' < contenido/[keyword]-content.md | sort | uniq -c | awk '[shannon_formula]'
   grep -i "entidades_criticas" contenido/[keyword]-content.md | wc -l
   ```
   - Entropía de Shannon con fórmula H(X) = -Σ p(xi) * log2(p(xi))
   - Densidades de keywords calculadas matemáticamente
   - Entity coverage con conteos verificables
   
6. **Mejoras Basadas en Números Reales**
   - Fixes aplicados solo si los cálculos lo justifican
   - Optimización guiada por densidades exactas calculadas
   - Integración de entidades basada en gaps numéricos verificables

### **Nivel Expert (40-60 minutos)**
Incluye todo lo del nivel Advanced, más:

7. **Análisis Competitivo Completo**
   - Benchmarking vs top 3 competidores
   - Content gap analysis exhaustivo
   - Patterns de éxito identificados
   
8. **Mejoras Deep**
   - Reescrituras parciales de secciones
   - Optimización semántica avanzada
   - Unique value proposition enhancement

## Output Completo

El workflow genera una estructura completa de archivos:

```
[proyecto]/
├── investigacion/
│   ├── [keyword]-briefing.md           # Investigación SEO inicial
│   └── [keyword]-serp-analysis.json    # Datos SERP estructurados
│
├── content-briefs/
│   └── [keyword]-[tipo].json           # Briefing enriquecido
│
├── contenido/
│   ├── [keyword]-content-v1.md         # Primera versión generada
│   ├── [keyword]-content-final.md      # Versión final optimizada
│   ├── [keyword]-meta.html             # Meta tags y schema
│   └── [keyword]-checklist.md          # Checklist SEO completado
│
├── analisis/
│   ├── [keyword]-content-analysis.json # Análisis técnico con datos reales
│   ├── [keyword]-content-report.md     # Informe ejecutivo con scores calculados
│   ├── [keyword]-commands-log.txt      # LOG COMPLETO comandos bash ejecutados
│   ├── [keyword]-calculos-reales.md    # Trazabilidad matemática detallada
│   ├── [keyword]-improvements-plan.md  # Mejoras aplicadas basadas en números
│   └── [keyword]-score-evolution.json  # Evolución calculada del score
│
└── entregables/
    ├── [keyword]-final-content.md      # Contenido listo para publicar
    ├── [keyword]-seo-report.pdf        # Informe cliente (si aplicable)
    └── [keyword]-implementation.md     # Guía de implementación
```

## Métricas de Éxito por Nivel

### **Standard - Objetivos Mínimos**
- Content Score: >70/100
- Keyword optimization: >20/30
- Entity coverage: >60%
- Tiempo total: <20 minutos

### **Advanced - Objetivos Recomendados**  
- Content Score: >80/100
- Keyword optimization: >25/30
- Entity coverage: >80%
- Semantic coherence: >0.6
- Tiempo total: <35 minutos

### **Expert - Objetivos Premium**
- Content Score: >85/100
- Keyword optimization: >27/30
- Entity coverage: >90%
- Semantic coherence: >0.7
- Competitive advantage: >7/10
- Tiempo total: <60 minutos

## Configuración Avanzada

### **Variables de Entorno**
```bash
# Configurar nivel de detalle en logs
export SEO_WORKFLOW_VERBOSE=true

# Configurar análisis competitivo automático
export AUTO_COMPETITOR_ANALYSIS=true

# Configurar threshold de calidad mínimo
export MIN_CONTENT_SCORE=75
```

### **Personalización por Industria**
```bash
# E-commerce / Shopify
/workflow-completo "seo shopify" blog-post advanced --industry=ecommerce

# Marketing Agencies  
/workflow-completo "agencia seo" landing-page expert --industry=agency

# SaaS / Tech
/workflow-completo "software crm" guide advanced --industry=saas
```

## Validaciones y Control de Calidad

### **Checkpoints Automáticos**
Durante el workflow se ejecutan validaciones en cada paso:

1. **Post-investigación**: Mínimo 15 keywords secundarias identificadas
2. **Post-briefing**: Estructura H2 con PAA integradas
3. **Post-generación**: Longitud 2500+ palabras, density dentro de rangos
4. **Post-análisis**: Content score >threshold configurado
5. **Post-mejoras**: Validación de mejoras aplicadas exitosamente

### **Rollback Automático**
Si cualquier paso falla:
- Mantener versiones anteriores funcionando
- Log detallado del error para debugging
- Opción de continuar workflow desde último paso exitoso

## Integración con Monitoring

### **Métricas de Performance**
El workflow trackea automáticamente:
- Tiempo de ejecución por paso
- Scores de calidad conseguidos
- Número de mejoras aplicadas
- Success rate por tipo de contenido

### **Reporting Automático**
```bash
# Ver estadísticas del último mes
/workflow-stats --period=30d

# Comparar performance por tipo de contenido
/workflow-stats --breakdown=content-type

# Analizar evolución de scores
/workflow-stats --metric=content-score --trend
```

## Casos de Uso Típicos

### **Agencia SEO - Producción en Escala**
```bash
# Batch de contenido para cliente
/workflow-completo "seo local barcelona" landing-page expert
/workflow-completo "posicionamiento web barcelona" blog-post advanced  
/workflow-completo "agencia seo barcelona" service-page expert
```

### **Ecommerce - Content Marketing**
```bash
# Serie de guías producto
/workflow-completo "seo shopify dropshipping" guide advanced
/workflow-completo "optimizar tienda online" blog-post advanced
/workflow-completo "aumentar ventas ecommerce" guide expert
```

### **SaaS - Lead Generation**
```bash
# Contenido educativo + comercial
/workflow-completo "software gestion proyectos" guide advanced
/workflow-completo "herramientas productividad" blog-post standard
/workflow-completo "crm para startups" landing-page expert
```

---

**Resultado:** Sistema completo end-to-end que automatiza la creación de contenido SEO de alta calidad con validación científica y mejoras automáticas, reduciendo tiempo de producción de 6-8 horas a 20-60 minutos dependiendo del nivel elegido.