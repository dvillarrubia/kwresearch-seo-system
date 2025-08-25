# Metodología: Sistema de Scoring tipo MarketMuse para SEO

**Objetivo:** Desarrollar un sistema de puntuación integral (0-100) que evalúe la calidad y potencial SEO del contenido basado en múltiples métricas científicas.

---

## 🎯 **Componentes del Content Score**

### **Distribución de Puntuación (Total: 100 puntos)**

**1. Keyword Optimization Score (30 puntos)**
- Densidad de keyword principal (10 puntos)
- Distribución de keywords secundarias (8 puntos) 
- Integración natural vs keyword stuffing (7 puntos)
- Variaciones y LSI keywords (5 puntos)

**2. Entity Coverage Score (25 puntos)**
- Presencia de entidades críticas (12 puntos)
- Distribución de authority entities (8 puntos)
- Entity co-occurrence patterns (5 puntos)

**3. Semantic Coherence Score (20 puntos)**
- Cohesión semántica entre secciones (10 puntos)
- Alineación con intención de búsqueda (6 puntos)
- Topic depth vs breadth balance (4 puntos)

**4. Content Quality Score (15 puntos)**
- Entropía de Shannon optimizada (8 puntos)
- Readability y estructura (4 puntos)
- Longitud vs profundidad (3 puntos)

**5. Competitive Advantage Score (10 puntos)**
- Gaps cubiertos vs competencia (5 puntos)
- Unique value proposition (3 puntos)
- Authority signals (2 puntos)

---

## 📊 **1. Keyword Optimization Score (30/100)**

### **Keyword Density Analysis**
```python
def calculate_keyword_density_score(content, target_keywords):
    scores = {}
    total_words = len(content.split())
    
    for keyword, target_percentage in target_keywords.items():
        # Contar menciones exactas y variaciones
        exact_matches = count_keyword_mentions(content, keyword)
        variations = count_keyword_variations(content, keyword)
        
        total_mentions = exact_matches + (variations * 0.7)  # Variaciones valen menos
        actual_density = (total_mentions / total_words) * 100
        
        # Scoring basado en densidad óptima
        if keyword == "principal":
            optimal_range = (1.0, 1.8)
            max_points = 10
        else:
            optimal_range = (0.5, 1.2)
            max_points = 4
            
        # Calcular puntuación con curva de penalización
        if optimal_range[0] <= actual_density <= optimal_range[1]:
            score = max_points
        elif actual_density < optimal_range[0]:
            # Penalización por densidad baja
            score = max_points * (actual_density / optimal_range[0])
        else:
            # Penalización por over-optimization
            over_factor = actual_density / optimal_range[1]
            score = max_points / (over_factor ** 1.5)  # Penalización exponencial
        
        scores[keyword] = {
            'density': actual_density,
            'score': min(score, max_points),
            'status': get_density_status(actual_density, optimal_range)
        }
    
    return scores
```

### **Distribution Quality Assessment**
```python
def assess_keyword_distribution(content, keywords):
    sections = split_content_by_headings(content)
    distribution_scores = {}
    
    for keyword in keywords:
        section_presence = []
        
        for section in sections:
            has_keyword = keyword.lower() in section['content'].lower()
            section_presence.append(has_keyword)
        
        # Scoring distribución
        presence_ratio = sum(section_presence) / len(sections)
        
        if 0.6 <= presence_ratio <= 0.8:  # Presencia ideal
            distribution_score = 8
        elif 0.4 <= presence_ratio < 0.6:  # Aceptable
            distribution_score = 6
        elif presence_ratio < 0.4:  # Insuficiente
            distribution_score = 3
        else:  # Over-distributed
            distribution_score = 4
            
        distribution_scores[keyword] = {
            'presence_ratio': presence_ratio,
            'sections_with_keyword': sum(section_presence),
            'total_sections': len(sections),
            'score': distribution_score
        }
    
    return distribution_scores
```

---

## 🏷️ **2. Entity Coverage Score (25/100)**

