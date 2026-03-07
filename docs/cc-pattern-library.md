# CheckoutChamp Pattern Library
> For LLM-assisted CC page building | Version 1.0 | 2026-03-07

## Purpose
This library provides exact HTML patterns for CheckoutChamp components. Use these patterns when generating CC HTML with LLMs.

## Core Principles
1. **Double-nested labels** - Outer label wrapper, inner interactive label
2. **Radio buttons only** - Never checkboxes for bundle selection
3. **Specific CSS classes** - Use exact CC class names
4. **Data attributes** - Include all required data-* attributes
5. **JS function hooks** - Connect to CC JavaScript functions

---

## 1. BUNDLE TIER SELECTOR (Core Pattern)

### Complete Structure
```html
<!-- Outer wrapper (non-interactive container) -->
<label class="cc-option-card-label" id="cc-id-{{outer_id}}">
  
  <!-- Inner label (interactive radio wrapper) -->
  <label for="cc-id-{{radio_id}}" class="cc-option-card-label prodbundle" id="cc-id-{{inner_id}}">
    
    <div class="cc-option-card">
      
      <!-- Optional corner badge (only on specific tiers) -->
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
      
      <!-- Flavor rows (hidden until radio checked) -->
      <div class="cc-flavor-rows" id="cc-id-{{flavor_rows_id}}">
        <!-- See Variant Dropdowns section -->
      </div>
      
    </div><!-- /.cc-option-card -->
    
  </label><!-- /.prodbundle -->
  
</label><!-- /.cc-option-card-label outer -->
```

### Key Attributes Table
| Attribute | Element | Value | Required |
|-----------|---------|-------|----------|
| `name="radiobundle"` | `<input type="radio">` | Fixed string | ✅ |
| `opencheckboxsection` | `<input type="radio">` | ID of `.cc-flavor-rows` div | ✅ |
| `onclick="checkBoxChange(...)"` | `<input type="radio">` | CC JS function | ✅ |
| `class="cc-option-card-label"` | Outer & inner `<label>` | Fixed | ✅ |
| `class="prodbundle"` | Inner `<label>` only | Fixed | ✅ |
| `data-cc-price` | Price `<span>` | Numeric string | ✅ |
| `data-cc-check-decimal="true"` | Price `<span>` | Fixed | ✅ |

### Badge Patterns
```html
<!-- Corner badge (floating) -->
<div class="cc-corner-badge">{{text}}</div>
<!-- Options: "Limited Time Offer", "Best Deal", "Family Deal" -->

<!-- Save badge (inline in title) -->
<span class="cc-save-badge">
  SAVE <span data-cc-check-decimal="true" data-cc-price="33.99">$33.99</span>
</span>
```

---

## 2. VARIANT / FLAVOR DROPDOWNS

### Flavor Rows Container
```html
<div class="cc-flavor-rows" id="cc-id-{{flavor_rows_id}}">
  <hr class="cc-flavor-divider">
  
  <!-- One row per pack in bundle -->
  <div class="cc-option-main-row cc-flavor-row" id="cc-id-{{row_id}}">
    <div class="cc-option-label">
      <div class="cc-pack-label">{{pack_label}}</div>
      
      <section
        type="section"
        name="product"
        id="cc-id-{{section_id}}"
        value="{{campaign_product_id}}"
        class="section-style fk-product-section fk-product-variant1 fk-display-flex flex-column cc-flavor-product-section"
      >
        <!-- Hidden quantity inputs (see next section) -->
        
        <!-- Flavor dropdown -->
        <div
          class="form-group-div fk-display-flex fk-element-container mb-3 align-items-start"
          data-ccprod-variant-style="dropdown"
          data-ccprod-variant-setting="flavors-dropdown-type3"
          data-variant-type="type3"
        >
          <label style="display: none;">Flavors</label>
          <select
            id="cc-id-{{select_id}}"
            name="variant1"
            type="select"
            class="form-control-custom fk-form-select"
            style="display: block;"
          >
            <option value="{{flavor1}}">{{flavor1_display}}</option>
            <option value="{{flavor2}}">{{flavor2_display}}</option>
            <!-- Add more flavors as needed -->
          </select>
        </div>
      </section>
    </div>
  </div>
</div>
```

### Key Attributes for Variants
| Attribute | Element | Purpose |
|-----------|---------|---------|
| `name="product"` | `<section>` | Identifies as product node |
| `value="{{campaign_product_id}}"` | `<section>` | CC product ID (35, 47, 48, etc.) |
| `name="variant1"` | `<select>` | Variant slot identifier |
| `data-ccprod-variant-style="dropdown"` | Wrapper `<div>` | Rendering mode |
| `class="fk-product-section"` | `<section>` | CC product section class |

