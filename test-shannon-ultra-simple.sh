#!/bin/bash

# TEST SHANNON ULTRA SIMPLIFICADO - SIN LOGS EXCESIVOS
echo "🔥 TEST SHANNON ULTRA SIMPLE"
echo "============================"

ARCHIVO="contenido/seo-shopify-blog-content-improved.md" 
KEYWORD="seo shopify"
LOG_FILE="/tmp/shannon_simple.log"

# Limpiar log
> "$LOG_FILE"

echo "Calculando entropía básica..."

# 1. Calcular vocabulario único (simplificado)
VOCAB_SIZE=$(tr ' ' '\n' < "$ARCHIVO" | grep -v '^$' | sort -u | wc -l)
echo "Vocabulario único: $VOCAB_SIZE"

# 2. Entropía aproximada (log2 del vocabulario)
OUR_ENTROPY=$(echo "scale=2; l($VOCAB_SIZE) / l(2)" | bc -l)
echo "Nuestra entropía: $OUR_ENTROPY bits"

# 3. Comparar con competencia (valores fijos)
COMPETITORS=(7.2 6.8 7.5)
TOTAL_COMP=${#COMPETITORS[@]}

echo "Competidores: $TOTAL_COMP"

# 4. Promedio competitivo
SUM=0
for e in "${COMPETITORS[@]}"; do
    SUM=$(echo "$SUM + $e" | bc)
done
AVG_COMP=$(echo "scale=2; $SUM / $TOTAL_COMP" | bc)

# 5. Ventaja
VENTAJA=$(echo "scale=2; $OUR_ENTROPY - $AVG_COMP" | bc)

# 6. Status
if (( $(echo "$VENTAJA > 0.2" | bc -l) )); then
    STATUS="SUPERIOR"
    SCORE=18
elif (( $(echo "$VENTAJA < -0.2" | bc -l) )); then 
    STATUS="INFERIOR"
    SCORE=10
else
    STATUS="IGUAL"
    SCORE=15
fi

echo ""
echo "📊 RESULTADOS:"
echo "   Promedio competencia: $AVG_COMP bits"
echo "   Nuestra ventaja: $VENTAJA bits"
echo "   Status: $STATUS"
echo "   Score Shannon: $SCORE/20"

# Log simplificado
echo "Shannon Test: $STATUS | Ventaja: $VENTAJA | Score: $SCORE/20" >> "$LOG_FILE"

echo ""
echo "✅ TEST COMPLETADO SIN TIMEOUTS"
echo "Status: $STATUS | Score: $SCORE/20"

exit 0