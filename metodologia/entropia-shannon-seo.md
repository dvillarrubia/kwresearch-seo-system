# Metodología: Análisis de Entropía de Shannon para SEO

**Objetivo:** Medir la diversidad léxica del contenido para detectar over-optimización y thin content, utilizando la entropía de Shannon como métrica científica.

---

## 🧮 **Fundamentos Matemáticos**

### **Fórmula de Entropía de Shannon**
```
H(X) = -Σ p(xi) * log2(p(xi))
```

Donde:
- `H(X)` = Entropía de la fuente X
- `p(xi)` = Probabilidad de aparición del término xi
- `log2` = Logaritmo en base 2

### **Interpretación para Contenido SEO**
- **Entropía alta** (>4.0): Gran diversidad léxica, posible falta de enfoque
- **Entropía media** (2.5-4.0): Diversidad óptima, contenido natural
- **Entropía baja** (<2.5): Poca diversidad, posible over-optimización

---

## 📊 **Implementación Práctica**

### **Paso 1: Preprocesamiento del texto**

**Normalización:**
```python
def preprocess_text(content):
    # Remover markdown, HTML, URLs
    clean_text = remove_markdown_html(content)
    
    # Tokenización inteligente (preserva entidades)
    tokens = smart_tokenize(clean_text, preserve_entities=True)
    
    # Normalización (lowercase, pero preserva nombres propios)
    normalized = normalize_preserving_entities(tokens)
    
    # Remover stopwords específicas SEO
    seo_stopwords = load_seo_stopwords()
    filtered = [t for t in normalized if t not in seo_stopwords]
    
    return filtered
```

**Categorización de tokens:**
- **Content tokens**: Palabras significativas del contenido
- **SEO tokens**: Keywords target y variaciones
- **Entity tokens**: Nombres propios, marcas, herramientas
- **Technical tokens**: Términos técnicos específicos del nicho

### **Paso 2: Cálculo de entropía por sección**

**Segmentación del contenido:**
```python
def calculate_section_entropy(section_content):
    tokens = preprocess_text(section_content)
    
    # Calcular frecuencias
    token_freq = Counter(tokens)
    total_tokens = sum(token_freq.values())
    
    # Calcular probabilidades
    probabilities = [freq/total_tokens for freq in token_freq.values()]
    
    # Calcular entropía
    entropy = -sum(p * math.log2(p) for p in probabilities if p > 0)
    
    return {
        'entropy': entropy,
        'total_tokens': total_tokens,
        'unique_tokens': len(token_freq),
        'vocabulary_richness': len(token_freq) / total_tokens
    }
```

### **Paso 3: Análisis específico SEO**

**Entropía de keywords target:**
```python
def analyze_keyword_entropy(content, target_keywords):
    results = {}
    
    for keyword in target_keywords:
        # Extraer secciones que contienen la keyword
        keyword_sections = extract_sections_with_keyword(content, keyword)
        
        for section in keyword_sections:
            # Calcular entropía de contexto (ventana ±50 palabras)
            context = extract_context_window(section, keyword, window=50)
            
            entropy_data = calculate_section_entropy(context)
            
            # Detectar over-optimization
            keyword_density = count_keyword_in_context(context, keyword)
            if keyword_density > 0.05 and entropy_data['entropy'] < 2.0:
                entropy_data['over_optimization_risk'] = 'HIGH'
            elif keyword_density > 0.03 and entropy_data['entropy'] < 2.5:
                entropy_data['over_optimization_risk'] = 'MEDIUM'
            else:
                entropy_data['over_optimization_risk'] = 'LOW'
            
            results[f"{keyword}_{section['heading']}"] = entropy_data
    
    return results
```

---

## 🎯 **Rangos Óptimos por Tipo de Contenido**

### **Blog Posts Narrativos**
- **Introducción**: 3.2-4.1 (diversidad alta para engagement)
- **Desarrollo técnico**: 2.8-3.5 (equilibrio entre precisión y variedad)
- **Casos prácticos**: 3.0-3.8 (narrativa diversa)
- **Conclusión**: 3.1-3.9 (síntesis con variedad)

### **Landing Pages Comerciales**
- **Headline/Hero**: 2.5-3.2 (enfoque pero no repetitivo)
- **Beneficios**: 2.7-3.4 (claridad con variedad)
- **Testimonios**: 3.5-4.2 (narrativa natural de clientes)
- **CTAs**: 2.0-2.8 (enfoque directo y persuasivo)

### **Guías Técnicas**
- **Conceptos básicos**: 2.6-3.3 (claridad didáctica)
- **Procedimientos**: 2.4-3.1 (precisión técnica)
- **Ejemplos**: 3.2-4.0 (diversidad de casos)
- **Troubleshooting**: 2.8-3.6 (variedad de soluciones)

---

## 🔍 **Detección de Patrones Problemáticos**

### **Over-optimization Signatures**

**Patrón 1: Keyword Stuffing**
```python
def detect_keyword_stuffing(section, keywords):
    entropy = calculate_section_entropy(section)
    keyword_density = sum(section.count(kw) for kw in keywords) / len(section.split())
    
    # Baja entropía + alta densidad = stuffing probable
    if entropy < 2.2 and keyword_density > 0.04:
        return {
            'issue': 'keyword_stuffing',
            'severity': 'HIGH',
            'entropy': entropy,
            'density': keyword_density,
            'recommendation': 'Diversify vocabulary, reduce keyword repetition'
        }
```