---

## 3. QUANTITY INPUTS (Hidden in Bundle Context)

```html
<!-- Inside the <section name="product"> element -->
<div class="form-group-div fk-display-flex fk-element-container mb-3 align-items-start d-none">
  <label style="display: none;">Quantity</label>
  <input
    type="button"
    value="-"
    onclick="minusQuantity('', '', '{{section_id}}', true, event)"
  />
  <input
    type="number"
    name="quantity"
    value="0"
    readonly
  />
  <input
    type="button"
    value="+"
    onclick="plusQuantity('', '{{section_id}}', true, event)"
  />
</div>
```

**Note:** `d-none` class hides these in bundle context. They're present for CC math but invisible to users.

---

## 4. SUBSCRIBE & SAVE TOGGLE

### HTML Structure
```html
<div class="fk-subscribe-section">
  <div class="form-check fk-subscribe-checkbox">
    <input
      type="checkbox"
      id="subscribe-checkbox"
      class="form-check-input fk-form-general-radio-checkbox"
      onclick="checkBoxChange('', '', '', false, event)"
      checked
    />
    <label for="subscribe-checkbox" class="form-check-label fk-subscribe-label">
      Subscribe & Save
      <span class="fk-subscribe-discount">(Save 20%)</span>
    </label>
  </div>
</div>
```

### Group Containers
```html
<!-- Subscribe group (default visible) -->
<div id="subscribe-products">
  <!-- All bundle tier cards go here -->
</div>

<!-- One-time group (default hidden) -->
<div id="one-time-products" style="display: none;">
  <!-- Same structure as subscribe group -->
</div>
```

---

## 5. ADD TO CART BUTTON

```html
<button
  type="button"
  class="fk-button fk-button-primary fk-button-block fk-add-to-cart"
  onclick="addToCart(event, '{{button_id}}')"
  id="fkt-button-{{hash}}"
>
  Add to Cart — <span class="fk-cart-total" data-cc-cart-total="true">$0.00</span>
</button>
```

### Key Attributes
| Attribute | Purpose |
|-----------|---------|
| `onclick="addToCart(event, '{{button_id}}')"` | CC cart function |
| `class="fk-add-to-cart"` | Identifies as ATC button |
| `data-cc-cart-total="true"` | Auto-updates with cart total |

---

## 6. PRODUCT SECTION (`fk-product-section`)

```html
<section
  type="section"
  name="product"
  id="cc-id-{{section_id}}"
  value="{{campaign_product_id}}"
  class="fk-product-section fk-product-variant1 {{additional_classes}}"
>
  <!-- Contains: variant dropdowns, quantity inputs, etc. -->
</section>
```

**Campaign Product IDs:** These are CC internal IDs, not Shopify IDs. Examples: 35, 47, 48.

---

## 7. PRICE DISPLAY SPANS

### Current Price
```html
<span class="cc-price-current">
  <span data-cc-check-decimal="true" data-cc-price="{{price}}">${{price}}</span>
</span>
```

### Original Price (Strikethrough)
```html
<span class="cc-price-original">
  <span data-cc-check-decimal="true" data-cc-price="{{price}}">${{price}}</span>
</span>
```

### Cart Total
```html
<span class="fk-cart-total" data-cc-cart-total="true">$0.00</span>
```

---

## 8. JS FUNCTION MAP

### Core Functions
| Function | Purpose | Parameters |
|----------|---------|------------|
| `checkBoxChange()` | Handles radio/checkbox changes | `(opencheckboxsection, '', section_id, true, event)` |
| `addToCart()` | Adds items to cart | `(event, button_id)` |
| `minusQuantity()` | Decreases quantity | `('', '', section_id, true, event)` |
| `plusQuantity()` | Increases quantity | `('', section_id, true, event)` |
| `displayShipSection()` | Shows shipping section | Called by `checkBoxChange()` |
| `displayPrices()` | Updates price displays | Called by `checkBoxChange()` |

### Function Chain
```
checkBoxChange() → displayShipSection() → displayPrices()
```

---

## 9. SESSIONSTORAGE KEYS

```javascript
// CC stores cart in sessionStorage
sessionStorage["fkCart"] = '{"productId":"quantity"}';

// Example
sessionStorage["fkCart"] = '{"35":"1","47":"0","48":"0"}';
```

**Note:** `sessionStorage` doesn't cross domains. External checkout URLs need URL parameters.

---

## 10. ELEMENT ID PATTERNS

