# Content Brief Generator

Genera un briefing de contenido enriquecido basado en la investigación SEO del comando /kw-research.

## Usage

```
/content-brief [proyecto-seo] [tipo-contenido] [contexto-opcional]
```

## Arguments

- `proyecto-seo`: Nombre del proyecto SEO analizado con /kw-research (e.g., "agencia-seo-local-seobide")
- `tipo-contenido`: Tipo de contenido a crear
  - `landing-page`: Página de aterrizaje comercial
  - `blog-post`: Artículo de blog informativo  
  - `service-page`: Página de servicio
  - `guide`: Guía completa/tutorial
  - `faq`: Página de preguntas frecuentes
- `contexto-opcional`: (Opcional) Archivo con contexto personal, experiencias o tono específico

## Examples

```bash
# Briefing para landing page básico
/content-brief agencia-seo-local-seobide landing-page

# Briefing para blog post con contexto personal
/content-brief agencia-seo-local-seobide blog-post contexto/seobide-expertise.md

# Briefing para guía completa
/content-brief agencia-seo-local-seobide guide
```

## Output

Genera un briefing JSON enriquecido que incluye:

- **Datos de keyword research** (volúmenes, competencia, dificultad)
- **Análisis SERP completo** (competidores, features, oportunidades)
- **People Also Ask** integrado en estructura de contenido
- **Keywords secundarias** categorizadas por intención
- **Análisis competitivo** detallado
- **Audiencia objetivo** basada en datos reales
- **Estructura optimizada** con datos de investigación
- **Meta tags** optimizados con keywords reales
- **CTAs específicos** según tipo de contenido
- **Contexto personalizado** (si se proporciona)
- **Enfoque narrativo** específico según tipo de contenido

### Diferenciación automática por tipo de contenido:

**Blog Post:** 
- Tono narrativo y conversacional
- Storytelling con casos reales específicos
- Transiciones fluidas entre secciones
- Menos listas, más párrafos conectados
- Experiencias personales del autor/experto
- CTAs integrados naturalmente en la narrativa

**Landing Page:**
- Enfoque orientado a conversión
- Estructura clara con beneficios destacados
- CTAs prominentes y persuasivos
- Pruebas sociales y elementos de confianza
- Optimización para acción inmediata

El briefing resultante estará listo para generar contenido de alta calidad con /generate-content.

## Integration con Workflow de Análisis

El briefing generado incluye automáticamente los metadatos necesarios para el análisis posterior:

### **Datos para Content Analysis**
- Keywords target específicas para análisis semántico
- Datos de competencia SERP para benchmarking
- Entidades críticas identificadas en investigación
- Parámetros de intent y customer journey
- Configuración de análisis recomendada (basic/deep/competitor)

### **Workflow Completo Recomendado**
```bash
# 1. Investigación SEO
/kw-research "seo shopify" blog-post

# 2. Briefing enriquecido
/content-brief seo-shopify blog-post

# 3. Generación + Análisis + Mejoras automáticas  
/generate-content content-briefs/seo-shopify-blog.json markdown --auto-analyze --auto-improve
```

**Resultado:** Contenido optimizado científicamente con score >80/100 en 20-30 minutos.