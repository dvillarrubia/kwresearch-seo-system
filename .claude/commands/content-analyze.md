# Content Analyze

Realiza análisis semántico avanzado del contenido generado, incluyendo similaridad semántica, entropía de Shannon, análisis de entidades y scoring tipo MarketMuse.

## Usage

```
/content-analyze [archivo-contenido] [keywords-target] [nivel-analisis]
```

## Arguments

- `archivo-contenido`: Archivo MD del contenido a analizar (generado con /generate-content)
- `keywords-target`: Keywords principales separadas por comas (e.g., "seo shopify,seo para ecommerce,posicionamiento shopify")
- `nivel-analisis`: Profundidad del análisis
  - `basic`: Análisis estándar de keywords y estructura
  - `deep`: Incluye entropía, entidades y análisis semántico completo
  - `competitor`: Análisis comparativo vs top 3 competidores SERP + Shannon competitivo

## Examples

```bash
# Análisis básico
/content-analyze contenido/seo-shopify-blog-content.md "seo shopify,seo para ecommerce" basic

# Análisis completo con entropía y entidades
/content-analyze contenido/agencia-seo-landing-content.md "agencia seo,consultoria seo" deep

# Análisis comparativo vs competencia
/content-analyze contenido/seo-shopify-blog-content.md "seo shopify" competitor
```

## Features

### 🔬 **CÁLCULOS MATEMÁTICOS REALES**
**IMPORTANTE**: Este comando ejecuta SOLO cálculos reales mediante comandos bash. Cero estimaciones o simulaciones.

### Análisis Semántico Core
- **Keyword Density Real**: `grep -i "keyword" archivo.md | wc -l` / `wc -w archivo.md`
- **Word Count Verificable**: Conteo exacto con `wc -w` y `wc -c`
- **Frequency Analysis**: `tr ' ' '\n' < archivo.md | sort | uniq -c | sort -nr`
- **LSI Detection**: Búsqueda real de términos relacionados con `grep` patterns

### Entropía de Shannon - Cálculo Matemático Real + Análisis Competitivo
```bash
# Comando real ejecutado:
tr ' ' '\n' < archivo.md | grep -v '^$' | sort | uniq -c | \
awk '{freq[$2]=$1; total+=$1} END {
  for(word in freq) {
    p = freq[word]/total;
    entropy += -p * log(p)/log(2)
  }
  print entropy
}'

# Análisis competitivo automático (nivel: competitor):
# 1. Extrae contenido de top 3 competidores en SERP
# 2. Calcula entropía Shannon de cada competidor
# 3. Compara nuestro resultado vs promedio competitivo
# 4. Determina si somos "superior", "igual" o "inferior"
```
- **H(X) = -Σ p(xi) * log2(p(xi))**: Fórmula aplicada con datos reales
- **Vocabulario único**: `sort | uniq | wc -l`
- **Diversidad léxica**: Ratio calculado matemáticamente
- **🆚 Análisis competitivo**: Comparación automática vs competencia real
- **Scoring relativo**: Bonus/penalización según posición competitiva

### Análisis de Entidades - Conteo Verificable
```bash
# Entidades críticas - conteo real:
grep -i "google analytics\|search console\|core web vitals" archivo.md | wc -l
grep -i "schema markup\|seo manager\|shopify plus" archivo.md | wc -l
```
- **Coverage Real**: Entidades presentes / Entidades requeridas
- **Menciones Exactas**: Conteo con `grep -c` por entidad
- **Co-occurrence**: `grep` patterns para entidades que aparecen juntas

### Content Scoring - Fórmulas Matemáticas Verificables
- **Keyword Score**: (menciones_reales / palabras_totales) vs rangos óptimos
- **Entity Score**: (entidades_presentes / entidades_críticas) * 100
- **Distribution Score**: Presencia en H1, H2s, párrafos (boolean verificable)
- **Shannon Score**: H(X) normalizado por log2(vocabulario_único)

## Output Files

El análisis genera múltiples archivos en la carpeta `analisis/`:

```
analisis/
├── [proyecto]-content-analysis.json           # Datos completos análisis (máquina)
├── [proyecto]-content-report.md               # Informe ejecutivo (humano)
├── [proyecto]-semantic-scores.json           # Scores detallados por sección
├── [proyecto]-entities-analysis.json         # Análisis completo de entidades
├── [proyecto]-entropy-report.json            # Mediciones entropía Shannon
├── [proyecto]-shannon-competitive.json       # Análisis Shannon vs competencia
├── [proyecto]-competitor-content/            # Contenido extraído competidores
│   ├── competitor_1_content.txt
│   ├── competitor_2_content.txt
│   └── competitor_3_content.txt
├── [proyecto]-improvements-plan.md           # Plan de mejoras específicas
└── [proyecto]-competitor-gaps.json           # Gaps vs competencia (si aplica)
```