### **Critical Entities Assessment**
```python
def calculate_entity_coverage_score(content_entities, competitor_entities):
    # Entidades críticas = usadas por 80%+ de competidores
    critical_entities = [e for e in competitor_entities if e['usage_rate'] >= 0.8]
    
    # Calcular cobertura
    covered_critical = 0
    entity_quality_scores = []
    
    for critical_entity in critical_entities:
        if critical_entity['name'] in content_entities:
            covered_critical += 1
            
            # Evaluar calidad de integración
            entity_mentions = content_entities[critical_entity['name']]
            context_quality = assess_entity_context_quality(entity_mentions)
            frequency_score = min(len(entity_mentions) / 3, 1.0)  # Óptimo: 3+ menciones
            
            quality_score = (context_quality * 0.7) + (frequency_score * 0.3)
            entity_quality_scores.append(quality_score)
    
    # Puntuación cobertura crítica (12 puntos máximo)
    coverage_ratio = covered_critical / len(critical_entities)
    coverage_score = 12 * coverage_ratio
    
    # Puntuación calidad promedio
    avg_quality = sum(entity_quality_scores) / len(entity_quality_scores) if entity_quality_scores else 0
    quality_bonus = 8 * avg_quality
    
    return {
        'critical_coverage': coverage_score,
        'quality_score': quality_bonus,
        'total_score': coverage_score + quality_bonus,
        'critical_entities_covered': covered_critical,
        'critical_entities_total': len(critical_entities)
    }
```

### **Entity Authority Distribution**
```python
def analyze_entity_authority_distribution(content_entities):
    authority_counts = {'high': 0, 'medium': 0, 'low': 0}
    
    for entity in content_entities:
        authority_level = get_entity_authority_level(entity)
        authority_counts[authority_level] += 1
    
    total_entities = sum(authority_counts.values())
    
    # Distribución ideal: 40% high, 35% medium, 25% low
    ideal_distribution = {'high': 0.4, 'medium': 0.35, 'low': 0.25}
    
    distribution_score = 0
    for level, ideal_ratio in ideal_distribution.items():
        actual_ratio = authority_counts[level] / total_entities if total_entities > 0 else 0
        
        # Penalización cuadrática por desviación
        deviation = abs(actual_ratio - ideal_ratio)
        level_score = max(0, 1 - (deviation * 2) ** 2)
        distribution_score += level_score
    
    # Normalizar a 5 puntos máximo
    return (distribution_score / 3) * 5
```

---

## 🧠 **3. Semantic Coherence Score (20/100)**

### **Inter-Section Coherence**
```python
def calculate_semantic_coherence(content_sections):
    coherence_scores = []
    
    for i in range(len(content_sections) - 1):
        current_section = content_sections[i]['content']
        next_section = content_sections[i + 1]['content']
        
        # Vectorizar secciones usando TF-IDF
        current_vector = tfidf_vectorizer.transform([current_section])
        next_vector = tfidf_vectorizer.transform([next_section])
        
        # Calcular similitud coseno
        cosine_sim = cosine_similarity(current_vector, next_vector)[0][0]
        
        # Scoring: coherencia óptima entre 0.3-0.7
        if 0.3 <= cosine_sim <= 0.7:
            coherence_score = 1.0
        elif cosine_sim < 0.3:
            # Secciones muy desconectadas
            coherence_score = cosine_sim / 0.3
        else:
            # Secciones muy repetitivas
            coherence_score = 1.0 - ((cosine_sim - 0.7) / 0.3)
        
        coherence_scores.append(coherence_score)
    
    avg_coherence = sum(coherence_scores) / len(coherence_scores)
    return avg_coherence * 10  # Máximo 10 puntos
```

### **Search Intent Alignment**
```python
def assess_search_intent_alignment(content, keyword_intent, user_journey):
    intent_signals = {
        'informational': ['qué es', 'cómo', 'por qué', 'guía', 'tutorial'],
        'commercial': ['mejor', 'vs', 'comparar', 'precio', 'review'],
        'transactional': ['comprar', 'contratar', 'precio', 'servicio', 'agencia'],
        'navigational': ['login', 'contacto', 'sobre nosotros']
    }
    
    target_signals = intent_signals.get(keyword_intent, [])
    
    # Contar presencia de señales de intención
    signal_matches = 0
    for signal in target_signals:
        if signal in content.lower():
            signal_matches += 1
    
    # Scoring basado en densidad de señales apropiadas
    signal_density = signal_matches / len(target_signals)
    
    # Bonus por alineación con customer journey
    journey_bonus = assess_customer_journey_alignment(content, user_journey)
    
    intent_score = (signal_density * 4) + (journey_bonus * 2)  # Máximo 6 puntos
    return min(intent_score, 6)
```

