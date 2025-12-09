view: ecommerce_table {
  sql_table_name: `Looker_Demo_Dataset.ecommerce_table` ;;
  drill_fields: [id]

  dimension: id {
    primary_key: yes
    type: number
    sql: ${TABLE}.id ;;
  }
  dimension: cost {
    type: number
    sql: ${TABLE}.cost ;;
  }
  dimension_group: created {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.created_at ;;
  }
  dimension: product_brand {
    type: string
    sql: ${TABLE}.product_brand ;;
  }
  dimension: product_category {

    type: string
    sql: ${TABLE}.product_category ;;
  }

parameter: categories{
  type: string
  allowed_value: {
    label: "Jurisdiction"
    value: "jurisdiction"
  }
  allowed_value: {
    label: "Substation"
    value: "substation"
  }
  allowed_value: {
    label: "Feeder"
    value: "feeder"
  }
  allowed_value: {
    label: "Transformer"
    value: "transformer"
  }
  allowed_value: {
    label: "Rate Code"
    value: "rate_code"
  }
  allowed_value: {
    label: "Zip Code"
    value: "zip_code"
  }
  allowed_value: {
    label: "Voltage Rating"
    value: "voltage_rating"
  }
}

  dimension: product_department {
    label: "{% if categories._parameter_value == \"'jurisdiction'\" %}
    JURISDICTION NAME
    {% elsif categories._parameter_value == \"'substation'\" %}
    SUBSTATION NAME
    {% elsif categories._parameter_value == \"'feeder'\" %}
    FEEDER NAME
    {% elsif categories._parameter_value == \"'transformer'\" %}
    TRANSFORMER NAME
    {% elsif categories._parameter_value == \"'rate_code'\" %}
    RATECODE
    {% elsif categories._parameter_value == \"'zip_code'\" %}
    ZIPCODE
    {% elsif categories._parameter_value == \"'voltage_rating'\" %}
    VOLTAGERATING
    {% endif %}"
    type: string
    sql: ${TABLE}.product_department ;;
  }
  dimension: product_distribution_center_id {
    type: number
    sql: ${TABLE}.product_distribution_center_id ;;
  }
  dimension: product_id {
    type: number
    sql: ${TABLE}.product_id ;;
  }
  dimension: product_name {
    type: string
    sql: ${TABLE}.product_name ;;
  }
  dimension: product_retail_price {
    type: number
    sql: ${TABLE}.product_retail_price ;;
  }
  dimension: product_sku {
    type: string
    sql: ${TABLE}.product_sku ;;
  }
  dimension_group: sold {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.sold_at ;;
  }
  measure: count {
    type: count
    drill_fields: [id, product_name]
  }
}
