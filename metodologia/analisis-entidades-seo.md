# Metodología: Análisis de Entidades para SEO

**Objetivo:** Identificar, analizar y optimizar la presencia de entidades relevantes en el contenido para mejorar la autoridad tópica y el rendimiento SEO.

---

## 🎯 **Fundamentos del Análisis de Entidades**

### **¿Qué son las entidades en SEO?**
Las entidades son conceptos, personas, lugares, organizaciones, productos o ideas que Google reconoce y comprende dentro de su Knowledge Graph. Para SEO, son elementos semánticos que dan contexto y autoridad al contenido.

### **Tipos de entidades relevantes para SEO:**

**1. Entidades principales (Primary Entities)**
- El tema central del contenido
- La marca o empresa protagonista
- El producto/servicio principal

**2. Entidades de apoyo (Supporting Entities)**
- Herramientas y tecnologías relacionadas
- Conceptos técnicos del nicho
- Métricas y KPIs específicos

**3. Entidades de autoridad (Authority Entities)**
- Líderes de opinión del sector
- Estudios y fuentes autorizadas
- Organismos reguladores o certificadores

**4. Entidades competitivas (Competitive Entities)**
- Competidores directos e indirectos  
- Alternativas y comparativas
- Diferenciadores del mercado

---

## 🔍 **Proceso de Identificación de Entidades**

### **Paso 1: Extracción automática (NER)**

**Named Entity Recognition específico para SEO:**
```python
def extract_seo_entities(content, domain_knowledge):
    # Entidades básicas (personas, organizaciones, lugares)
    basic_entities = nlp_ner.extract_entities(content)
    
    # Entidades específicas del dominio
    domain_entities = extract_domain_specific_entities(content, domain_knowledge)
    
    # Entidades técnicas (herramientas, métricas, conceptos)
    technical_entities = extract_technical_entities(content)
    
    # Entidades de marca (productos, servicios, empresas)
    brand_entities = extract_brand_entities(content)
    
    return {
        'basic': basic_entities,
        'domain': domain_entities, 
        'technical': technical_entities,
        'brand': brand_entities
    }
```

### **Paso 2: Categorización por relevancia**

**Matriz de relevancia entidad-keyword:**
```python
def calculate_entity_relevance(entity, target_keywords, content_context):
    relevance_score = 0
    
    # Factor 1: Co-ocurrencia con keywords target (40%)
    cooccurrence_score = calculate_cooccurrence(entity, target_keywords, content_context)
    relevance_score += cooccurrence_score * 0.4
    
    # Factor 2: Frecuencia en contenido competidor (30%)
    competitor_frequency = get_competitor_entity_frequency(entity, target_keywords)
    relevance_score += competitor_frequency * 0.3
    
    # Factor 3: Autoridad en Knowledge Graph (20%)
    kg_authority = get_knowledge_graph_authority(entity)
    relevance_score += kg_authority * 0.2
    
    # Factor 4: Relevancia semántica directa (10%)
    semantic_similarity = calculate_semantic_similarity(entity, target_keywords)
    relevance_score += semantic_similarity * 0.1
    
    return min(relevance_score, 1.0)  # Cap at 1.0
```

### **Paso 3: Mapeo del Knowledge Graph**

**Conexiones entidad-concepto:**
```python
def map_entity_relationships(primary_entity, domain="SEO"):
    relationships = {
        'direct_connections': [],
        'semantic_clusters': [],
        'competitive_entities': [],
        'supporting_concepts': []
    }
    
    # Consultar Google Knowledge Graph (simulado)
    kg_data = query_knowledge_graph(primary_entity)
    
    # Extraer relaciones directas
    relationships['direct_connections'] = kg_data.get('related_entities', [])
    
    # Identificar clusters semánticos
    relationships['semantic_clusters'] = identify_semantic_clusters(
        primary_entity, domain
    )
    
    # Encontrar entidades competitivas
    relationships['competitive_entities'] = find_competitive_entities(
        primary_entity, domain
    )
    
    return relationships
```

---

## 📊 **Base de Datos de Entidades por Nicho**

### **SEO & Marketing Digital**

