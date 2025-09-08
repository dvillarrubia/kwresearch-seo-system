# 🧠 MEMORIA DEL PROYECTO - KEYWORD RESEARCH SYSTEM

## 📁 ESTRUCTURA DEL PROYECTO

```
kwresearch/
├── .claude/
│   ├── commands/                    # Comandos slash personalizados
│   │   ├── kw-research.md          # Comando principal /kw-research  
│   │   ├── content-analyze.md      # Análisis de contenido
│   │   ├── content-brief.md        # Brief de contenido
│   │   ├── content-improve.md      # Mejoras de contenido
│   │   ├── generate-content.md     # Generación de contenido
│   │   └── workflow-completo.md    # Workflow completo
│   └── settings.local.json         # Configuración local Claude
├── mcp-server-typescript/          # Servidor MCP DataForSEO
│   ├── build/                      # Archivos compilados
│   ├── package.json               # Dependencias Node.js
│   └── README.md                  # Documentación MCP
├── briefings/                      # Briefings SEO generados
├── contenido/                      # Contenido generado
├── content-briefs/                 # Briefs de contenido JSON
├── analisis/                       # Análisis SEO y reportes
├── entregables/                    # Documentos finales
├── anexos/                         # CSVs y datos exportados
├── templates/                      # Plantillas del sistema
├── metodologia/                    # Documentación metodológica
├── contexto/                       # Contextos de ejemplo
├── scripts/                        # Scripts de testing y automatización
│   ├── test-shannon-competitivo.sh
│   ├── test-calculos-reales.sh
│   └── test-shannon-ultra-simple.sh
├── tests/                          # Tests JavaScript
│   ├── direct-api-test.js
│   └── keyword-research-test.js
├── docs/                           # Documentación del proyecto
│   └── WORKFLOW-COMPLETO-FINALIZADO.md
└── assets/                         # Archivos estáticos y ejemplos
    ├── landing-page-ordenadores-reacondicionados.html
    └── ordenadores-reacondicionados-keywords.csv
```

## ⚙️ CONFIGURACIÓN TÉCNICA

### DataForSEO MCP
- **Servidor:** mcp-server-typescript/
- **Credenciales:** Variables de entorno configuradas
- **Location:** 2724 (España)
- **Language:** es (Español)
- **Search Engine:** Google.es

### Comandos de Testing
- `scripts/test-shannon-competitivo.sh` - Test análisis Shannon
- `scripts/test-calculos-reales.sh` - Test cálculos reales
- `scripts/test-shannon-ultra-simple.sh` - Test Shannon simplificado

### Archivos JavaScript
- `tests/direct-api-test.js` - Test directo API DataForSEO
- `tests/keyword-research-test.js` - Test keyword research

## 📊 HERRAMIENTAS DATAFORSEO DISPONIBLES

### Keywords Research
- `google_keyword_overview` - Métricas detalladas keywords
- `google_keywords_ideas` - Expansión keywords relacionadas  
- `google_related_keywords` - Keywords relacionadas SERP
- `google_keyword_suggestions` - Sugerencias keywords
- `google_ads_search_volume` - Volúmenes Google Ads

### SERP Analysis
- `serp_organic_live_advanced` - SERP tiempo real España
- People Also Ask automático
- Related Searches automático
- SERP Features detection

### Competitor Analysis
- `google_domain_competitors` - Competidores automáticos
- `google_ranked_keywords` - Keywords ranking competidores
- `google_domain_intersection` - Gap analysis
- `backlinks_summary` - Análisis backlinks

### Content Analysis
- `content_analysis_search` - Análisis contenido existente
- `content_analysis_summary` - Resumen contenido
- `instant_pages` - Análisis on-page técnico

## 🎯 METODOLOGÍAS IMPLEMENTADAS

### Algoritmos de Análisis
- **Shannon Entropy** - Análisis competitivo keywords
- **MarketMuse-like Scoring** - Puntuación relevancia contenido  
- **Filtrado por Relevancia** - Algoritmo propio
- **Clustering por Intención** - Agrupación semántica
- **Validación Anti-simulación** - Prevención datos falsos

