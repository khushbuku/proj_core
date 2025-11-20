connection: "looker_demo_dataset_lookml"

# include all the views
include: "/views/**/*.view.lkml"

datagroup: khushbu_s_project_default_datagroup {
  # sql_trigger: SELECT MAX(id) FROM etl_log;;
  max_cache_age: "1 hour"
}

persist_with: khushbu_s_project_default_datagroup

explore: connection_reg_r3 {}

explore: ecommerce_table {}