## Métricas Clave

### Content Score Breakdown (0-100)
- **Keyword Optimization** (30%): Densidad, distribución, variaciones naturales
- **Entity Coverage** (25%): Presencia de entidades críticas del topic  
- **Semantic Coherence** (20%): Cohesión semántica + **Shannon competitivo**
- **Content Depth** (15%): Profundidad vs longitud del contenido
- **Topic Authority** (10%): Cobertura completa subtemas relacionados

### 🆚 Shannon Competitivo (incluido en Semantic Coherence)
- **Superior** (+0.5+ bits vs competencia): +2 puntos bonus
- **Ligeramente Superior** (+0.2 a +0.5 bits): +1 punto bonus
- **Igual** (-0.2 a +0.2 bits): Sin cambios
- **Inferior** (-0.2 a -0.5 bits): -1 punto penalización  
- **Muy Inferior** (-0.5+ bits): -3 puntos penalización

### Alertas Automáticas
- ⚠️ **Low Keyword Density**: <0.8% o >2.5% para keyword principal
- ⚠️ **Missing Critical Entities**: Entidades que usa 80%+ de competencia
- ⚠️ **High Entropy Sections**: Secciones con diversidad léxica excesiva
- ⚠️ **Low Semantic Similarity**: Secciones <0.6 similarity vs topic
- ⚠️ **Thin Content Detected**: Secciones con contenido superficial
- 🆚 **Shannon Inferior**: Entropía menor que competencia en >0.2 bits
- 🆚 **Competitive Entropy Warning**: Ranking Shannon 3º o inferior vs competencia

## Integración con Flujo

### Post-generación automática
Cuando se ejecuta `/generate-content`, automáticamente se puede ejecutar análisis:

```bash
# Generación + Análisis automático
/generate-content content-briefs/proyecto.json both --auto-analyze

# Equivale a:
/generate-content content-briefs/proyecto.json both
/content-analyze contenido/proyecto-content.md "[keywords-from-brief]" deep
```

### Recomendaciones Accionables
El informe incluye acciones específicas ordenadas por impacto:

1. **High Impact - Quick Fixes**: Cambios que mejoran score >5 puntos
2. **Medium Impact - Content Additions**: Párrafos adicionales sugeridos  
3. **Low Impact - Refinements**: Mejoras menores de flujo y estructura

## Advanced Features

### Comparación Competitiva (nivel: competitor)
- Análisis automático del top 3 en SERP para keywords target
- Identificación de entidades, topics y subtemas que usan
- Gap analysis específico: qué nos falta vs qué tenemos único
- Entity co-occurrence patterns en contenido que rankea bien

### Análisis Temporal
- Comparación vs versiones previas del mismo contenido
- Tracking de mejoras en scores después de optimizaciones
- Historial de cambios en entity coverage y semantic similarity

### Predicción de Rendimiento
- Score predictor basado en análisis de contenido que rankea bien
- Estimación probabilística de ranking potencial
- Recomendaciones de longitud óptima basadas en competencia

## Validation

Antes de generar el análisis, valida automáticamente:
- ✅ Archivo de contenido existe y es legible
- ✅ Keywords target están bien formateadas  
- ✅ Nivel de análisis es válido
- ✅ Contenido tiene estructura mínima (H1, H2s, párrafos)
- ✅ Longitud suficiente para análisis meaningful (>500 palabras)

## 🔒 **GARANTÍA DE CÁLCULOS REALES**

### Verificación Automática
```bash
# Cada análisis genera trazabilidad completa:
echo "=== CÁLCULOS BASH EJECUTADOS ===" > analisis/[proyecto]-commands-log.txt
echo "Fecha: $(date)" >> analisis/[proyecto]-commands-log.txt
echo "Archivo: [archivo-contenido]" >> analisis/[proyecto]-commands-log.txt

# Todos los comandos se registran:
echo "COMANDO: wc -w [archivo]" >> analisis/[proyecto]-commands-log.txt
wc -w [archivo] | tee -a analisis/[proyecto]-commands-log.txt

echo "COMANDO: grep -i '[keyword]' [archivo] | wc -l" >> analisis/[proyecto]-commands-log.txt
grep -i '[keyword]' [archivo] | wc -l | tee -a analisis/[proyecto]-commands-log.txt
```

### Anti-Simulación
- **Error si no hay comandos bash**: Análisis falla si detecta números no calculados
- **Trazabilidad obligatoria**: Cada número debe tener origen verificable
- **Comandos reproducibles**: Log completo para replicar cualquier cálculo

## Performance

- **Análisis básico**: 30-60 segundos
- **Análisis deep**: 2-4 minutos  
- **Análisis competitor**: 5-8 minutos (incluye scraping SERP)

*El análisis competitor requiere conexión a internet para obtener data de competidores.*