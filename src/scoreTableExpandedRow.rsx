<ExpandedRow id="scoreTableExpandedRow">
  <Container
    id="statsContainer"
    footerPadding="4px 12px"
    headerPadding="4px 12px"
    margin="0"
    padding="12px"
    showBody={true}
    showBorder={false}
    showHeader={true}
    style={{ ordered: [{ background: "canvas" }] }}
  >
    <Header>
      <IconText
        id="iconTextQueries"
        icon={
          '{{ currentRow.TopQueries != undefined ? "/icon:bold/money-graph-arrow-increase" : "/icon:bold/interface-arrows-synchronize" }}'
        }
        style={{ ordered: [{ iconColor: "primary" }, { color: "primary" }] }}
        text={
          '{{ currentRow.TopQueries != undefined ? "Top 5 Queries" : "Loading Top 5 Queries..." }}'
        }
        textSize="default"
      />
    </Header>
    <View id="4de93" viewKey="View 1">
      <Table
        id="tableQueries"
        cellSelection="none"
        clearChangesetOnSave={true}
        data="{{currentRow.TopQueries}}"
        defaultSelectedRow={{ mode: "none", indexType: "display", index: 0 }}
        emptyMessage={
          '{{ currentRow.TopQueries != undefined ? "No Queries found for this Product" : "Loading Queries..." }}'
        }
        enableSaveActions={true}
        heightType="auto"
        primaryKeyColumnId="73bac"
        rowHeight="medium"
        showHeader={true}
        toolbarPosition="bottom"
      >
        <Column
          id="73bac"
          alignment="left"
          editable={false}
          format="string"
          groupAggregationMode="none"
          key="query"
          label="Query"
          placeholder="Enter value"
          position="center"
          size={642.46875}
          summaryAggregationMode="none"
        />
        <Column
          id="335ae"
          alignment="right"
          editableOptions={{ showStepper: true }}
          format="decimal"
          formatOptions={{ showSeparators: true, notation: "standard" }}
          groupAggregationMode="sum"
          key="clicks"
          label="Clicks"
          placeholder="Enter value"
          position="center"
          size={167.140625}
          summaryAggregationMode="none"
        />
        <Column
          id="479c0"
          alignment="right"
          editableOptions={{ showStepper: true }}
          format="decimal"
          formatOptions={{ showSeparators: true, notation: "standard" }}
          groupAggregationMode="sum"
          key="impressions"
          label="Impressions"
          placeholder="Enter value"
          position="center"
          size={129.3125}
          summaryAggregationMode="none"
        />
        <Column
          id="fc63d"
          alignment="right"
          editableOptions={{ showStepper: true }}
          format="percent"
          formatOptions={{ showSeparators: true, notation: "standard" }}
          groupAggregationMode="average"
          key="ctr"
          label="Ctr"
          placeholder="Enter value"
          position="center"
          size={109.1875}
          summaryAggregationMode="none"
        />
        <Column
          id="4c6b9"
          alignment="right"
          editableOptions={{ showStepper: true }}
          format="decimal"
          formatOptions={{ showSeparators: true, notation: "standard" }}
          groupAggregationMode="sum"
          key="position"
          label="Position"
          placeholder="Enter value"
          position="center"
          size={67.484375}
          summaryAggregationMode="none"
        />
      </Table>
    </View>
  </Container>
</ExpandedRow>
