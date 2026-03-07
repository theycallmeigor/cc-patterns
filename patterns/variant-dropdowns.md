# Variant Dropdowns Pattern

## Flavor Rows Container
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

## Key Attributes
| Attribute | Element | Purpose |
|-----------|---------|---------|
| `name="product"` | `<section>` | Identifies as product node |
| `value="{{campaign_product_id}}"` | `<section>` | CC product ID (35, 47, 48, etc.) |
| `name="variant1"` | `<select>` | Variant slot identifier |
| `data-ccprod-variant-style="dropdown"` | Wrapper `<div>` | Rendering mode |
| `class="fk-product-section"` | `<section>` | CC product section class |

## Example: 2-Pack Bundle
```html
<div class="cc-flavor-rows" id="cc-id-FLAVOR-ROWS-123">
  <hr class="cc-flavor-divider">
  
  <!-- Pack 1 -->
  <div class="cc-option-main-row cc-flavor-row" id="cc-id-ROW-1">
    <div class="cc-option-label">
      <div class="cc-pack-label">Pack #1 Flavor</div>
      <section
        type="section"
        name="product"
        id="cc-id-SECTION-1"
        value="47"
        class="section-style fk-product-section fk-product-variant1 fk-display-flex flex-column cc-flavor-product-section"
      >
        <div
          class="form-group-div fk-display-flex fk-element-container mb-3 align-items-start"
          data-ccprod-variant-style="dropdown"
          data-ccprod-variant-setting="flavors-dropdown-type3"
          data-variant-type="type3"
        >
          <label style="display: none;">Flavors</label>
          <select
            id="cc-id-SELECT-1"
            name="variant1"
            type="select"
            class="form-control-custom fk-form-select"
            style="display: block;"
          >
            <option value="peppermint">Peppermint</option>
            <option value="spearmint">Spearmint</option>
            <option value="ginger">Ginger</option>
          </select>
        </div>
      </section>
    </div>
  </div>
  
  <!-- Pack 2 -->
  <div class="cc-option-main-row cc-flavor-row" id="cc-id-ROW-2">
    <div class="cc-option-label">
      <div class="cc-pack-label">Pack #2 Flavor</div>
      <section
        type="section"
        name="product"
        id="cc-id-SECTION-2"
        value="47"
        class="section-style fk-product-section fk-product-variant1 fk-display-flex flex-column cc-flavor-product-section"
      >
        <div
          class="form-group-div fk-display-flex fk-element-container mb-3 align-items-start"
          data-ccprod-variant-style="dropdown"
          data-ccprod-variant-setting="flavors-dropdown-type3"
          data-variant-type="type3"
        >
          <label style="display: none;">Flavors</label>
          <select
            id="cc-id-SELECT-2"
            name="variant1"
            type="select"
            class="form-control-custom fk-form-select"
            style="display: block;"
          >
            <option value="peppermint">Peppermint</option>
            <option value="spearmint">Spearmint</option>
            <option value="ginger">Ginger</option>
          </select>
        </div>
      </section>
    </div>
  </div>
</div>
```

## LLM Prompt Template
```
You are a CheckoutChamp expert. Use this variant dropdown pattern:

[PATTERN ABOVE]

Generate flavor rows for a {{pack_count}}-pack bundle with product ID {{product_id}}.
Flavors: {{flavor_list}}
```