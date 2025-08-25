# 🔧 PROCESO DE ANÁLISIS CON DATAFORSEO

## 📋 Flujo de Análisis Completo

### FASE 1: RECOPILACIÓN DE DATOS INICIALES

#### 1.1 Keywords Research Base
```
herramientas_usar:
- google_keywords_ideas (keyword semilla)
- google_related_keywords (palabras relacionadas)
- google_keywords_suggestions (sugerencias)
- google_ads_search_volume (volúmenes reales)
```

#### 1.2 Análisis SERP Principal
```
herramientas_usar:
- serp_organic_live_advanced (SERP actual España)
- obtener_paa_questions (People Also Ask)
- obtener_related_searches (búsquedas relacionadas)
- obtener_serp_features (features presentes)
```

#### 1.3 Descubrimiento de Competidores (si no los proporcionan)
```
herramientas_usar:
- serp_organic_live_advanced (top 10 resultados)
- extraer dominios únicos
- google_domain_competitors (competidores adicionales)
```

### FASE 2: ANÁLISIS PROFUNDO

#### 2.1 Expansión de Keywords
```
para cada keyword_inicial:
  - google_keywords_ideas (expansión)
  - google_search_intent (análisis intención)
  - google_keyword_overview (métricas detalladas)
  - google_bulk_keyword_difficulty (dificultad)
```

#### 2.2 Análisis Competitivo
```
para cada competidor:
  - google_ranked_keywords (keywords que posicionan)
  - google_domain_rank_overview (métricas dominio)
  - backlinks_summary (perfil de enlaces)
  - instant_pages (análisis on-page de URLs top)
```

#### 2.3 Gap Analysis
```
herramientas_usar:
- google_domain_intersection (gaps entre competidores)
- google_page_intersection (oportunidades de página)
- comparar keywords_cliente vs keywords_competidores
```

### FASE 3: ANÁLISIS DE INTENCIÓN Y USUARIO

#### 3.1 Clustering por Intención
```
clasificar_keywords_por:
- informacional (how, what, guide, tips)
- comercial (best, review, comparison, vs)
- transaccional (buy, price, deal, discount)
- navegacional (brand + keyword)
```

#### 3.2 Análisis de Tendencias
```
herramientas_usar:
- google_trends_explore (tendencias temporales)
- dataforseo_trends_explore (datos históricos)
- identificar_estacionalidad
```

### FASE 4: ANÁLISIS SERP AVANZADO

#### 4.1 People Also Ask Completo
```
para keyword_principal:
- extraer_todas_paa_questions
- analizar_intencion_cada_paa
- generar_estructura_faq
```

#### 4.2 SERP Features Analysis
```
analizar_presencia:
- featured_snippets (oportunidad ranking 0)
- local_pack (intención local)
- images_pack (oportunidad imágenes)
- videos_pack (oportunidad video)
- shopping_results (intención comercial)
```

### FASE 5: GENERACIÓN DE INSIGHTS

#### 5.1 Análisis de Tono Competidores
```
para top_3_competidores:
- content_analysis_search (análisis de contenido)
- extraer_tono_y_estilo
- identificar_angulos_unicos
```

#### 5.2 Entidades Semánticas
```
herramientas_usar:
- content_analysis_summary (entidades principales)
- identificar_topics_relacionados
- mapear_autoridad_tematica
```

## 🛠 HERRAMIENTAS DATAFORSEO POR FASE

### Keywords Research
- `google_keywords_ideas` - Ideas de keywords
- `google_related_keywords` - Keywords relacionadas  
- `google_keywords_suggestions` - Sugerencias automáticas
- `google_ads_search_volume` - Volúmenes de búsqueda
- `google_keyword_overview` - Overview completo keyword
- `google_bulk_keyword_difficulty` - Dificultad en lote

### SERP Analysis  
- `serp_organic_live_advanced` - SERP en tiempo real
- Extraer PAA, Related Searches, SERP Features
- Análisis de intención por SERP

### Competitor Analysis
- `google_domain_competitors` - Competidores dominio
- `google_ranked_keywords` - Keywords competidores
- `google_domain_rank_overview` - Métricas dominio
- `google_domain_intersection` - Intersección dominios
- `google_page_intersection` - Intersección páginas

### Content Analysis
- `content_analysis_search` - Análisis contenido
- `content_analysis_summary` - Resumen contenido
- `instant_pages` - Análisis on-page

### Backlinks Analysis
- `backlinks_summary` - Resumen backlinks
- `backlinks_backlinks` - Backlinks detallados
- `backlinks_referring_domains` - Dominios referentes

### Trends Analysis
- `google_trends_explore` - Tendencias Google
- `dataforseo_trends_explore` - Tendencias DataForSEO
- `dataforseo_trends_demography` - Demografía

## 📊 PARÁMETROS ESPAÑA

```json
configuracion_spain = {
  "location_code": 2724,  // España
  "language_code": "es",  // Español
  "location_name": "Spain"
}
```

## 🔄 ORDEN DE EJECUCIÓN

1. **Keywords base** → `google_keywords_ideas`
2. **SERP principal** → `serp_organic_live_advanced` 
3. **Competidores** → extraer de SERP o usar proporcionados
4. **Expansión keywords** → `google_related_keywords`
5. **Volúmenes** → `google_ads_search_volume`
6. **Análisis competidores** → `google_ranked_keywords`
7. **Gap analysis** → `google_domain_intersection`
8. **Content analysis** → `content_analysis_search`
9. **Backlinks** → `backlinks_summary`
10. **Tendencias** → `google_trends_explore`

## ⚠ CONSIDERACIONES IMPORTANTES

- **Rate limiting**: DataForSEO tiene límites por minuto
- **Costes**: Cada call consume créditos, optimizar llamadas
- **Datos España**: Usar siempre location_code: 2724
- **Filtros**: Aplicar filtros relevantes para reducir ruido
- **Caché**: Aprovechar datos ya obtenidos cuando sea posible