**Patrón 2: Thin Content**
```python
def detect_thin_content(section):
    entropy = calculate_section_entropy(section)
    unique_ratio = len(set(section.split())) / len(section.split())
    
    # Baja entropía + bajo ratio de palabras únicas = thin content
    if entropy < 2.5 and unique_ratio < 0.6:
        return {
            'issue': 'thin_content',
            'severity': 'MEDIUM',
            'entropy': entropy,
            'unique_ratio': unique_ratio,
            'recommendation': 'Add more diverse, valuable information'
        }
```

**Patrón 3: Repetitive Structure**
```python
def detect_repetitive_structure(content_sections):
    section_entropies = [calculate_section_entropy(s) for s in content_sections]
    entropy_variance = statistics.variance(section_entropies)
    
    # Baja varianza en entropías = estructura repetitiva
    if entropy_variance < 0.3:
        return {
            'issue': 'repetitive_structure',
            'severity': 'MEDIUM',
            'variance': entropy_variance,
            'recommendation': 'Vary section structures and vocabulary'
        }
```

---

## 📈 **Métricas Derivadas**

### **Content Quality Indicators**

**1. Vocabulary Richness Index (VRI)**
```python
VRI = (Unique_words / Total_words) * log2(Total_words)
```
- **>0.8**: Vocabulario muy rico
- **0.5-0.8**: Vocabulario adecuado  
- **<0.5**: Vocabulario limitado

**2. Semantic Density Score (SDS)**
```python
SDS = (Content_words / Total_words) * Entropy
```
- **>2.5**: Alta densidad semántica
- **1.5-2.5**: Densidad equilibrada
- **<1.5**: Densidad insuficiente

**3. Keyword Integration Naturalness (KIN)**
```python
KIN = Average_entropy_around_keywords / Global_entropy
```
- **0.8-1.2**: Integración natural
- **<0.8**: Over-optimization probable
- **>1.2**: Keywords poco integradas

### **Competitive Entropy Analysis**

**Benchmarking vs competencia:**
```python
def compare_entropy_vs_competitors(our_content, competitor_contents):
    our_entropy = calculate_section_entropy(our_content)
    competitor_entropies = [calculate_section_entropy(c) for c in competitor_contents]
    
    avg_competitor_entropy = statistics.mean(competitor_entropies)
    std_competitor_entropy = statistics.stdev(competitor_entropies)
    
    # Z-score vs competencia
    z_score = (our_entropy - avg_competitor_entropy) / std_competitor_entropy
    
    if z_score < -1.5:
        status = "Below competitors (possible over-optimization)"
    elif z_score > 1.5:
        status = "Above competitors (possible under-focus)"
    else:
        status = "Within competitive range"
    
    return {
        'our_entropy': our_entropy,
        'competitor_avg': avg_competitor_entropy,
        'z_score': z_score,
        'status': status,
        'percentile': stats.percentileofscore(competitor_entropies, our_entropy)
    }
```

---

## 🛠️ **Recomendaciones Automáticas**

### **Para entropía baja (over-optimization)**

**Técnicas de diversificación:**
- **Synonym injection**: Reemplazar repeticiones con sinónimos
- **Sentence restructuring**: Variar estructura sintáctica
- **Context expansion**: Añadir información relacionada
- **LSI integration**: Integrar keywords semánticamente relacionadas

**Ejemplo de optimización:**
```python
def fix_low_entropy(section, target_entropy=3.0):
    current_entropy = calculate_section_entropy(section)
    
    if current_entropy < 2.5:
        # Identificar palabras sobre-utilizadas
        overused_words = find_overused_words(section)
        
        # Generar alternativas
        for word in overused_words:
            synonyms = get_contextual_synonyms(word, section)
            section = replace_some_instances(section, word, synonyms, ratio=0.3)
        
        # Verificar mejora
        new_entropy = calculate_section_entropy(section)
        
        if new_entropy > current_entropy * 1.2:
            return section
    
    return section
```

### **Para entropía alta (falta de enfoque)**

**Técnicas de enfoque:**
- **Topic clustering**: Agrupar conceptos relacionados
- **Keyword reinforcement**: Fortalecer presencia de keywords target
- **Narrative tightening**: Mejorar cohesión entre párrafos
- **Semantic bridging**: Conectar mejor los conceptos

---

## 📊 **Dashboard de Entropía**

### **Visualización de resultados**

**Gráfico de entropía por sección:**
```
Section Entropy Analysis
========================
H1: Introducción           ████████░░ 3.2 ✓ OPTIMAL
H2: Fundamentos           ██████░░░░ 2.4 ⚠️ LOW  
H2: Implementación        ████████░░ 3.1 ✓ OPTIMAL
H2: Casos prácticos       ██████████ 3.8 ✓ OPTIMAL
H2: Conclusión            ████████░░ 3.0 ✓ OPTIMAL

Overall Content Entropy: 3.1 ✓ OPTIMAL
Competitive Percentile: 78% (Above average)
```

**Alertas prioritarias:**
1. **HIGH**: H2 "Fundamentos" - Low entropy (2.4) suggests over-optimization
2. **MEDIUM**: H3 "Configuración inicial" - Repetitive vocabulary detected
3. **LOW**: Minor improvements possible in conclusion diversity

---

**Resultado:** Sistema científico que detecta automáticamente problemas de diversidad léxica y optimización no natural, proporcionando recomendaciones específicas para mejorar el contenido manteniendo su efectividad SEO.

*La entropía de Shannon aplicada a SEO proporciona una métrica objetiva para equilibrar optimización con naturalidad del contenido.*