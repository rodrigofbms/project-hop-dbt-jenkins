-- Define que os schemas criados no 'dbt_project.yml' sejam os que vão ser criados no banco de dados,
-- ao invés de ter que ficar adicionando linhas de perfis no 'profiles.yml' para definir schemas diferentes
{% macro generate_schema_name(custom_schema_name, node) %}
    {{ custom_schema_name }}
{% endmacro %}