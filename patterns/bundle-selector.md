# Bundle Selector Pattern

## Core Structure
```html
<!-- Outer wrapper (non-interactive container) -->
<label class="cc-option-card-label" id="cc-id-{{outer_id}}">
  
  <!-- Inner label (interactive radio wrapper) -->
  <label for="cc-id-{{radio_id}}" class="cc-option-card-label prodbundle" id="cc-id-{{inner_id}}">
    
    <div class="cc-option-card">
      
      <!-- Optional corner badge -->
      <div class="cc-corner-badge">{{badge_text}}</div>
      
      <!-- Main row: radio + title + price -->
      <div class="cc-option-main-row">
        <input
          type="radio"
          name="radiobundle"
          id="cc-id-{{radio_id}}"
          value=""
          opencheckboxsection="cc-id-{{flavor_rows_id}}"
          onclick="checkBoxChange(this.getAttribute('opencheckboxsection'), '', '{{section_id}}', true, event)"
          class="fk-form-general-radio-checkbox fk-form-radio cc-native-radio fk-product-radio"
          {{checked_if_default}}
        />
        
        <!-- Title section -->
        <div class="cc-option-label">
          <div class="cc-option-title">
            {{tier_title}}
            <!-- Optional save badge -->
            <span class="cc-save-badge">
              SAVE <span data-cc-check-decimal="true" data-cc-price="{{save_amount}}">${{save_amount}}</span>
            </span>
          </div>
          <div class="cc-option-subtitle">{{tier_subtitle}}</div>
        </div>
        
        <!-- Price section -->
        <div class="cc-option-price">
          <span class="cc-price-current">
            <span data-cc-check-decimal="true" data-cc-price="{{current_price}}">${{current_price}}</span>
          </span>
          <span class="cc-price-original">
            <span data-cc-check-decimal="true" data-cc-price="{{original_price}}">${{original_price}}</span>
          </span>
        </div>
      </div>
      
      <!-- Flavor rows container -->
      <div class="cc-flavor-rows" id="cc-id-{{flavor_rows_id}}">
        <!-- See variant-dropdowns.md -->
      </div>
      
    </div>
    
  </label>
  
</label>
```

## Required Attributes
| Attribute | Element | Value | Required |
|-----------|---------|-------|----------|
| `name="radiobundle"` | `<input>` | Fixed string | ✅ |
| `opencheckboxsection` | `<input>` | ID of `.cc-flavor-rows` div | ✅ |
| `onclick="checkBoxChange(...)"` | `<input>` | CC JS function | ✅ |
| `class="cc-option-card-label"` | Both labels | Fixed | ✅ |
| `class="prodbundle"` | Inner label only | Fixed | ✅ |
| `data-cc-price` | Price spans | Numeric string | ✅ |
| `data-cc-check-decimal="true"` | Price spans | Fixed | ✅ |

## Badge Options
```html
<!-- Corner badges -->
<div class="cc-corner-badge">Most Popular</div>
<div class="cc-corner-badge">Best Deal</div>
<div class="cc-corner-badge">Family Deal</div>
<div class="cc-corner-badge">Limited Time Offer</div>

<!-- Save badge (inline) -->
<span class="cc-save-badge">
  SAVE <span data-cc-check-decimal="true" data-cc-price="33.99">$33.99</span>
</span>
```

## Common Configurations

### 2-Tier Bundle
```html
<!-- Tier 1: Basic -->
<label class="cc-option-card-label" id="cc-id-TIER1-OUTER">
  <label for="cc-id-TIER1-RADIO" class="cc-option-card-label prodbundle" id="cc-id-TIER1-INNER">
    <!-- ... -->
    <div class="cc-option-title">Buy 1</div>
    <div class="cc-option-subtitle">(1 Pack)</div>
    <!-- Price: $29.99 -->
  </label>
</label>

<!-- Tier 2: Popular -->
<label class="cc-option-card-label" id="cc-id-TIER2-OUTER">
  <label for="cc-id-TIER2-RADIO" class="cc-option-card-label prodbundle" id="cc-id-TIER2-INNER">
    <!-- ... -->
    <div class="cc-corner-badge">Most Popular</div>
    <div class="cc-option-title">Buy 3 Get 1 Free</div>
    <div class="cc-option-subtitle">(4 Packs)</div>
    <!-- Price: $69.99 ($89.97 value) -->
  </label>
</label>
```

### 3-Tier Bundle
Add Tier 3 with "Best Deal" badge and larger pack count.

## Validation Rules
1. ✅ Must have double-nested labels
2. ✅ Must use `type="radio"` with `name="radiobundle"`
3. ✅ Must include `opencheckboxsection` attribute
4. ✅ Must have `data-cc-price` on all price spans
5. ✅ Must use correct CC class names

## LLM Prompt Template
```
You are a CheckoutChamp expert. Use this bundle selector pattern:

[PATTERN ABOVE]

Generate HTML for {{description}} with:
- {{tier_count}} tiers
- Product IDs: {{product_ids}}
- Prices: {{prices}}
- Badges: {{badges}}

Include all required attributes and follow the pattern exactly.
```