#!/bin/bash
# Quick test for MacBook Pro - Run this after cloning repo

echo "=== Quick CC Pattern Test on MacBook Pro ==="
echo ""

# Test exact pattern that worked in previous tests
PATTERN="<label class='cc-option-card-label'>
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

echo "Testing with qwen2.5-coder:14b..."
echo ""

# Run test
ollama run qwen2.5-coder:14b "You are a CheckoutChamp expert. Use this EXACT pattern:

$PATTERN

Generate HTML for: 'Buy 3 Get 1 Free', 4 packs, \$79.99, product ID: 47

Provide only the HTML code."

echo ""
echo "=== If successful, next steps: ==="
echo "1. Clone full repository from Mac Mini"
echo "2. Run: ./scripts/test-exact-pattern.sh"
echo "3. Start using patterns for real CC tasks"