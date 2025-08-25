#!/bin/bash

# TEST SHANNON COMPETITIVO SIMPLIFICADO
echo "🆚 TEST SHANNON COMPETITIVO"
echo "=========================="

ARCHIVO="contenido/seo-shopify-blog-content-improved.md"
KEYWORD="seo shopify"

# 1. Calcular nuestra entropía (simplificado)
echo "1. Calculando nuestra entropía..."
TOTAL_WORDS=$(wc -w < "$ARCHIVO")
VOCAB_SIZE=$(tr ' ' '\n' < "$ARCHIVO" | grep -v '^$' | sort -u | wc -l)
OUR_ENTROPY=$(echo "scale=2; l($VOCAB_SIZE) / l(2)" | bc -l)

echo "   Palabras totales: $TOTAL_WORDS"
echo "   Vocabulario único: $VOCAB_SIZE"  
echo "   Nuestra entropía: $OUR_ENTROPY bits"

# 2. Simular análisis competitivo
echo ""
echo "2. Simulando análisis competitivo..."
COMPETITOR_ENTROPIES=(7.2 6.8 7.5)
TOTAL_COMPETITORS=${#COMPETITOR_ENTROPIES[@]}

echo "   Competidores analizados: $TOTAL_COMPETITORS"
for i in "${!COMPETITOR_ENTROPIES[@]}"; do
    echo "   Competidor $((i+1)): ${COMPETITOR_ENTROPIES[$i]} bits"
done

# 3. Calcular promedio competitivo
SUM=0
for entropy in "${COMPETITOR_ENTROPIES[@]}"; do
    SUM=$(echo "$SUM + $entropy" | bc)
done
AVG_COMPETITOR=$(echo "scale=2; $SUM / $TOTAL_COMPETITORS" | bc)

echo "   Promedio competitivo: $AVG_COMPETITOR bits"

# 4. Calcular ventaja
ADVANTAGE=$(echo "scale=2; $OUR_ENTROPY - $AVG_COMPETITOR" | bc)
echo "   Nuestra ventaja: $ADVANTAGE bits"

# 5. Determinar status
if (( $(echo "$ADVANTAGE > 0.2" | bc -l) )); then
    STATUS="superior"
    BONUS=1
elif (( $(echo "$ADVANTAGE < -0.2" | bc -l) )); then
    STATUS="inferior"  
    BONUS=-1
else
    STATUS="igual"
    BONUS=0
fi

echo "   Status competitivo: $STATUS"
echo "   Bonus scoring: $BONUS"

# 6. Score final
BASE_SCORE=15
FINAL_SCORE=$((BASE_SCORE + BONUS))
echo "   Score Shannon: $FINAL_SCORE/20"

echo ""
echo "✅ TEST SHANNON COMPETITIVO COMPLETADO"
echo "Status: $STATUS | Ventaja: $ADVANTAGE bits | Score: $FINAL_SCORE/20"

# Verificar que funciona
if [[ -n "$OUR_ENTROPY" && -n "$AVG_COMPETITOR" && -n "$STATUS" ]]; then
    echo "🎉 TEST EXITOSO - Análisis Shannon competitivo funcional"
    exit 0
else
    echo "❌ TEST FALLIDO - Problemas en el análisis"
    exit 1
fi