# Content Improve

Aplica mejoras automáticas al contenido basadas en análisis de entropía de Shannon, gaps de entidades, y optimización semántica.

## Usage

```
/content-improve [archivo-contenido] [archivo-analisis] [nivel-mejoras]
```

## Arguments

- `archivo-contenido`: Archivo MD del contenido a mejorar (generado con /generate-content)
- `archivo-analisis`: Archivo JSON del análisis previo (generado con /content-analyze)
- `nivel-mejoras`: Profundidad de las mejoras aplicadas
  - `quick`: Solo fixes críticos con alto impacto (5-10 min)
  - `deep`: Mejoras comprehensivas de estructura y semántica (15-25 min)
  - `expert`: Reescritura parcial con análisis competitivo avanzado (30-45 min)

## Examples

```bash
# Mejoras rápidas basadas en análisis previo
/content-improve contenido/seo-shopify-blog-content.md analisis/seo-shopify-content-analysis.json quick

# Mejoras comprehensivas
/content-improve contenido/agencia-seo-landing.md analisis/agencia-seo-analysis.json deep

# Mejoras nivel experto con reescritura
/content-improve contenido/marketing-digital-guide.md analisis/marketing-digital-analysis.json expert
```

## Features

### Mejoras Automáticas Basadas en Entropía

- **Over-optimization fixes**: Diversificar vocabulario en secciones con H(X) < 2.5
- **Thin content enhancement**: Expandir secciones con baja diversidad léxica
- **Keyword integration**: Mejorar naturalidad de keywords con entropía contextual
- **Structural variety**: Variar estructuras repetitivas detectadas por entropía

### Optimización de Entidades

- **Critical entity insertion**: Añadir entidades que usa 80%+ de competidores
- **Contextual integration**: Insertar entidades de forma natural en narrativa existente
- **Authority enhancement**: Mejorar distribución de entidades high/medium/low authority
- **Co-occurrence optimization**: Aplicar patrones de entidades que aparecen juntas

### Mejoras Semánticas Inteligentes

- **LSI keyword expansion**: Añadir términos semánticamente relacionados
- **Semantic bridging**: Mejorar cohesión entre secciones no conectadas
- **Intent alignment**: Alinear mejor contenido con intención de búsqueda
- **Topic depth**: Expandir subtemas identificados en análisis competitivo

## Tipos de Mejoras por Nivel

### Quick Fixes (5-10 minutos)
```json
{
  "entropy_fixes": [
    "Replace repeated words with synonyms",
    "Fix keyword stuffing in critical sections",
    "Add variety to sentence structures"
  ],
  "entity_additions": [
    "Insert 3-5 critical missing entities",
    "Fix over-mentioned entities (reduce frequency)",
    "Add context to technical terms"
  ],
  "semantic_improvements": [
    "Add missing LSI keywords in natural contexts",
    "Fix semantic gaps between sections",
    "Improve transition sentences"
  ]
}
```

### Deep Improvements (15-25 minutos)
```json
{
  "structural_enhancements": [
    "Rewrite low-entropy sections with diverse vocabulary",
    "Add new subsections for comprehensive topic coverage",
    "Integrate entity patterns from successful competitors"
  ],
  "content_expansion": [
    "Add specific examples with entities and metrics",
    "Expand thin sections with valuable information",
    "Create better narrative flow between concepts"
  ],
  "advanced_optimization": [
    "Apply semantic clustering for better organization",
    "Optimize entity co-occurrence patterns",
    "Balance authority entity distribution"
  ]
}
```

### Expert Level (30-45 minutos)
```json
{
  "comprehensive_rewrite": [
    "Partial section rewrites for optimal entropy",
    "Advanced entity integration with storytelling",
    "Competitive gap closure with unique angles"
  ],
  "strategic_improvements": [
    "Apply competitor content patterns that work",
    "Create unique entity combinations not used by competitors",
    "Develop topic authority through comprehensive coverage"
  ]
}
```

## Metodología de Mejoras

