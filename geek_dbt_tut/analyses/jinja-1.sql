{%- set apples = ['gala', 'fuji', 'Cherry', 'Mcintosh', 'honey crisp']  -%}

{% for name in apples %}

    {% if name == 'Mcintosh' %}
    
        {{name}}
    
    {% else %}
        
        I hate {{name}}

    {% endif %}

{% endfor %}