**Entidades principales obligatorias:**
```json
{
  "herramientas_core": [
    "Google Search Console", "Google Analytics", "Google PageSpeed Insights",
    "Semrush", "Ahrefs", "Moz", "Screaming Frog"
  ],
  "conceptos_tecnicos": [
    "Core Web Vitals", "Schema Markup", "Canonical URL", "Meta Tags",
    "TF-IDF", "Keyword Density", "Internal Linking", "Backlinks"
  ],
  "metricas_kpi": [
    "Click-Through Rate", "Bounce Rate", "Dwell Time", "Domain Authority",
    "Page Authority", "Search Volume", "Keyword Difficulty"
  ],
  "algoritmos_updates": [
    "Panda", "Penguin", "Hummingbird", "RankBrain", "BERT", "MUM"
  ]
}
```

**Entidades de autoridad:**
```json
{
  "lideres_opinion": [
    "John Mueller", "Gary Illyes", "Danny Sullivan", "Rand Fishkin",
    "Brian Dean", "Neil Patel", "Barry Schwartz"
  ],
  "organizaciones": [
    "Google Webmaster Guidelines", "Search Engine Land", "Moz Blog",
    "Search Engine Journal", "SMX Conference"
  ],
  "estudios_referencias": [
    "Backlinko Study", "Ahrefs Research", "Semrush State of SEO",
    "BrightEdge Research", "Searchmetrics Study"
  ]
}
```

### **E-commerce & Shopify**

**Entidades específicas plataforma:**
```json
{
  "plataformas": [
    "Shopify", "Shopify Plus", "WooCommerce", "Magento", "BigCommerce",
    "PrestaShop", "Wix Ecommerce", "Squarespace Commerce"
  ],
  "apps_herramientas": [
    "SEO Manager", "TinyIMG", "Plug in SEO", "Smart SEO",
    "JSON-LD for SEO", "Booster", "SearchPie"
  ],
  "conceptos_ecommerce": [
    "Product Schema", "Review Schema", "Breadcrumb Schema",
    "Collection Pages", "Product Variants", "Inventory Management"
  ]
}
```

### **Marketing Local**

**Entidades geográficas y local:**
```json
{
  "herramientas_local": [
    "Google My Business", "Google Maps", "Local Pack",
    "BrightLocal", "Whitespark", "Moz Local"
  ],
  "conceptos_local": [
    "NAP Consistency", "Local Citations", "Review Management",
    "Local Schema", "GeoTagging", "Local Link Building"
  ]
}
```

---

## 🎯 **Análisis de Gaps de Entidades**

### **Comparación vs competencia**

**Metodología de gap analysis:**
```python
def analyze_entity_gaps(our_content, competitor_contents, target_keywords):
    # Extraer entidades de nuestro contenido
    our_entities = extract_seo_entities(our_content)
    
    # Extraer entidades de competidores
    competitor_entity_sets = []
    for comp_content in competitor_contents:
        comp_entities = extract_seo_entities(comp_content)
        competitor_entity_sets.append(comp_entities)
    
    # Identificar entidades que usan la mayoría de competidores
    common_competitor_entities = find_common_entities(
        competitor_entity_sets, 
        min_percentage=0.6  # Aparece en 60%+ de competidores
    )
    
    # Identificar gaps (entidades que no tenemos pero deberíamos)
    entity_gaps = []
    for entity in common_competitor_entities:
        if entity not in our_entities['all']:
            relevance = calculate_entity_relevance(entity, target_keywords, our_content)
            if relevance > 0.7:
                entity_gaps.append({
                    'entity': entity,
                    'relevance': relevance,
                    'competitor_usage': get_entity_usage_stats(entity, competitor_entity_sets),
                    'priority': calculate_gap_priority(entity, relevance)
                })
    
    # Ordenar por prioridad
    entity_gaps.sort(key=lambda x: x['priority'], reverse=True)
    
    return entity_gaps
```

### **Sistema de priorización**

**Matriz de prioridad entidad:**
```python
def calculate_gap_priority(entity, relevance_score):
    priority = 0
    
    # Factor 1: Relevancia semántica (40%)
    priority += relevance_score * 0.4
    
    # Factor 2: Autoridad de la entidad (30%)
    authority = get_entity_authority_score(entity)
    priority += authority * 0.3
    
    # Factor 3: Facilidad de integración (20%)
    integration_ease = assess_integration_difficulty(entity)
    priority += integration_ease * 0.2
    
    # Factor 4: Impacto competitivo (10%)
    competitive_impact = assess_competitive_impact(entity)
    priority += competitive_impact * 0.1
    
    return priority
```

