#!/bin/bash
# Test exact CC patterns with Ollama

echo "=== Testing EXACT CC Patterns ==="
echo ""

# Load exact pattern from test results
EXACT_PATTERN="<label class='cc-option-card-label'>
  <label class='cc-option-card-label prodbundle'>
    <div class='cc-option-card'>
      <input type='radio' name='radiobundle' 
      opencheckboxsection='cc-id-FLAVOR' onclick='checkBoxChange(...)'>
      <div class='cc-option-label'>
        <div class='cc-option-title'>TITLE</div>
      </div>
      <div class='cc-option-price'>
        <span class='cc-price-current'>
          <span data-cc-price='PRICE'>\$PRICE</span>
        </span>
      </div>
    </div>
  </label>
</label>"

echo "Pattern loaded. Running test..."

# Test 1: Single tier
echo ""
echo "=== Test 1: Single Tier ==="
PROMPT1="You are a CheckoutChamp expert. Use this EXACT pattern:

$EXACT_PATTERN

Generate HTML for: 'Buy 2 Get 1 Free', 3 packs, \$49.99, product ID: 47"

echo "Running Test 1..."
ollama run qwen2.5-coder:14b "$PROMPT1"

# Test 2: Multiple tiers
echo ""
echo "=== Test 2: 3-Tier Bundle ==="
PROMPT2="You are a CheckoutChamp expert. Use this EXACT pattern for EACH tier:

$EXACT_PATTERN

Generate HTML for 3-tier bundle:
- Tier 1: 'Buy 1', 1 pack, \$29.99, product ID: 35
- Tier 2: 'Buy 3 Get 1 Free', 4 packs, \$69.99, product ID: 47  
- Tier 3: 'Buy 6 Get 2 Free', 8 packs, \$119.99, product ID: 48

Wrap all tiers in: <div class='cc-bundle-selector'>"

echo "Running Test 2..."
ollama run qwen2.5-coder:14b "$PROMPT2"

# Test 3: With improvements
echo ""
echo "=== Test 3: Enhanced Pattern ==="
ENHANCED_PATTERN="<label class='cc-option-card-label' id='cc-id-OUTER'>
  <label for='cc-id-RADIO' class='cc-option-card-label prodbundle' id='cc-id-INNER'>
    <div class='cc-option-card'>
      <div class='cc-option-main-row'>
        <input type='radio' name='radiobundle' id='cc-id-RADIO' value='' opencheckboxsection='cc-id-FLAVOR-ROWS' onclick='checkBoxChange(this.getAttribute(\"opencheckboxsection\"), \"\", \"cc-id-SECTION\", true, event)' class='fk-form-general-radio-checkbox fk-form-radio cc-native-radio fk-product-radio'>
        <div class='cc-option-label'>
          <div class='cc-option-title'>TITLE</div>
          <div class='cc-option-subtitle'>(X Packs)</div>
        </div>
        <div class='cc-option-price'>
          <span class='cc-price-current'>
            <span data-cc-check-decimal='true' data-cc-price='PRICE'>\$PRICE</span>
          </span>
        </div>
      </div>
    </div>
  </label>
</label>"

PROMPT3="You are a CheckoutChamp expert. Use this ENHANCED exact pattern:

$ENHANCED_PATTERN

Generate HTML for: 'Buy 3', 3 packs, \$69.99, product ID: 47"

echo "Running Test 3..."
ollama run qwen2.5-coder:14b "$PROMPT3"

echo ""
echo "=== Evaluation Checklist ==="
echo "For each output, check:"
echo "1. ✅ Double-nested labels (outer + inner)"
echo "2. ✅ type='radio' with name='radiobundle'"
echo "3. ✅ opencheckboxsection attribute present"
echo "4. ✅ onclick='checkBoxChange(...)' function"
echo "5. ✅ data-cc-price attribute on price span"
echo "6. ✅ Correct CC class names"
echo ""
echo "If all 6 checks pass → Pattern works perfectly!"