---

## 📏 **4. Content Quality Score (15/100)**

### **Shannon Entropy Optimization**
```python
def score_entropy_quality(content_sections):
    entropy_scores = []
    
    for section in content_sections:
        section_entropy = calculate_shannon_entropy(section['content'])
        
        # Rangos óptimos por tipo de sección
        if section['type'] == 'introduction':
            optimal_range = (3.2, 4.1)
        elif section['type'] == 'technical':
            optimal_range = (2.8, 3.5)
        elif section['type'] == 'case_study':
            optimal_range = (3.0, 3.8)
        else:
            optimal_range = (2.5, 4.0)  # Default
        
        # Scoring con curva gaussiana
        optimal_center = (optimal_range[0] + optimal_range[1]) / 2
        optimal_width = (optimal_range[1] - optimal_range[0]) / 2
        
        distance_from_optimal = abs(section_entropy - optimal_center)
        normalized_distance = distance_from_optimal / optimal_width
        
        # Función gaussiana para scoring
        entropy_score = math.exp(-(normalized_distance ** 2))
        entropy_scores.append(entropy_score)
    
    avg_entropy_score = sum(entropy_scores) / len(entropy_scores)
    return avg_entropy_score * 8  # Máximo 8 puntos
```

### **Structure and Readability Score**
```python
def assess_content_structure(content):
    structure_factors = {}
    
    # Factor 1: Jerarquía de headings
    headings = extract_headings(content)
    heading_hierarchy = assess_heading_hierarchy(headings)
    structure_factors['hierarchy'] = heading_hierarchy
    
    # Factor 2: Longitud de párrafos
    paragraphs = extract_paragraphs(content)
    avg_paragraph_length = sum(len(p.split()) for p in paragraphs) / len(paragraphs)
    
    # Párrafos ideales: 50-150 palabras
    if 50 <= avg_paragraph_length <= 150:
        paragraph_score = 1.0
    else:
        paragraph_score = max(0, 1 - abs(avg_paragraph_length - 100) / 100)
    structure_factors['paragraphs'] = paragraph_score
    
    # Factor 3: Uso de elementos visuales (listas, quotes, etc.)
    visual_elements = count_visual_elements(content)
    sections_count = len(extract_sections(content))
    visual_ratio = visual_elements / sections_count
    
    # Ratio ideal: 1-2 elementos visuales por sección
    if 1.0 <= visual_ratio <= 2.0:
        visual_score = 1.0
    else:
        visual_score = max(0, 1 - abs(visual_ratio - 1.5) / 1.5)
    structure_factors['visual_elements'] = visual_score
    
    # Combinar factores
    overall_structure = (
        structure_factors['hierarchy'] * 0.4 +
        structure_factors['paragraphs'] * 0.4 +
        structure_factors['visual_elements'] * 0.2
    )
    
    return overall_structure * 4  # Máximo 4 puntos
```

---

## 🏆 **5. Competitive Advantage Score (10/100)**

### **Gap Coverage Analysis**
```python
def assess_gap_coverage(content, competitor_gaps):
    covered_gaps = 0
    gap_quality_scores = []
    
    for gap in competitor_gaps:
        if gap_is_covered_in_content(content, gap):
            covered_gaps += 1
            
            # Evaluar calidad de cobertura
            coverage_quality = assess_gap_coverage_quality(content, gap)
            gap_quality_scores.append(coverage_quality)
    
    # Scoring cobertura
    coverage_ratio = covered_gaps / len(competitor_gaps)
    coverage_score = coverage_ratio * 3  # 3 puntos máximo
    
    # Bonus por calidad
    avg_quality = sum(gap_quality_scores) / len(gap_quality_scores) if gap_quality_scores else 0
    quality_bonus = avg_quality * 2  # 2 puntos máximo
    
    return coverage_score + quality_bonus
```