### CC-Generated IDs
- `cc-id-{{random}}` - CC-generated element IDs
- `fkt-button-{{hash}}` - Funnel Kit button IDs
- `fkt-link-{{hash}}` - Funnel Kit link IDs

### Naming Convention
```html
id="cc-id-{{component}}-{{unique}}"
<!-- Examples: -->
id="cc-id-RADIO-abc123"
id="cc-id-FLAVOR-ROWS-def456"
id="cc-id-SECTION-ghi789"
```

---

## 11. KNOWN GOTCHAS

### 1. Double-Nested Labels
❌ **Wrong:** Single label wrapper
✅ **Correct:** Outer label (container) + inner label (interactive)

### 2. Radio vs Checkbox
❌ **Wrong:** `type="checkbox"` for bundle selection
✅ **Correct:** `type="radio"` with `name="radiobundle"`

### 3. Missing opencheckboxsection
❌ **Wrong:** Radio without `opencheckboxsection` attribute
✅ **Correct:** `opencheckboxsection="cc-id-FLAVOR-ROWS"`

### 4. Incorrect Price Attributes
❌ **Wrong:** Plain text prices
✅ **Correct:** `data-cc-price` attributes with `data-cc-check-decimal="true"`

### 5. Wrong Product ID Format
❌ **Wrong:** Shopify product IDs
✅ **Correct:** CC campaign product IDs (35, 47, 48, etc.)

---

## 12. COMMON CC CLASSES

### Bundle Classes
- `cc-option-card-label` - Outer and inner labels
- `cc-option-card` - Main card container
- `cc-option-main-row` - Radio + title + price row
- `cc-flavor-rows` - Flavor dropdown container
- `cc-flavor-row` - Individual flavor row
- `cc-corner-badge` - Floating badge
- `cc-save-badge` - Inline save badge

### Form Classes
- `fk-form-general-radio-checkbox` - Radio/checkbox styling
- `fk-form-radio` - Radio-specific styling
- `fk-form-select` - Dropdown styling
- `form-control-custom` - Custom form control

### Product Classes
- `fk-product-section` - Product section wrapper
- `fk-product-variant1` - Variant slot 1
- `cc-flavor-product-section` - Flavor product section

### Button Classes
- `fk-button` - Base button class
- `fk-button-primary` - Primary button
- `fk-button-block` - Block-level button
- `fk-add-to-cart` - ATC button identifier

---

## 13. TEMPLATE VARIABLES

Replace these in patterns:
- `{{outer_id}}` - Outer label ID
- `{{inner_id}}` - Inner label ID
- `{{radio_id}}` - Radio input ID
- `{{flavor_rows_id}}` - Flavor rows container ID
- `{{section_id}}` - Product section ID
- `{{campaign_product_id}}` - CC product ID (35, 47, 48, etc.)
- `{{tier_title}}` - Tier title (e.g., "Buy 1 Get 1 Free")
- `{{tier_subtitle}}` - Tier subtitle (e.g., "(2 Packs)")
- `{{current_price}}` - Current price (e.g., "35.99")
- `{{original_price}}` - Original price (e.g., "69.98")
- `{{save_amount}}` - Save amount (e.g., "33.99")
- `{{badge_text}}` - Badge text (e.g., "Best Deal")
- `{{pack_label}}` - Pack label (e.g., "Pack #1 Flavor")
- `{{flavor1}}`, `{{flavor2}}` - Flavor values
- `{{flavor1_display}}`, `{{flavor2_display}}` - Flavor display text

---

## USAGE WITH LLMs

### Prompt Template
```
You are a CheckoutChamp page building expert. Use these exact patterns:

[RELEVANT PATTERN SECTION FROM ABOVE]

Task: {{your_task}}

Generate HTML following these patterns exactly. Include all required attributes and classes.
```

### Example Prompt
```
You are a CheckoutChamp page building expert. Use the Bundle Tier Selector pattern.

Task: Generate HTML for a 3-tier bundle selector with:
- Tier 1: Basic, 1 pack, $29.99, no badge
- Tier 2: Popular, 3 packs, $69.99 ($89.97 value), "Most Popular" badge
- Tier 3: Best Value, 6 packs, $119.99 ($179.94 value), "Best Deal" badge

Use product IDs: 35, 47, 48
```

### Quality Checklist
- [ ] Double-nested label structure
- [ ] `type="radio"` with `name="radiobundle"`
- [ ] `opencheckboxsection` attribute present
- [ ] `data-cc-price` attributes on prices
- [ ] Correct CC class names
- [ ] Proper JS function calls
- [ ] Campaign product IDs (not Shopify IDs)