### 1. Análisis de Prioridades
```python
def prioritize_improvements(analysis_data):
    improvements = []
    
    # Critical fixes (impacto >10 puntos en score)
    if analysis_data['entropy']['low_sections']:
        improvements.append({
            'type': 'entropy_fix',
            'priority': 'critical',
            'impact': 15,
            'effort': 'low'
        })
    
    # High impact entity additions
    for entity in analysis_data['entities']['critical_missing']:
        if entity['competitor_usage'] > 0.8:
            improvements.append({
                'type': 'entity_addition',
                'entity': entity,
                'priority': 'high',
                'impact': 12,
                'effort': 'medium'
            })
    
    return sorted(improvements, key=lambda x: x['impact']/x['effort'], reverse=True)
```

### 2. Aplicación Contextual de Mejoras
```python
def apply_contextual_improvements(content, improvements, content_type):
    
    if content_type == "blog-post":
        # Mejoras narrativas
        improved_content = apply_narrative_improvements(content, improvements)
        
    elif content_type == "landing-page":
        # Mejoras orientadas a conversión
        improved_content = apply_conversion_improvements(content, improvements)
    
    # Validar que mejoras mantienen tono original
    return validate_tone_consistency(improved_content, content)
```

### 3. Integración Natural de Entidades
```python
def integrate_missing_entity(content, entity, context):
    integration_options = [
        {
            'method': 'case_study_enhancement',
            'naturalness': 0.9,
            'location': find_relevant_case_study(content, entity)
        },
        {
            'method': 'technical_expansion', 
            'naturalness': 0.8,
            'location': find_technical_section(content, entity)
        },
        {
            'method': 'example_integration',
            'naturalness': 0.7,
            'location': find_example_opportunity(content, entity)
        }
    ]
    
    best_integration = max(integration_options, key=lambda x: x['naturalness'])
    return apply_integration_method(content, entity, best_integration)
```

## Output Files

El comando genera múltiples versiones y reportes:

```
contenido/
├── [proyecto]-content-improved.md        # Contenido mejorado principal
├── [proyecto]-content-diff.md            # Comparativa antes/después 
├── [proyecto]-improvements-applied.json  # Log detallado de cambios
└── [proyecto]-performance-comparison.json # Scores antes vs después

analisis/
├── [proyecto]-improvement-report.md      # Informe de mejoras aplicadas
├── [proyecto]-entropy-comparison.json    # Comparativa entropía before/after
└── [proyecto]-score-improvement.json     # Mejora en scores totales
```

## Validación de Mejoras

### Métricas de Control de Calidad
- **Entropy improvement**: Verificar que entropía se mantiene en rangos óptimos
- **Entity balance**: Asegurar distribución natural de entidades añadidas
- **Tone consistency**: Mantener estilo y tono del contenido original
- **Keyword density**: Evitar over-optimization al añadir términos
- **Readability**: Mantener o mejorar legibilidad del contenido

### Scores de Validación
```json
{
  "improvement_validation": {
    "content_score_delta": "+12 puntos",
    "entropy_optimization": "3 secciones mejoradas", 
    "entities_added": "7 críticas, 12 complementarias",
    "semantic_coherence": "+0.15 puntos",
    "tone_preservation": "95% consistencia mantenida"
  }
}
```

## Alertas y Warnings

- ⚠️ **Major Rewrites**: Avisar cuando cambios >30% del contenido
- ⚠️ **Tone Shift Risk**: Cuando mejoras pueden alterar estilo original  
- ⚠️ **Over-Entity**: Prevenir saturación excesiva de entidades
- ⚠️ **Keyword Stuffing**: Detectar density no natural tras mejoras
- ⚠️ **Length Changes**: Avisar cambios significativos en longitud

## Integration con Workflow

### Auto-mejoras post-análisis
```bash
# Análisis + mejoras automáticas
/content-analyze contenido/proyecto.md "keywords" deep --auto-improve

# Equivale a:
/content-analyze contenido/proyecto.md "keywords" deep
/content-improve contenido/proyecto.md analisis/proyecto-analysis.json quick
```

### Chain completo de optimización
```bash
# Workflow completo: generación → análisis → mejoras
/generate-content briefs/proyecto.json
/content-analyze contenido/proyecto-content.md "keywords" deep  
/content-improve contenido/proyecto-content.md analisis/proyecto-analysis.json deep
```

## Performance Expectations

- **Quick fixes**: 85% de mejoras críticas aplicadas
- **Deep improvements**: Score general +15-25 puntos
- **Expert level**: Score general +25-40 puntos con reescrituras

*Las mejoras mantienen la integridad del contenido original mientras optimizan sistemáticamente para mejor rendimiento SEO basado en análisis científico.*