**Clasificación de prioridades:**
- **Critical (>0.8)**: Entidades que 80%+ de competidores usan
- **High (0.6-0.8)**: Entidades relevantes que mejoran autoridad tópica
- **Medium (0.4-0.6)**: Entidades complementarias que añaden contexto
- **Low (<0.4)**: Entidades opcionales para exhaustividad

---

## 🔧 **Optimización de Entidades**

### **Integración natural de entidades**

**Técnicas de integración orgánica:**
```python
def integrate_missing_entity(content, entity, integration_context):
    integration_methods = []
    
    # Método 1: Expansión de párrafo existente
    relevant_paragraphs = find_contextually_relevant_paragraphs(content, entity)
    for paragraph in relevant_paragraphs:
        expansion = generate_entity_expansion(paragraph, entity, integration_context)
        integration_methods.append({
            'method': 'paragraph_expansion',
            'location': paragraph['position'],
            'content': expansion,
            'naturalness_score': assess_naturalness(expansion, paragraph)
        })
    
    # Método 2: Nueva sección específica
    if entity['category'] == 'herramientas' or entity['category'] == 'conceptos_tecnicos':
        new_section = generate_entity_section(entity, integration_context)
        integration_methods.append({
            'method': 'new_section',
            'content': new_section,
            'suggested_position': suggest_section_position(content, entity)
        })
    
    # Método 3: Integración en ejemplos/casos
    case_studies = extract_case_studies(content)
    for case in case_studies:
        if can_integrate_in_case(case, entity):
            enhanced_case = integrate_entity_in_case(case, entity)
            integration_methods.append({
                'method': 'case_enhancement',
                'location': case['position'],
                'content': enhanced_case
            })
    
    # Seleccionar mejor método
    best_method = max(integration_methods, key=lambda x: x.get('naturalness_score', 0.5))
    return best_method
```

### **Patrones de integración por tipo de entidad**

**Herramientas y software:**
```
Patrón: "Para [objetivo específico], [herramienta] es especialmente útil porque [beneficio concreto]. En [caso/contexto], hemos visto que [resultado específico]."

Ejemplo: "Para analizar el rendimiento técnico de tu tienda Shopify, Google PageSpeed Insights es especialmente útil porque mide los Core Web Vitals específicos que afectan al ranking. En el caso de Elena que mencioné antes, identificamos problemas de LCP que estaban afectando su posicionamiento."
```

**Conceptos técnicos:**
```
Patrón: "[Concepto] es [definición breve] que [impacto en objetivo]. La implementación correcta de [concepto] puede [beneficio medible] en [contexto específico]."

Ejemplo: "Schema markup es código estructurado que ayuda a Google entender mejor tu contenido. La implementación correcta de schema markup puede aumentar hasta un 30% el CTR en resultados de búsqueda para tiendas ecommerce."
```

**Métricas y KPIs:**
```
Patrón: "[Métrica] mide [qué específicamente] y es crucial porque [impacto en negocio]. Valores óptimos de [métrica] están entre [rango] para [tipo de contenido/negocio]."

Ejemplo: "Core Web Vitals mide la experiencia de usuario en términos de velocidad y estabilidad visual, y es crucial porque desde 2021 es factor oficial de ranking. Valores óptimos de LCP están por debajo de 2.5 segundos para tiendas ecommerce."
```

---

## 📈 **Métricas de Cobertura de Entidades**

### **Entity Coverage Score (ECS)**
```python
def calculate_entity_coverage_score(content_entities, required_entities):
    coverage_score = 0
    
    for required_entity in required_entities:
        if required_entity['entity'] in content_entities:
            # Peso por importancia de la entidad
            weight = required_entity['importance_weight']
            
            # Factor por frecuencia de mención
            frequency_factor = min(content_entities.count(required_entity['entity']) / 3, 1.0)
            
            # Factor por contexto de mención
            context_factor = assess_entity_context_quality(
                content_entities[required_entity['entity']]
            )
            
            entity_score = weight * frequency_factor * context_factor
            coverage_score += entity_score
    
    # Normalizar a escala 0-100
    max_possible_score = sum(e['importance_weight'] for e in required_entities)
    normalized_score = (coverage_score / max_possible_score) * 100
    
    return min(normalized_score, 100)
```

