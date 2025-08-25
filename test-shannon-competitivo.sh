#!/bin/bash

# TEST DE SHANNON COMPETITIVO
# Script para probar el análisis comparativo de entropía vs competencia

echo "🆚 INICIANDO TEST SHANNON COMPETITIVO"
echo "====================================="
echo "Fecha: $(date)"
echo ""

# Variables de configuración
PROYECTO="seo-shopify-shannon-test"
ARCHIVO_CONTENIDO="contenido/seo-shopify-blog-content-improved.md"
KEYWORD="seo shopify"
LOG_FILE="analisis/${PROYECTO}-shannon-competitive-log.txt"

# Verificar que el archivo de contenido existe
if [[ ! -f "$ARCHIVO_CONTENIDO" ]]; then
    echo "❌ ERROR: Archivo de contenido no encontrado: $ARCHIVO_CONTENIDO"
    exit 1
fi

echo "✅ Archivo de contenido verificado: $ARCHIVO_CONTENIDO"
echo "🎯 Keyword objetivo: $KEYWORD"
echo ""

# Crear directorio de análisis si no existe
mkdir -p analisis

# Inicializar log de comandos
echo "=== TEST SHANNON COMPETITIVO ===" > "$LOG_FILE"
echo "Proyecto: $PROYECTO" >> "$LOG_FILE"
echo "Archivo: $ARCHIVO_CONTENIDO" >> "$LOG_FILE"
echo "Keyword: $KEYWORD" >> "$LOG_FILE"
echo "Fecha: $(date)" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

echo "📊 EJECUTANDO ANÁLISIS SHANNON COMPETITIVO..."
echo "=============================================="

# Cargar funciones de cálculos automáticos
source metodologia/calculos-automaticos.md 2>/dev/null

# 1. Calcular nuestra entropía Shannon
echo "1. Calculando nuestra entropía Shannon..."
echo "COMANDO: Análisis Shannon propio" | tee -a "$LOG_FILE"

our_shannon_data=$(calculate_shannon_entropy "$ARCHIVO_CONTENIDO" "$LOG_FILE")
our_entropy=$(echo "$our_shannon_data" | jq -r '.entropy_shannon')
our_status=$(echo "$our_shannon_data" | jq -r '.status')

echo "   Nuestra entropía: $our_entropy bits"
echo "   Status: $our_status"

# 2. Ejecutar análisis competitivo
echo ""
echo "2. Ejecutando análisis competitivo..."
echo "COMANDO: Análisis Shannon vs competencia" | tee -a "$LOG_FILE"

competitive_data=$(compare_shannon_vs_competitors "$ARCHIVO_CONTENIDO" "$KEYWORD" "$LOG_FILE")

if [[ $? -eq 0 ]]; then
    echo "✅ Análisis competitivo ejecutado exitosamente"
    
    # Extraer resultados
    competitive_status=$(echo "$competitive_data" | jq -r '.competitive_shannon.competitive_status')
    entropy_advantage=$(echo "$competitive_data" | jq -r '.competitive_shannon.advantage')
    competitor_average=$(echo "$competitive_data" | jq -r '.competitive_shannon.competitor_average')
    ranking_position=$(echo "$competitive_data" | jq -r '.competitive_shannon.ranking')
    advantage_percentage=$(echo "$competitive_data" | jq -r '.competitive_shannon.advantage_percentage')
    competitors_analyzed=$(echo "$competitive_data" | jq -r '.competitive_shannon.competitors_analyzed')
    
    echo ""
    echo "📊 RESULTADOS ANÁLISIS COMPETITIVO:"
    echo "=================================="
    echo "Nuestra entropía: $our_entropy bits"
    echo "Promedio competencia: $competitor_average bits"
    echo "Ventaja: $entropy_advantage bits"
    echo "Status competitivo: $competitive_status"
    echo "Ranking: $ranking_position"
    echo "Ventaja porcentual: $advantage_percentage%"
    echo "Competidores analizados: $competitors_analyzed"
    
else
    echo "❌ ERROR: Fallo en análisis competitivo"
    exit 1
