if (query_clickup_custom_fields.data == null || query_clickup_custom_fields.data.fieds == undefined) {
  return null;
}

console.log(query_clickup_custom_fields.data);

for (var i in query_clickup_custom_fields.data.fields) {
  if (query_clickup_custom_fields.data.fields[i].name == "Brand Code" && 
      query_clickup_custom_fields.data.fields[i].type_config != null && 
      query_clickup_custom_fields.data.fields[i].type_config.options.length > 0 ) {
    return query_clickup_custom_fields.data.fields[i].type_config.options;
  }
}

return null;