### **Entity Authority Distribution**
```python
def analyze_entity_authority_distribution(content_entities):
    authority_levels = {
        'high_authority': [],     # Entidades con alta autoridad en KG
        'medium_authority': [],   # Entidades reconocidas pero no dominantes  
        'low_authority': [],      # Entidades específicas o nuevas
        'unrecognized': []        # Entidades no reconocidas por Google
    }
    
    for entity in content_entities:
        authority_score = get_knowledge_graph_authority(entity)
        
        if authority_score > 0.8:
            authority_levels['high_authority'].append(entity)
        elif authority_score > 0.5:
            authority_levels['medium_authority'].append(entity)
        elif authority_score > 0.2:
            authority_levels['low_authority'].append(entity)
        else:
            authority_levels['unrecognized'].append(entity)
    
    # Calcular distribución ideal
    total_entities = len(content_entities)
    distribution_analysis = {
        'high_authority_ratio': len(authority_levels['high_authority']) / total_entities,
        'authority_balance_score': calculate_authority_balance_score(authority_levels),
        'recommendations': generate_authority_recommendations(authority_levels)
    }
    
    return authority_levels, distribution_analysis
```

---

## 🎨 **Templates de Integración**

### **Template para casos de éxito con entidades**
```markdown
### Caso real: [Nombre] transformó [métrica] con [herramientas/conceptos]

[Nombre] tenía [situación inicial con métricas]. Su desafío principal era [problema específico relacionado con entidades técnicas].

La estrategia que implementamos se basó en [entidad técnica principal]:
- **[Herramienta 1]**: Para [objetivo específico] 
- **[Concepto técnico]**: Aplicamos [implementación específica]
- **[Métrica KPI]**: Monitorizamos [aspecto específico]

El resultado después de [timeframe] fue [métrica específica mejorada]. Particularmente, [entidad técnica] nos permitió [beneficio concreto medible].
```

### **Template para secciones técnicas con entidades**
```markdown
## [Concepto principal] en [contexto específico]

[Concepto técnico] es fundamental para [objetivo del lector] porque [razón específica]. En mi experiencia trabajando con [tipo de clientes], he visto que [insight específico sobre la entidad].

### Implementación práctica con [herramientas específicas]

Para implementar [concepto técnico] correctamente, necesitas entender [aspecto técnico específico]. [Herramienta principal] es especialmente útil para [función específica], mientras que [herramienta complementaria] te ayuda con [aspecto adicional].

[Caso específico con métricas que incluya varias entidades de forma natural]
```

---

## 📊 **Dashboard de Entidades**

### **Visualización de coverage**
```
Entity Coverage Analysis
========================
Required Entities: 24 | Present: 18 | Coverage: 75%

HIGH PRIORITY MISSING:
❌ Google Search Console (used by 9/10 competitors)
❌ Core Web Vitals (critical for Shopify SEO)
❌ Schema Markup (mentioned in 8/10 top results)

WELL COVERED:
✅ Shopify (15 mentions, excellent context)
✅ SEO (integrated throughout content)
✅ Google Analytics (3 mentions, good integration)

OVER-MENTIONED:
⚠️  TinyIMG (8 mentions, may seem promotional)

Entity Authority Distribution:
High Authority: ████████░░ 45%
Medium Authority: ██████████ 35% 
Low Authority: ████░░░░░░ 20%
```

**Recomendaciones automáticas:**
1. **Add Google Search Console section** - High impact, easy integration
2. **Integrate Core Web Vitals in technical section** - Critical for topic authority  
3. **Reduce TinyIMG mentions** - Currently over-promoted
4. **Add schema markup examples** - Competitors use extensively

---

**Resultado:** Sistema completo que identifica, analiza y optimiza automáticamente la presencia de entidades relevantes, mejorando la autoridad tópica y alineación semántica con las expectativas de Google para el tema específico.

*El análisis de entidades permite crear contenido que no solo menciona los términos correctos, sino que demuestra comprensión profunda del ecosistema temático completo.*