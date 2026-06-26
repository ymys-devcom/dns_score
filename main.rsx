<App>
  <Include src="./functions.rsx" />
  <AppStyles id="$appStyles" css={include("./lib/$appStyles.css", "string")} />
  <UrlFragments
    id="$urlFragments"
    value={{
      ordered: [
        { searchTerm: "{{quickSearch.value}}" },
        {
          filters:
            "{{ sharedFilters.value ? btoa(JSON.stringify(sharedFilters.value)) : null}}",
        },
        { dateFrom: "{{ dateRange.value.start}}" },
        { dateTo: "{{ dateRange.value.end}}" },
      ],
    }}
  />
  <Include src="./src/modalTasks.rsx" />
  <Frame
    id="$main"
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    paddingType="normal"
    sticky={false}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Spacer id="spacer1" />
    <Container
      id="container4"
      _direction="vertical"
      _gap="16px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      overflowType="hidden"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Text
          id="containerTitle4"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="52672" viewKey="View 1">
        <Container
          id="group1"
          _gap="0px"
          _type="stack"
          footerPadding="4px 12px"
          headerPadding="4px 12px"
          margin="0"
          padding="0"
          showBody={true}
          showBorder={false}
          style={{ ordered: [{ background: "rgba(255, 255, 255, 0)" }] }}
        >
          <View id="52672" viewKey="View 1">
            <Text
              id="containerTitle3"
              _disclosedFields={{ array: ["color"] }}
              heightType="fill"
              marginType="normal"
              style={{ ordered: [{ color: "rgba(0, 0, 0, 1)" }] }}
              value="### DNS Score & Google Organic Search Opportunity"
              verticalAlign="center"
            />
            <ButtonGroup2
              id="buttonGroup1"
              alignment="right"
              heightType="auto"
              hidden=""
              overflowPosition={2}
            >
              <ButtonGroup2-Button
                id="b7914"
                disabled="{{ scoreTable.selectedRows.length == 0 }}"
                icon="bold/interface-arrows-loop"
                iconPosition="left"
                styleVariant="outline"
                text="Enrich Products"
              >
                <Event
                  id="f4346ad8"
                  event="click"
                  method="run"
                  params={{
                    map: {
                      src: "const pyNumbers = scoreTable.selectedSourceRows\n  .filter(e => !e.IsMpProduct)\n  .map(e => e.pyNumber);\n\nconst miraklIDs = scoreTable.selectedSourceRows\n  .filter(e => e.IsMpProduct)\n  .flatMap(e => e.MpProductIds.split(',').map(id => id.trim()));\n\nquery_enrich_add.trigger({\n  additionalScope: {\n    pyNumbers: pyNumbers,\n    mpIDs: miraklIDs\n  }\n});",
                    },
                  }}
                  pluginId=""
                  type="script"
                  waitMs="0"
                  waitType="debounce"
                />
              </ButtonGroup2-Button>
              <ButtonGroup2-Button
                id="505b2"
                disabled="{{ scoreTable.selectedRows.length == 0 }}"
                icon="bold/interface-text-formatting-list-bullets"
                iconPosition="left"
                styleVariant="outline"
                text="Create ClickUp Tasks"
              >
                <Event
                  id="c9723cf7"
                  event="click"
                  method="trigger"
                  params={{ ordered: [] }}
                  pluginId="showTasksSelector"
                  type="datasource"
                  waitMs="0"
                  waitType="debounce"
                />
              </ButtonGroup2-Button>
            </ButtonGroup2>
          </View>
        </Container>
        <Table
          id="scoreTable"
          alwaysShowRowSelectionCheckboxes={true}
          cellSelection="none"
          clearChangesetOnSave={true}
          data="{{ stats.value }}"
          defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
          defaultSort={[{ object: { columnId: "52896", direction: "desc" } }]}
          enableExpandableRows={true}
          enableSaveActions={true}
          groupByColumns={{}}
          heightType="auto"
          limitOffsetRowCount="14457"
          overflowType="pagination"
          primaryKeyColumnId="13b6b"
          rowHeight="small"
          rowSelection="multiple"
          searchTerm="{{ quickSearch.value }}"
          showBorder={true}
          showFooter={true}
          showHeader={true}
          style={{ border: "rgb(204, 204, 204)", borderRadius: "8px" }}
          templatePageSize={20}
        >
          <Include src="./src/scoreTableExpandedRow.rsx" />
          <Column
            id="697c2"
            alignment="left"
            format="tag"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="none"
            key="ItemType"
            label="Type"
            placeholder="Select option"
            position="center"
            size={58.0625}
            summaryAggregationMode="none"
            valueOverride="{{ _.startCase(item) }}"
          />
          <Column
            id="0654a"
            alignment="right"
            editable={false}
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="true"
            key="ItemID"
            label="Item ID"
            placeholder="Enter value"
            position="center"
            size={62.359375}
            summaryAggregationMode="none"
          />
          <Column
            id="13b6b"
            alignment="left"
            editable="false"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            key="pyNumber"
            label="PY Number"
            placeholder="Enter value"
            position="center"
            size={158.46875}
            summaryAggregationMode="none"
          >
            <Event
              id="f0f7b7fa"
              event="clickCell"
              method="openUrl"
              params={{
                ordered: [{ url: '{{"https://www.pyramydair.com/" + item}}' }],
              }}
              pluginId=""
              type="util"
              waitMs="0"
              waitType="debounce"
            />
          </Column>
          <Column
            id="c3a7a"
            alignment="left"
            format="string"
            groupAggregationMode="none"
            hidden="true"
            key="MPN"
            label="MPN"
            placeholder="Enter value"
            position="center"
            size={189.8125}
            summaryAggregationMode="none"
          />
          <Column
            id="71c45"
            alignment="left"
            format="string"
            groupAggregationMode="none"
            key="Name"
            label="Name"
            placeholder="Enter value"
            position="center"
            size={327.421875}
          />
          <Column
            id="6882b"
            alignment="left"
            format="string"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="none"
            key="TopCategoryName"
            label="Top Level Сategory"
            placeholder="Enter value"
            position="center"
            size={150}
            summaryAggregationMode="none"
          />
          <Column
            id="d4eb3"
            alignment="center"
            editableOptions={{ showStepper: true }}
            format="tag"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="sum"
            key="BrandCode"
            label="Brand Code"
            optionList={{
              mode: "manual",
              manualData: [
                {
                  ordered: [{ value: "AGD" }, { color: "{{ theme.primary }}" }],
                },
                {
                  ordered: [{ value: "PYR" }, { color: "rgba(54, 54, 54, 1)" }],
                },
                { ordered: [{ value: "AV" }, { color: "rgb(0, 106, 81)" }] },
              ],
            }}
            placeholder="Select option"
            position="center"
            size={90.046875}
            summaryAggregationMode="none"
            valueOverride={'{{item == 0 ? "PYR" : (item == 2 ? "AV" : "AGD")}}'}
          />
          <Column
            id="81b99"
            alignment="left"
            format="string"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="none"
            key="Seller"
            label="Seller"
            placeholder="Enter value"
            position="center"
            size={109}
            summaryAggregationMode="none"
          />
          <Column
            id="36db3"
            alignment="center"
            editableOptions={{ showStepper: true }}
            format="tag"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="sum"
            hidden="false"
            key="IsMpProduct"
            label="1P/3P"
            placeholder="Select option"
            position="center"
            size={62.296875}
            summaryAggregationMode="none"
            valueOverride={'{{ item == 0 ? "1P" : "3P" }}'}
          />
          <Column
            id="52896"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="percent"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="average"
            key="Score"
            label="DNS"
            placeholder="Enter value"
            position="center"
            size={85.265625}
            summaryAggregationMode="none"
            valueOverride="{{ item === null ? null : item/100 }}