### **Unique Value Proposition Score**
```python
def assess_unique_value(content, competitor_contents):
    unique_elements = []
    
    # Identificar elementos únicos
    content_ngrams = extract_meaningful_ngrams(content, n=[2, 3, 4])
    
    for ngram in content_ngrams:
        appears_in_competitors = sum(
            1 for comp_content in competitor_contents
            if ngram in extract_meaningful_ngrams(comp_content)
        )
        
        # Si aparece en <20% de competidores, es único
        if appears_in_competitors / len(competitor_contents) < 0.2:
            unique_elements.append(ngram)
    
    # Scoring basado en densidad de elementos únicos
    unique_density = len(unique_elements) / len(content_ngrams)
    
    # Ideal: 15-30% de elementos únicos
    if 0.15 <= unique_density <= 0.30:
        uniqueness_score = 3
    elif unique_density < 0.15:
        uniqueness_score = unique_density / 0.15 * 3
    else:
        # Penalizar exceso (posible irrelevancia)
        uniqueness_score = 3 * (0.5 - min(unique_density - 0.30, 0.2))
    
    return max(0, uniqueness_score)
```

---

## 📈 **Scoring Final y Interpretación**

### **Cálculo del Content Score Total**
```python
def calculate_total_content_score(content, analysis_data):
    scores = {}
    
    # 1. Keyword Optimization (30 puntos)
    keyword_score = calculate_keyword_optimization_score(content, analysis_data['keywords'])
    scores['keyword_optimization'] = keyword_score
    
    # 2. Entity Coverage (25 puntos)
    entity_score = calculate_entity_coverage_score(content, analysis_data['entities'])
    scores['entity_coverage'] = entity_score
    
    # 3. Semantic Coherence (20 puntos)
    coherence_score = calculate_semantic_coherence_score(content, analysis_data['intent'])
    scores['semantic_coherence'] = coherence_score
    
    # 4. Content Quality (15 puntos)
    quality_score = calculate_content_quality_score(content)
    scores['content_quality'] = quality_score
    
    # 5. Competitive Advantage (10 puntos)
    advantage_score = calculate_competitive_advantage_score(content, analysis_data['competition'])
    scores['competitive_advantage'] = advantage_score
    
    # Total
    total_score = sum(scores.values())
    
    return {
        'total_score': round(total_score, 1),
        'breakdown': scores,
        'grade': get_content_grade(total_score),
        'recommendations': generate_score_recommendations(scores)
    }
```

### **Interpretación de Rangos**
```python
def get_content_grade(total_score):
    if total_score >= 90:
        return {
            'grade': 'A+',
            'description': 'Contenido excepcional con alta probabilidad de ranking top 3',
            'color': 'green'
        }
    elif total_score >= 80:
        return {
            'grade': 'A',
            'description': 'Contenido de alta calidad con buen potencial de ranking',
            'color': 'green'
        }
    elif total_score >= 70:
        return {
            'grade': 'B+',
            'description': 'Contenido sólido que necesita optimizaciones menores',
            'color': 'yellow'
        }
    elif total_score >= 60:
        return {
            'grade': 'B',
            'description': 'Contenido promedio que requiere mejoras significativas',
            'color': 'orange'
        }
    elif total_score >= 50:
        return {
            'grade': 'C',
            'description': 'Contenido por debajo del promedio con problemas serios',
            'color': 'orange'
        }
    else:
        return {
            'grade': 'D',
            'description': 'Contenido deficiente que requiere reescritura mayor',
            'color': 'red'
        }
```

---

## 📊 **Visualización del Score**

### **Dashboard de Puntuación**
```
CONTENT SCORE ANALYSIS
========================
Overall Score: 76.3/100 (Grade: B+)

BREAKDOWN:
Keyword Optimization     ████████░░ 24.2/30
Entity Coverage         ███████░░░ 18.5/25  
Semantic Coherence      ████████░░ 16.1/20
Content Quality         ██████████ 12.8/15
Competitive Advantage   ████░░░░░░  4.7/10

PRIORITY IMPROVEMENTS:
1. HIGH: Add 3 critical missing entities (+4.5 pts)
2. MED:  Improve competitive differentiation (+2.8 pts) 
3. LOW:  Optimize keyword distribution (+1.2 pts)

PREDICTED PERFORMANCE:
Ranking Potential: Position 4-8
Organic CTR Estimate: 3.2-5.1%
Content Competitiveness: 78th percentile
```

---

**Resultado:** Sistema científico de evaluación que proporciona una métrica objetiva de 0-100 para predecir el potencial SEO del contenido, con desglose detallado y recomendaciones accionables para mejoras específicas.

*El scoring tipo MarketMuse permite optimizar contenido de forma sistemática basada en análisis cuantitativo de factores que correlacionan con rankings exitosos.*