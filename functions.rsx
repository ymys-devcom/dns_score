<GlobalFunctions>
  <SqlQueryUnified
    id="query_stats"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    importedQueryInputs={{
      ordered: [
        { StartDate: "{{ dateRange.value.start }}" },
        { EndDate: "{{ dateRange.value.end }}" },
      ],
    }}
    isImported={true}
    playgroundQueryName="dns_score_get"
    playgroundQueryUuid="95dec234-a39d-4ea7-a853-7ea1ecd6db6a"
    query={include("./lib/query_stats.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.52.1"
    transformer="// Query results are available as the `data` variable
return data"
    warningCodes={[]}
  >
    <Event
      id="a38ff984"
      event="success"
      method="trigger"
      params={{ ordered: [] }}
      pluginId="init"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <RESTQuery
    id="query_enrich_add"
    body={'{\n  "skus": {{ pyNumbers }},\n  "mpProductIds": {{ miraklIDs }}\n}'}
    bodyType="raw"
    confirmationMessage="Are you sure you want to submit {{ scoreTable.selectedRows.length }} products for enrichment?"
    headers="[]"
    importedQueryInputs={{
      pyNumbers: "{{ pyNumbers }}",
      miraklIDs: "{{ mpIDs }}",
    }}
    isImported={true}
    playgroundQueryName="product_enrichment_add"
    playgroundQueryUuid="e404e215-f245-4c1b-b1d8-1f1e7a33598e"
    query="enrich/queue-products"
    requireConfirmation="{{ scoreTable.selectedRows.length >= 10 }}"
    resourceDisplayName="PYR API"
    resourceName="a0b2a44f-d4fa-4edd-9add-d373e82fdc3d"
    runWhenModelUpdates={false}
    showFailureToaster={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    type="PUT"
  >
    <Event
      id="5cc024ad"
      event="success"
      method="clearSelection"
      params={{}}
      pluginId="scoreTable"
      type="widget"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="7d803fdd"
      event="success"
      method="showNotification"
      params={{
        map: {
          options: {
            notificationType: "success",
            title: "Enrichment",
            description:
              "{{ scoreTable.selectedRows.length }} product(s) have been submitted for enrichment.",
          },
        },
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="8725aaa8"
      event="success"
      method="run"
      params={{
        map: {
          src: 'console.log("API Call: ", query_enrich_add.metadata.request);',
        },
      }}
      pluginId=""
      type="script"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="1e694d5d"
      event="failure"
      method="showNotification"
      params={{
        map: {
          options: {
            notificationType: "error",
            title: "Enrichment Submit Failed",
            description:
              "Selected products failed to submit for enrichment. \n({{ query_enrich_add.data.error }})",
            duration: "10",
          },
        },
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
  </RESTQuery>
  <WorkflowRun
    id="queryGAStats"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    notificationDuration={4.5}
    resourceName="WorkflowRun"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType="run-workflow"
    workflowBlockUuid={null}
    workflowId="a9143440-53ed-47c0-b6d4-1b411e069582"
    workflowRunBodyType="json"
    workflowRunExecutionType="async"
    workflowRunId={null}
  />
  <OpenAPIQuery
    id="queryTopQueries"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    method="post"
    operationId="webmasters_searchanalytics_query"
    parameterDynamicStates={
      '{"siteUrl":false,"upload_protocol":false,"key":false,"$.xgafv":false,"alt":false,"callback":false,"uploadType":false,"access_token":false,"oauth_token":false,"fields":false,"prettyPrint":false,"quotaUser":false}'
    }
    parameterMetadata=""
    parameters={'{"siteUrl":"https://www.pyramydair.com"}'}
    path="/webmasters/v3/sites/{siteUrl}/searchAnalytics/query"
    requestBody={
      '{"dimensions":["PAGE","QUERY"],"rowLimit":"1000","startDate":"{{dateRange.value.start}}","endDate":"{{dateRange.value.end}}","dimensionFilterGroups":[{"filters":[{"dimension":"PAGE","operator":"CONTAINS","expression":"/product/"},{"dimension":"PAGE","operator":"CONTAINS","expression":"?{{productType}}={{productID}}"}]}]}'
    }
    requestBodyDynamicStates={
      '{"aggregationType":false,"dataState":false,"dimensionFilterGroups":[{}],"dimensions":false,"endDate":false,"rowLimit":false,"searchType":false,"startDate":false,"startRow":false}'
    }
    requestBodyMetadata={'{"dimensionFilterGroups":[{"filters":[{}]},{},{}]}'}
    resourceDisplayName="GoogleSarch"
    resourceName="2d93df21-7bc5-462b-8b11-9eda047105ec"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  >
    <Event
      id="a9ce8983"
      event="failure"
      method="showNotification"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { notificationType: "error" },
                { title: "Queries not loaded" },
                {
                  description:
                    "Failed to get top queries for the product. Please try again later or contact support. \n\nMore details: {{queryTopQueries.error}}",
                },
                { duration: "10" },
              ],
            },
          },
        ],
      }}
      pluginId=""
      type="util"
      waitMs="0"
      waitType="debounce"
    />
  </OpenAPIQuery>
  <State
    id="stats"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{formatDataAsArray(query_stats.data)}}"
  />
  <JavascriptQuery
    id="init"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    notificationDuration={4.5}
    query={include("./lib/init.js", "string")}
    resourceName="JavascriptQuery"
    runWhenPageLoadsDelay="200"
    showFailureToaster={false}
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <State
    id="sharedFilters"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="null"
  />
  <State
    id="sharedFrom"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="null"
  />
  <State
    id="sharedTo"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="null"
  />
  <JavascriptQuery
    id="showTasksSelector"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/showTasksSelector.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State id="tasksToAdd" value="[]" />
  <JavascriptQuery
    id="createTasks"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/createTasks.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <RESTQuery
    id="query_clickup_task_create"
    body={
      '{\n  "name": "{{task_name}}",\n  /*"status": "to do",*/\n  "priority": {{ priority }},\n  "tags": ["new"],\n  "markdown_description": "{{description}}",\n  "custom_fields": /*{ { custom_fields }} */[\n    {\n      "id": "bea58740-cae5-46cc-951f-a47ce86623ca",\n      "value": "{{link}}"\n    },\n    {\n      "id": "1109ceb7-4a86-4c2e-8cd9-c3c371a9c962",\n      "value": "{{py_number}}"\n    },\n    {\n      "id": "ccea44dd-3367-49ac-8a76-0df2a4a857ed",\n      "value": "{{brand_code}}"\n    },\n    {\n      "id": "e5f85beb-e959-461a-90fd-c7971d69193b",\n      "value": "{{manufacturer}}"\n    }, \n    {\n      "id": "f4860377-5c95-4de1-b407-ce36a961b470",\n      "value": "{{category}}"\n    }\n  ]\n}'
    }
    bodyType="raw"
    headers={'[{"key":"Content-Type","value":"application/json"}]'}
    importedQueryInputs={{
      ordered: [
        { priority: "{{ priority }}" },
        { task_name: "{{ name }}" },
        { brand_code: "{{ brandCode }}" },
        { manufacturer: "{{ manufacturer }}" },
        { listID: "{{ list }}" },
        { link: "{{ link }}" },
        { description: "{{ description }}" },
        { category: "{{ category }}" },
        { py_number: "{{ pyNumber }}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="clickup_create_enhancement_task"
    playgroundQueryUuid="d350bfee-edf6-4833-ac01-816015ea3b9c"
    query="list/{{ listID }}/task"
    resourceDisplayName="ClickUp"
    resourceName="419ac9bd-6f62-4c8f-b9f2-cad94c308797"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showFailureToaster={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    type="POST"
  />
  <RESTQuery
    id="query_clickup_custom_fields"
    cookies={'[{"key":"","value":""}]'}
    headers={'[{"key":"Content-Type","value":"application/json"}]'}
    importedQueryInputs={{
      ordered: [
        { listID: "{{ retoolContext.configVars.clickupListRichContent }}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="clickup_get_accessible_custom_fields"
    playgroundQueryUuid="79a17d9e-d6c3-4c09-9d86-a717e8265044"
    query="list/{{ listID }}/field"
    resourceDisplayName="ClickUp"
    resourceName="419ac9bd-6f62-4c8f-b9f2-cad94c308797"
    showSuccessToaster={false}
  />
  <Function
    id="clickupBrandCodes"
    funcBody={include("./lib/clickupBrandCodes.js", "string")}
    runBehavior="debounced"
  />
</GlobalFunctions>
