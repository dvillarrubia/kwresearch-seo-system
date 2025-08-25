# 🔍 SISTEMA DE KEYWORD RESEARCH AVANZADO

Sistema completo para generar briefings SEO profesionales usando DataForSEO MCP + Claude Code.

## 🚀 Inicio Rápido

### 1. Usar el comando personalizado
```bash
/kw-research
```

### 2. O comenzar manualmente
```
Dime: "Hacer keyword research para [keyword/URL/tema] del cliente [nombre]"
```

## 📁 Estructura del Proyecto

```
kwresearch/
├── .claude/
│   └── commands/
│       └── kw-research.md          # Comando slash personalizado
├── templates/
│   ├── briefing-seo-template.md    # Template briefing completo
│   └── proceso-analisis-dataforseo.md  # Proceso técnico
├── briefings/                      # Briefings generados
├── exports/                        # CSV y datos exportados  
└── README.md                       # Esta guía
```

## 🎯 Características del Sistema

### ✅ Análisis Completo
- **Keywords research** con volúmenes reales (DataForSEO)
- **Análisis SERP** completo con PAA y Related Searches
- **Análisis competitivo** profundo automático
- **Clustering por intención** de búsqueda
- **Gap analysis** vs competidores
- **Análisis de tendencias** estacionales

### ✅ Inteligencia Avanzada
- **People Also Ask** completo con análisis
- **Entidades semánticas** automáticas  
- **Tono de competidores** analizado
- **Customer journey mapping**
- **FAQ automático** generado
- **Ángulos de contenido únicos**

### ✅ Entregables Profesionales
- **Briefing MD completo** (16 secciones)
- **Keywords CSV** exportable
- **Análisis SERP** con screenshots
- **Reporte competidores** detallado
- **Plan de implementación** por fases

## 🔧 Configuración

### Requisitos
- ✅ Claude Code instalado
- ✅ DataForSEO MCP configurado  
- ✅ Credenciales DataForSEO válidas

### Verificar MCP
```bash
claude mcp list
```
Debe aparecer `dataforseo-global` como activo.

## 💡 Casos de Uso

### Escenario 1: Keyword Semilla
```
Input: "marketing digital para pymes"
→ Análisis completo de keyword + competidores descubiertos automáticamente
```

### Escenario 2: URL Cliente (Optimización)
```  
Input: "https://cliente.com/servicios"
→ Análisis de página actual + oportunidades de optimización
```

### Escenario 3: Tema General
```
Input: "fitness para mujeres" 
→ Research completo de nicho + todas las oportunidades
```

### Escenario 4: Con Competidores
```
Input: "marketing digital" + competidores conocidos
→ Gap analysis profundo vs competencia específica
```

## 🎪 Flujo de Trabajo Típico

### 1. Inicio
```bash
/kw-research
```
O decir: "Hacer keyword research para [tema] del cliente [nombre]"

### 2. Recopilación Info
- Keyword/URL/tema
- Nombre cliente  
- Competidores (opcional)

### 3. Análisis Automático (5-10 min)
- Keywords research con DataForSEO
- Análisis SERP y PAA
- Descubrimiento/análisis competidores
- Gap analysis y oportunidades
- Generación de insights

### 4. Entregables
- `briefings/[cliente]-[fecha]-briefing.md`
- `exports/[cliente]-keywords.csv`
- Screenshots SERP (cuando aplique)

## 📊 Herramientas DataForSEO Usadas

### Keywords Research
- `google_keywords_ideas` - Expansión keywords
- `google_related_keywords` - Keywords relacionadas
- `google_ads_search_volume` - Volúmenes reales
- `google_keyword_overview` - Métricas detalladas

### SERP Analysis
- `serp_organic_live_advanced` - SERP España tiempo real
- Extracción PAA, Related Searches, SERP Features

### Competitor Analysis  
- `google_domain_competitors` - Descubrimiento competidores
- `google_ranked_keywords` - Keywords competidores
- `google_domain_intersection` - Gap analysis
- `backlinks_summary` - Análisis enlaces

### Content & Trends
- `content_analysis_search` - Análisis contenido
- `google_trends_explore` - Tendencias temporales
- `instant_pages` - Análisis on-page

## 🌍 Configuración España

- **Location Code:** 2724 (España)
- **Language:** es (Español)  
- **SERP:** Google.es
- **Moneda:** EUR

## 🎯 Ejemplo de Salida

Para `marketing digital para pymes`:

```
📊 BRIEFING SEO AVANZADO - Marketing Digital PYMEs

🎯 RESUMEN EJECUTIVO
- Volumen mensual: 2,400 búsquedas
- Competencia: Media (45/100)
- Oportunidad: Alta - nicho en crecimiento
- Tráfico potencial: 1,200 visitas/mes

🔍 ANÁLISIS KEYWORDS
- 47 keywords principales identificadas
- 23 informacionales, 15 comerciales, 9 transaccionales
- Long-tail de alta conversión detectadas

❓ PEOPLE ALSO ASK (12 preguntas)
- "¿Qué es marketing digital para pequeñas empresas?"
- "¿Cuánto cuesta marketing digital para pymes?"
- [... y FAQ automático generado]

🏆 ANÁLISIS COMPETITIVO
- 8 competidores principales identificados
- Gaps de oportunidad en 23 keywords
- Análisis tono: profesional-cercano dominante

📝 ESTRATEGIA CONTENIDO
- 6 ángulos únicos identificados
- Estructura 2,500 palabras óptima
- 15 oportunidades enlazado interno

[... 16 secciones completas]
```

## ⚡ Tips y Mejores Prácticas

### ✅ Hacer
- Proporcionar contexto del cliente
- Mencionar objetivos específicos
- Incluir competidores conocidos si los hay
- Especificar si es contenido nuevo u optimización

### ❌ Evitar  
- Keywords demasiado genéricas sin contexto
- No especificar el cliente/proyecto
- Pedir análisis de nichos prohibidos

## 🆘 Resolución Problemas

### MCP no funciona
```bash
claude mcp list
claude mcp restart dataforseo-global
```

### Errores DataForSEO
- Verificar créditos disponibles
- Comprobar rate limiting
- Revisar configuración España (location_code: 2724)

### Briefing incompleto
- Verificar que DataForSEO devolvió datos
- Comprobar keyword tiene volumen en España
- Asegurar que existen competidores en SERP

## 📞 Soporte

Para mejorar el sistema o reportar bugs, simplemente dime:
"Quiero mejorar/reportar [descripción del problema]"

---

**Sistema creado para optimizar el workflow de keyword research en agencias SEO**  
*Powered by DataForSEO MCP + Claude Code*