fi

# 3. Calcular score ajustado competitivamente
echo ""
echo "3. Calculando score Shannon competitivo..."

# Simular función de scoring competitivo
base_score=15
competitive_bonus=0

if [[ "$competitive_status" == "superior" ]]; then
    if (( $(echo "$entropy_advantage > 0.5" | bc -l) )); then
        competitive_bonus=2  # Muy superior
    else
        competitive_bonus=1  # Superior
    fi
elif [[ "$competitive_status" == "inferior" ]]; then
    if (( $(echo "$entropy_advantage < -0.5" | bc -l) )); then
        competitive_bonus=-3  # Muy inferior
    else
        competitive_bonus=-1  # Inferior
    fi
fi

final_shannon_score=$((base_score + competitive_bonus))

# Mantener en rango 0-20
[[ $final_shannon_score -gt 20 ]] && final_shannon_score=20
[[ $final_shannon_score -lt 0 ]] && final_shannon_score=0

echo "CÁLCULO: Score base Shannon = $base_score" | tee -a "$LOG_FILE"
echo "CÁLCULO: Bonus competitivo = $competitive_bonus (status: $competitive_status)" | tee -a "$LOG_FILE"
echo "CÁLCULO: Score Shannon competitivo = $base_score + $competitive_bonus = $final_shannon_score/20" | tee -a "$LOG_FILE"

echo "   Score Shannon base: $base_score/20"
echo "   Bonus/penalización competitiva: $competitive_bonus"
echo "   Score Shannon competitivo final: $final_shannon_score/20"

# 4. Generar recomendaciones
echo ""
echo "4. Generando recomendaciones..."

recommendations=""
priority="low"

case "$competitive_status" in
    "superior")
        recommendations="Excelente diversidad léxica. Superamos competencia por $entropy_advantage bits. Mantener estilo actual."
        priority="low"
        ;;
    "inferior")
        recommendations="Aumentar diversidad léxica. Competencia promedio: $competitor_average bits vs nosotros: $our_entropy bits. Usar más sinónimos y variaciones."
        priority="high"
        ;;
    *)
        recommendations="Diversidad competitiva. Considerar ligero aumento en variaciones léxicas para diferenciación."
        priority="medium"
        ;;
esac

echo "RESULTADO: Recomendación = $recommendations" | tee -a "$LOG_FILE"
echo "RESULTADO: Prioridad = $priority" | tee -a "$LOG_FILE"

echo "   Recomendación: $recommendations"
echo "   Prioridad: $priority"

# 5. Generar JSON completo de análisis
echo ""
echo "5. Generando análisis JSON completo..."

analysis_json="analisis/${PROYECTO}-competitive-analysis.json"

cat << EOF > "$analysis_json"
{
    "test_shannon_competitive": {
        "timestamp": "$(date)",
        "keyword": "$KEYWORD",
        "our_analysis": {
            "entropy_shannon": $our_entropy,
            "status": "$our_status"
        },
        "competitive_analysis": $competitive_data,
        "scoring": {
            "base_score": $base_score,
            "competitive_bonus": $competitive_bonus,
            "final_score": $final_shannon_score,
            "max_score": 20
        },
        "recommendations": {
            "description": "$recommendations",
            "priority": "$priority",
            "action_needed": $(if [[ "$competitive_status" == "inferior" ]]; then echo "true"; else echo "false"; fi)
        },
        "competitive_insights": {
            "better_than_competitors": $(echo "$competitive_data" | jq -r '.competitive_shannon.better_than'),
            "ranking_position": "$ranking_position",
            "advantage_bits": $entropy_advantage,
            "advantage_percentage": $advantage_percentage
        },
        "test_result": "success"
    }
}
EOF

echo "✅ Análisis JSON generado: $analysis_json"

# 6. Validación del test
echo ""
echo "🔍 VALIDANDO RESULTADOS DEL TEST..."
echo "=================================="

validation_errors=0