"
          />
          <Column
            id="d1180"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            label="Search Opportunity"
            placeholder="Enter value"
            position="center"
            referenceId="searchOpportunity"
            size={100}
            summaryAggregationMode="none"
            tooltip="Imp. Rank + Pos. Rank"
            valueOverride="{{ currentSourceRow.ImpressionRank == null && currentSourceRow.PositionRank == null ? null : currentSourceRow.ImpressionRank + currentSourceRow.PositionRank }}"
          />
          <Column
            id="be33b"
            alignment="right"
            editable="false"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="ImpressionRank"
            label="Imp. Rank"
            placeholder="Enter value"
            position="center"
            referenceId="impressionRank"
            size={139.640625}
            summaryAggregationMode="none"
            tooltip="High Interest, Score 2; 
Medium, 1; 
All others 0"
          />
          <Column
            id="7dd18"
            alignment="right"
            editable="false"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="PositionRank"
            label="Pos. Rank"
            placeholder="Enter value"
            position="center"
            referenceId="posRank"
            size={77.796875}
            summaryAggregationMode="none"
            tooltip="Rank 5-10, Score 2; 
10-20, 1; 
All others 0"
          />
          <Column
            id="f5baf"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="TotalClicks"
            label="Clicks"
            placeholder="Enter value"
            position="center"
            size={53.140625}
            summaryAggregationMode="none"
          />
          <Column
            id="37cd4"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="percent"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="average"
            hidden="{{ !chkShowBreakdown.value }}"
            key="AvgCTR"
            label="CTR"
            placeholder="Enter value"
            position="center"
            size={42.921875}
            summaryAggregationMode="none"
            valueOverride="{{ item != null ? (Number(item) * 1).toFixed(2): null}}