### Procesos Automatizados
- **Detección tipo contenido** - Blog/landing/comercial automático
- **Búsqueda sinónimos naturales** - Expansión vocabulario
- **Análisis entidades SEO** - Extracción entidades automática
- **Agrupación keywords-URL** - Mapping intención-contenido

## 💼 TIPOS DE PROYECTOS SOPORTADOS

### Casos de Uso Principales
1. **Keyword Research** desde cero
2. **Análisis competitivo** profundo  
3. **Auditoría contenido** existente
4. **Briefing SEO** completo
5. **Landing pages** optimizadas
6. **Blog posts** con estrategia

### Sectores Trabajados
- Agencias SEO locales
- E-commerce/Shopify
- SaaS/Software
- Servicios profesionales
- E-learning
- Retail/productos físicos

## 🛠️ COMANDOS FRECUENTES

### Inicio de Proyectos
```bash
/kw-research                    # Comando principal
/content-analyze                # Análisis contenido
/generate-content              # Generación contenido  
/workflow-completo             # Proceso completo
```

### Testing del Sistema
```bash
./scripts/test-shannon-competitivo.sh     # Test análisis competitivo
./scripts/test-calculos-reales.sh         # Test cálculos matemáticos
node tests/direct-api-test.js             # Test API directa
```

### Verificación MCP
```bash
claude mcp list                   # Listar servidores MCP
claude mcp restart dataforseo-global  # Reiniciar servidor
```

## 📝 PLANTILLAS DISPONIBLES

### Templates Core
- `templates/briefing-seo-template.md` - Brief SEO 16 secciones
- `templates/content-briefing-template.json` - Brief contenido JSON
- `templates/blog-post-brief-template.json` - Brief blog posts
- `templates/content-analysis-json-template.json` - Análisis JSON
- `templates/improvements-plan-template.md` - Plan mejoras

### Procesos Documentados
- `templates/proceso-analisis-dataforseo.md` - Proceso técnico completo
- Metodologías en `metodologia/`
- Ejemplos en `contexto/`

## 🎪 WORKFLOW DETERMINISTA

### 1. Inicio Proyecto
- Usar comando `/kw-research` 
- O solicitud natural con contexto cliente

### 2. Recopilación Datos
- Keyword/URL/tema principal
- Nombre cliente para naming
- Competidores (opcional)
- Tipo proyecto (blog/landing/comercial)

### 3. Análisis DataForSEO (automático)
- Keyword research con métricas reales
- SERP analysis con PAA y Related
- Competitor discovery y analysis
- Gap analysis oportunidades

### 4. Generación Entregables
- Briefing MD en `briefings/`
- CSV keywords en `anexos/`
- Análisis JSON en `analisis/`
- Contenido en `contenido/`

### 5. Testing y Validación
- Ejecutar scripts de test
- Validar métricas calculadas
- Verificar consistencia datos

## ⚡ CONFIGURACIÓN ESPAÑA

### Parámetros DataForSEO
- **location_name:** "Spain" 
- **location_code:** 2724
- **language_code:** "es"
- **search_engine:** "google"
- **device:** "desktop"

### Formatos Salida
- Volúmenes en `/mes`
- Precios en EUR
- Fechas formato DD/MM/YYYY
- Idioma outputs: Español

## 🚨 TROUBLESHOOTING COMÚN

### Errores MCP
- Verificar servidor activo: `claude mcp list`
- Reiniciar si necesario: `claude mcp restart`
- Comprobar credenciales DataForSEO

### Datos Inconsistentes  
- Ejecutar tests validación
- Verificar rate limits API
- Comprobar keywords tienen volumen España

### Briefings Incompletos
- Asegurar datos suficientes de DataForSEO
- Verificar competidores en SERP España
- Comprobar intención búsqueda clara

---
**Última actualización:** 08/09/2025
**Estado del proyecto:** ✅ Completamente funcional y organizado
**Sistema:** DataForSEO MCP + Claude Code + Metodologías propias