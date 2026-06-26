if (sharedFilters.value != undefined && sharedFilters.value != null) {
  //console.log("shared filters: ", sharedFilters.value);
  scoreTable.setFilterStack(sharedFilters.value);
  //localStorage.setValue("dnsFilters", sharedFilters.value);
} else if (localStorage.values.dnsFilters != undefined) {
  //console.log("localStorage: ", localStorage.values.dnsFilters);
  scoreTable.setFilterStack(localStorage.values.dnsFilters);
}

/*if (sharedFrom.value != undefined && sharedDates.value != null) {
   dateRange.setStartValue(sharedFrom.value);
}
if (sharedTo.value != undefined && sharedTo.value != null) {
   dateRange.setEndValue(sharedTo.value);
}*/

/*if (sharedDates.value != undefined && sharedDates.value != null) {
   dateRange.setValue(sharedDates.value);
  //localStorage.setValue("dnsFilters", sharedFilters.value);
}*/ //else  
/*if (localStorage.values.dnsFilters != undefined) {
  scoreTable.setFilterStack(localStorage.values.dnsFilters);
}*/