"
          />
          <Column
            id="6d5d6"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="TotalImpressions"
            label="Impressions"
            placeholder="Enter value"
            position="center"
            size={92.3125}
            summaryAggregationMode="none"
            tooltip="Volume of searches or search interest"
          />
          <Column
            id="f7326"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{
              showSeparators: true,
              notation: "standard",
              decimalPlaces: "1",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="AvgPosition"
            label="Position"
            placeholder="Enter value"
            position="center"
            size={67.484375}
            summaryAggregationMode="none"
            tooltip="Google Search Avg SERP Rank"
          />
          <Column
            id="9d274"
            alignment="center"
            cellTooltip="{{ currentSourceRow.NonTopCategory }}"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{
              icon: '{{ item > 0 ? "/icon:bold/interface-validation-check" : "/icon:bold/interface-delete-2" }}',
              color: "{{ item > 0 ? theme.success : theme.danger }}",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="NonTopCategory"
            label="Non Top Category"
            placeholder="Enter value"
            position="center"
            size={129.0625}
            summaryAggregationMode="none"
            tooltip="Assigned to a non-top level category"
          />
          <Column
            id="8ca52"
            alignment="center"
            cellTooltip="{{ currentSourceRow.InternalKeywords }}"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{
              icon: '{{ item > 0 ? "/icon:bold/interface-validation-check" : "/icon:bold/interface-delete-2" }}',
              color: "{{ item > 0 ? theme.success : theme.danger }}",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="HasCustomMeta"
            label="Has Custom Meta"
            placeholder="Enter value"
            position="center"
            size={130.390625}
            summaryAggregationMode="none"
            tooltip="Has a custom SEODescription"
          />
          <Column
            id="6805d"
            alignment="center"
            cellTooltip="{{ currentSourceRow.TitleLength }}"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{
              icon: '{{ item > 0 ? "/icon:bold/interface-validation-check" : "/icon:bold/interface-delete-2" }}',
              color: "{{ item > 0 ? theme.success : theme.danger }}",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="TitleLength"
            label="Title Length"
            placeholder="Enter value"
            position="center"
            size={91.734375}
            summaryAggregationMode="none"
            tooltip="SEOTitle length (between 11 and 200 characters)"
          />
          <Column
            id="5d31c"
            alignment="center"
            cellTooltip="{{ currentSourceRow.TitleBrand }}"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{
              icon: '{{ item > 0 ? "/icon:bold/interface-validation-check" : "/icon:bold/interface-delete-2" }}',
              color: "{{ item > 0 ? theme.success : theme.danger }}",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="TitleBrand"
            label="Title Brand"
            placeholder="Enter value"
            position="center"
            size={85.03125}
            summaryAggregationMode="none"
            tooltip="SEOTitle starts with the Brand Name"
          />
          <Column
            id="6708e"
            alignment="center"
            cellTooltip="{{ currentSourceRow.DescriptionLength }}"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{
              icon: '{{ item > 0 ? "/icon:bold/interface-validation-check" : "/icon:bold/interface-delete-2" }}',
              color: "{{ item > 0 ? theme.success : theme.danger }}",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="DescriptionLength"
            label="Description Length"
            placeholder="Enter value"
            position="center"
            size={137.390625}
            summaryAggregationMode="none"
            tooltip="Has a Product Description > 300 characters"
          />
          <Column
            id="d56b1"
            alignment="center"
            cellTooltip="{{ currentSourceRow.BulletPoints }}"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{
              icon: '{{ item > 0 ? "/icon:bold/interface-validation-check" : "/icon:bold/interface-delete-2" }}',
              color: "{{ item > 0 ? theme.success : theme.danger }}",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="BulletPoints"
            label="Bullet Points"
            placeholder="Enter value"
            position="center"
            size={96.84375}
            summaryAggregationMode="none"
            tooltip="Has 3 or more bullet points"
          />
          <Column
            id="e0960"
            alignment="center"
            cellTooltip="{{ currentSourceRow.AttributesCoverage }}"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{
              icon: '{{ item > 0 ? "/icon:bold/interface-validation-check" : "/icon:bold/interface-delete-2" }}',
              color: "{{ item > 0 ? theme.success : theme.danger }}",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="AttributesCoverage"
            label="Attributes Coverage"
            placeholder="Enter value"
            position="center"
            size={142.390625}
            summaryAggregationMode="none"
            tooltip="More Than 7+ Attributes"
          />
          <Column
            id="43cda"
            alignment="center"
            cellTooltip="{{ currentSourceRow.RichContent }}"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{
              icon: '{{ item > 0 ? "/icon:bold/interface-validation-check" : "/icon:bold/interface-delete-2" }}',
              color: "{{ item > 0 ? theme.success : theme.danger }}",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="RichContent"
            label="Rich Content"
            placeholder="Enter value"
            position="center"
            size={97.984375}
            summaryAggregationMode="none"
            tooltip="Has Rich Content"
          />
          <Column
            id="3592b"
            alignment="center"
            cellTooltip="{{ currentSourceRow.Videos }}"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{
              icon: '{{ item > 0 ? "/icon:bold/interface-validation-check" : "/icon:bold/interface-delete-2" }}',
              color: "{{ item > 0 ? theme.success : theme.danger }}",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="Videos"
            label="Videos"
            placeholder="Enter value"
            position="center"
            size={58.609375}
            summaryAggregationMode="none"
            tooltip="Has a Video"
          />
          <Column
            id="b6fee"
            alignment="center"
            cellTooltip="{{ currentSourceRow.Images }}"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{
              icon: '{{ item > 0 ? "/icon:bold/interface-validation-check" : "/icon:bold/interface-delete-2" }}',
              color: "{{ item > 0 ? theme.success : theme.danger }}",
            }}
            groupAggregationMode="sum"
            hidden="{{ !chkShowBreakdown.value }}"
            key="Images"
            label="Images"
            placeholder="Enter value"
            position="center"
            size={62.34375}
            summaryAggregationMode="none"
            tooltip="Has 4 or more Images"
          />
          <Column
            id="8b514"
            alignment="left"
            editable={false}
            format="string"
            groupAggregationMode="none"
            hidden="true"
            key="PYNumber"
            label="Py number"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <Column
            id="79ea9"
            alignment="left"
            format="string"
            groupAggregationMode="none"
            hidden="true"
            key="SKU"
            label="Sku"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <Column
            id="dac9f"
            alignment="left"
            format="string"
            groupAggregationMode="none"
            hidden="true"
            key="ManufacturerName"
            label="Manufacturer name"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <Column
            id="16ff0"
            alignment="left"
            editableOptions={{ spellCheck: false }}
            format="string"
            groupAggregationMode="none"
            hidden="true"
            key="MpProductIds"
            label="Mp product ids"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <Column
            id="631cc"
            alignment="left"
            editableOptions={{ spellCheck: false }}
            format="string"
            groupAggregationMode="none"
            hidden="true"
            key="TopQueries"
            label="Top queries"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <ToolbarButton
            id="1a"
            icon="bold/interface-text-formatting-filter-2"
            label="Filter"
            type="filter"
          />
          <ToolbarButton
            id="2f390"
            icon="bold/interface-share"
            label="Share"
            type="custom"
          >
            <Event
              id="a507e6a6"
              enabled=""
              event="clickToolbar"
              method="run"
              params={{
                ordered: [
                  {
                    src: 'utils.copyToClipboard(urlparams.href);\nutils.showNotification({title: "Share Filters", description: "Share Link has been copied to the clipboad", notificationType: "success"});\n\n/* \nconsole.log("raw: " , urlparams.href);\n\nlet jsonString = JSON.stringify(scoreTable.filterStack);\n\nconsole.log("json: " , jsonString);\n\nlet encodedString = btoa( jsonString);\n\nconsole.log("encoded: " , encodedString);\n\nlet decodedString = atob(encodedString);\n\nconsole.log("decoded: ", decodedString);\n\nlet jsonObject = JSON.parse(decodedString);\n\nconsole.log("object: " , jsonObject);\n*/',
                  },
                ],
              }}
              pluginId=""
              type="script"
              waitMs="0"
              waitType="debounce"
            />
          </ToolbarButton>
          <ToolbarButton
            id="3c"
            icon="bold/interface-download-button-2"
            label="Download"
            type="custom"
          >
            <Event
              id="e75f29ee"
              event="clickToolbar"
              method="exportData"
              pluginId="scoreTable"
              type="widget"
              waitMs="0"
              waitType="debounce"
            />
          </ToolbarButton>
          <ToolbarButton
            id="4d"
            icon="bold/interface-arrows-round-left"
            label="Refresh"
            type="custom"
          >
            <Event
              id="a16a0147"
              enabled="false"
              event="clickToolbar"
              method="refresh"
              pluginId="scoreTable"
              type="widget"
              waitMs="0"
              waitType="debounce"
            />
            <Event
              id="f9191d22"
              event="clickToolbar"
              method="trigger"
              params={{ ordered: [] }}
              pluginId="query_stats"
              type="datasource"
              waitMs="0"
              waitType="debounce"
            />
          </ToolbarButton>
          <Event
            id="888771b2"
            enabled="{{currentRow.TopQueries == undefined || currentRow.TopQueries.length == null }}"
            event="expandRow"
            method="run"
            params={{
              ordered: [
                {
                  src: 'var ptype = "m";\nswitch (currentSourceRow.ItemType) {\n   case "A": \n     ptype = "a"; \n     break;\n   case "P": \n     ptype = "p";\n     break;\n   default: \n     ptype = "m";\n}\n\nawait queryTopQueries.trigger({\n  additionalScope:{\n    productType: ptype,\n    productID: currentSourceRow.ItemID },\n  onSuccess: function (data) {\n    console.log("data", data);\n    //currentRow.TopQueries = data.rows;\n    //console.log("currentRow", currentRow);\n\n    var filteredData = [];\n    if (data.rows != undefined) {       \n      filteredData = data.rows\n        .filter(item => item.keys.some(key => key.endsWith(`?${ptype}=${currentSourceRow.ItemID}`)))\n        .map(item => ({\n          query: item.keys.find(key => !key.startsWith("http")),\n          clicks: item.clicks,\n          impressions: item.impressions,\n          ctr: item.ctr,\n          position: item.position\n        }))\n        .sort((a, b) => b.clicks - a.clicks)\n        .slice(0, 5);\n      \n    }\n    var tempstats = stats.value;\n    tempstats[tempstats.findIndex(e => e.pyNumber == currentRow.pyNumber)].TopQueries = filteredData;\n    // console.log("filteredData", filteredData);\n    // console.log("findIndex", tempstats.findIndex(e => e.pyNumber == currentRow.pyNumber));\n    // currentRow.TopQueries = filteredData;\n    \n    stats.setValue(tempstats);\n    //console.log("stats", tempstats);\n  }\n});',
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="c9f5a59f"
            event="changeFilter"
            method="run"
            params={{
              ordered: [
                {
                  src: 'localStorage.setValue("dnsFilters", scoreTable.filterStack);\nsharedFilters.setValue(scoreTable.filterStack);\n',
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </Table>
        <Container
          id="container3"
          _align="center"
          _gap="0px"
          _type="stack"
          footerPaddingType="normal"
          headerPaddingType="normal"
          hoistFetching={true}
          margin="0"
          marginType="normal"
          overflowType="hidden"
          padding="0"
          paddingType="normal"
          showBody={true}
          showBorder={false}
          style={{ ordered: [{ background: "rgba(255, 255, 255, 0)" }] }}
        >
          <View id="9da2e" viewKey="View 1">
            <DateRange
              id="dateRange"
              _disclosedFields={{ array: [] }}
              dateFormat="MMM d, yyyy"
              endPlaceholder="End date"
              hidden=""
              hideLabel={true}
              iconBefore="bold/interface-calendar-remove"
              label=""
              labelAlign="right"
              marginType="normal"
              startPlaceholder="Start date"
              textBetween="-"
              value={{
                ordered: [
                  {
                    start:
                      "{{ sharedFrom.value ? sharedFrom.value : moment().subtract(1, 'week')}}",
                  },
                  { end: "{{ sharedTo.value ? sharedTo.value : moment() }}" },
                ],
              }}
            />
            <TextInput
              id="quickSearch"
              _defaultValue=""
              _disclosedFields={{ array: ["iconBefore"] }}
              iconBefore="bold/interface-search"
              label=""
              labelPosition="top"
              marginType="normal"
              placeholder="Search"
            />
            <Switch id="chkShowBreakdown" label="Show Score Breakdown" />
          </View>
        </Container>
      </View>
    </Container>
  </Frame>
</App>
