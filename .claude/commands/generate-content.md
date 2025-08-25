# Generate Content

Genera contenido SEO final basado en un briefing de contenido validado.

## Usage

```
/generate-content [briefing-file] [output-format] [options]
```

## Arguments

- `briefing-file`: Archivo JSON del briefing de contenido (generado con /content-brief)
- `output-format`: Formato de salida del contenido
  - `markdown`: Contenido en formato Markdown (default)
  - `html`: Contenido en HTML con meta tags
  - `wordpress`: Contenido optimizado para WordPress
  - `both`: Genera tanto MD como HTML
- `options`: Opciones adicionales
  - `--auto-analyze`: Ejecuta automáticamente análisis completo post-generación
  - `--auto-improve`: Aplica mejoras automáticas después del análisis

## Examples

```bash
# Generar contenido en Markdown
/generate-content content-briefs/agencia-seo-local-landing.json markdown

# Generar en HTML con meta tags
/generate-content content-briefs/agencia-seo-local-landing.json html

# Generar ambos formatos
/generate-content content-briefs/agencia-seo-local-landing.json both

# Flujo completo: generar + analizar + mejorar automáticamente
/generate-content content-briefs/seo-shopify-blog.json markdown --auto-analyze --auto-improve
```

## Features

- **Contenido SEO optimizado** siguiendo briefing al 100%
- **Estructura headings** exacta con keywords integradas
- **PAA integrado** como secciones H2 principales
- **Meta tags** completos y optimizados
- **CTAs estratégicos** en ubicaciones específicas
- **Enlaces internos** y externos sugeridos
- **Schema markup** JSON-LD incluido
- **Densidad keywords** controlada automáticamente
- **Tono personalizado** según contexto proporcionado
- **Enfoque adaptativo** según tipo de contenido

### Detección automática de estilo:

**Blog Post detectado → Modo Narrativo:**
- Storytelling con casos reales específicos
- Tono conversacional y experiencias personales
- Transiciones fluidas entre secciones
- Menos listas, más párrafos conectados
- CTAs integrados naturalmente en la narrativa
- Estructura: Introducción con historia → Desarrollo narrativo → Casos específicos → Conclusión motivacional

**Landing Page detectado → Modo Conversión:**
- Enfoque orientado a beneficios y resultados
- Estructura clara con elementos de confianza
- CTAs prominentes y persuasivos
- Pruebas sociales destacadas
- Optimización para acción inmediata

## Output

Genera archivos optimizados listos para publicar:

```
contenido/
├── [proyecto]-[tipo]-content.md      # Contenido principal
├── [proyecto]-[tipo]-meta.html       # Meta tags y schema
├── [proyecto]-[tipo]-headings.md     # Estructura headings
└── [proyecto]-[tipo]-checklist.md    # Checklist final SEO
```

## Workflow Integrado

### **🔬 Flujo Automático Con Cálculos Reales**

Cuando se usa `--auto-analyze` y `--auto-improve`:

1. **Generación:** Crea contenido basado en briefing
2. **Análisis REAL:** Ejecuta cálculos matemáticos verificables:
   ```bash
   # Se ejecutan automáticamente comandos bash reales:
   wc -w contenido/[proyecto]-content.md
   grep -i "[keyword]" contenido/[proyecto]-content.md | wc -l
   tr ' ' '\n' < contenido/[proyecto]-content.md | sort | uniq -c | awk '[shannon_formula]'
   grep -i "entidades_criticas" contenido/[proyecto]-content.md | wc -l
   ```
3. **Scoring matemático:** Aplicación de fórmulas verificables con datos reales
4. **Mejoras basadas en números:** Solo si los cálculos indican gaps específicos
5. **Re-cálculo de validación:** Comandos bash ejecutados nuevamente para confirmar

**Timeline:** 15-25 minutos + tiempo de cálculos reales (2-4 min adicionales)
**Garantía:** Cero estimaciones, solo matemáticas verificables

### **Output del Flujo Completo**
```
contenido/
├── [proyecto]-content-v1.md           # Versión inicial generada
├── [proyecto]-content-final.md        # Versión final mejorada
├── [proyecto]-meta.html               # Meta tags y schema
├── [proyecto]-checklist.md            # Checklist SEO completado

analisis/
├── [proyecto]-content-analysis.json   # Análisis completo técnico con datos reales
├── [proyecto]-content-report.md       # Informe ejecutivo con scores calculados
├── [proyecto]-commands-log.txt         # LOG COMPLETO de comandos bash ejecutados
├── [proyecto]-calculos-reales.md       # Trazabilidad matemática completa
├── [proyecto]-improvements-applied.md  # Log de mejoras basadas en números
└── [proyecto]-score-comparison.json    # Before/After con deltas calculados
```

## Validation

Antes de generar, valida automáticamente:
- ✅ Densidad de keywords dentro de rangos
- ✅ Estructura headings correcta  
- ✅ PAA integradas como H2
- ✅ CTAs en ubicaciones especificadas
- ✅ Longitud dentro de objetivos
- ✅ Tono de voz consistente

### **Post-Generación (si --auto-analyze)**
- ✅ Content Score >75/100 (objetivo mínimo)
- ✅ Entity coverage >80% de críticas
- ✅ Entropía Shannon en rangos óptimos
- ✅ Semantic coherence >0.6
- ✅ Sin alertas críticas de over-optimization