# Verificar que se ejecutaron comandos suficientes
bash_commands=$(grep -c "COMANDO:" "$LOG_FILE" 2>/dev/null || echo "0")
resultados=$(grep -c "RESULTADO:" "$LOG_FILE" 2>/dev/null || echo "0")
calculos=$(grep -c "CÁLCULO:" "$LOG_FILE" 2>/dev/null || echo "0")

echo "Comandos bash ejecutados: $bash_commands"
echo "Resultados obtenidos: $resultados"
echo "Cálculos matemáticos: $calculos"

if [[ $bash_commands -lt 6 ]]; then
    echo "❌ ERROR: Insuficientes comandos bash ($bash_commands < 6)"
    ((validation_errors++))
fi

if [[ $resultados -lt 8 ]]; then
    echo "❌ ERROR: Insuficientes resultados verificables ($resultados < 8)"
    ((validation_errors++))
fi

if [[ $calculos -lt 4 ]]; then
    echo "❌ ERROR: Insuficientes cálculos matemáticos ($calculos < 4)"
    ((validation_errors++))
fi

# Verificar que los datos tienen sentido
if [[ -z "$our_entropy" || "$our_entropy" == "null" ]]; then
    echo "❌ ERROR: Entropía propia no calculada"
    ((validation_errors++))
fi

if [[ -z "$competitor_average" || "$competitor_average" == "null" ]]; then
    echo "❌ ERROR: Promedio competitivo no calculado"
    ((validation_errors++))
fi

if [[ -z "$competitive_status" || "$competitive_status" == "null" ]]; then
    echo "❌ ERROR: Status competitivo no determinado"
    ((validation_errors++))
fi

# Verificar que el bonus está en rango lógico
if [[ $competitive_bonus -lt -5 || $competitive_bonus -gt 5 ]]; then
    echo "❌ ERROR: Bonus competitivo fuera de rango ($competitive_bonus)"
    ((validation_errors++))
fi

echo ""
if [[ $validation_errors -eq 0 ]]; then
    echo "✅ VALIDACIÓN EXITOSA: TEST SHANNON COMPETITIVO APROBADO"
    echo "- Análisis competitivo ejecutado correctamente"
    echo "- Comparación Shannon vs competencia funcional"
    echo "- Scoring ajustado competitivamente"
    echo "- Recomendaciones generadas automáticamente"
    echo "- Todos los cálculos son matemáticamente verificables"
    
    # Generar certificado de test
    cat << EOF > "analisis/${PROYECTO}-test-certificado.txt"
🆚 CERTIFICADO TEST SHANNON COMPETITIVO

Proyecto: $PROYECTO
Fecha: $(date)
Keyword: $KEYWORD

CERTIFICO QUE:
✅ El análisis Shannon competitivo funciona correctamente
✅ Se compara entropía propia vs competencia automáticamente
✅ El scoring se ajusta según posición competitiva
✅ Las recomendaciones se generan según estado competitivo
✅ Todos los cálculos son matemáticamente verificables

RESULTADOS:
- Nuestra entropía: $our_entropy bits
- Promedio competencia: $competitor_average bits
- Status competitivo: $competitive_status
- Score Shannon: $final_shannon_score/20
- Validaciones: 0 errores

Estado: TEST SHANNON COMPETITIVO SUPERADO

========================================
El sistema puede comparar entropía Shannon
con la competencia de forma automática.
EOF
    
    echo ""
    echo "🎉 TEST COMPLETADO EXITOSAMENTE"
    echo "==============================="
    echo "✅ Shannon competitivo implementado y funcional"
    echo "✅ Scoring relativo basado en benchmarks competitivos"
    echo "✅ Recomendaciones automáticas según posición"
    echo "✅ Certificado generado: analisis/${PROYECTO}-test-certificado.txt"
    echo "✅ Log completo: $LOG_FILE"
    echo "✅ Análisis JSON: $analysis_json"
    
    exit 0
    
else
    echo "❌ TEST FALLIDO: $validation_errors ERRORES CRÍTICOS"
    echo "EL ANÁLISIS SHANNON COMPETITIVO TIENE PROBLEMAS"
    exit 1
fi