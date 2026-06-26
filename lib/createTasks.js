
async function processTask(task) {
  //console.log(task);
  var list = null;
  switch (task) {
    case "RichContent": 
      list = retoolContext.configVars.clickupListRichContent;
      break;
    case "Video":
      list = retoolContext.configVars.clickupListVideo;
      break;
    case "Photo": 
      list = retoolContext.configVars.clickupListPhoto;
      break;
    case "Details":
      list = retoolContext.configVars.clickupListDetails;
      break;
    case "SEO":
      list = retoolContext.configVars.clickupListSEO;
      break;
    //default: break;
  }

  for await (const r of scoreTable.selectedRows) {
//    query_clickup_task_create.trigger();
//  }
//  scoreTable.selectedRows.forEach( r => 

    //console.log(customFields.find( c => c.name == r.BrandCode)?.id || null )
    //const brandCode = customFields.find( c => c.name == r.BrandCode)?.id || null;
    const descr = getDescription(r, task);
    if (descr != "") {
      await query_clickup_task_create.trigger({
        additionalScope: {
          list: list,
          name: r.Name,
          description: descr, /*(task == "RichContent" ? "" : "[WebAdmin](" + baseUrl + "kruto/nug.php?id=" + r.pyNumber + ")")*/
          priority: (r.searchOpportunity == 4 ? 2 : (r.searchOpportunity == 3 ? 3 : (r.searchOpportunity == 2 ? 4 : null))),
          link: siteUrl.concat(r.pyNumber),
          pyNumber: r.pyNumber,
          manufacturer: r.ManufacturerName,
          brandCode: brandCodes.find( c => c.name == r.BrandCode)?.id || "",
          category: r.TopCategoryName ?? ""
          /*custom: [
            {
              "id": "bea58740-cae5-46cc-951f-a47ce86623ca",
              "value": siteUrl.concat(r.pyNumber)
            },
            {
              "id": "ccea44dd-3367-49ac-8a76-0df2a4a857ed",
              "value": brandCodes.find( c => c.name == r.BrandCode)?.id || null
            }
          ]*/
        },
        onSuccess: function(data) {
          tasksStatus.push({
            task: task,
            product: r.pyNumber,
            isAdded: true 
          });
          //console.log("success");
        }, 
        onFailure: function(error) {
          tasksStatus.push({
            task: task,
            product: r.pyNumber,
            isAdded: false 
          });
          console.log("Clickup failed: ", error);
        }
      })
    }
  }
}

function getDescription(product, task) {
  var result = "";
  
  switch (task) {
  case "RichContent": 
    result += product.RichContent == 0 ? "- Rich Content\n" : "";
    break;
  case "Details":
    result += product.NonTopCategory == 0 ? "- Non Top Category\n" : "";
    result += product.BulletPoints == 0 ? "- Bullet Points\n" : "";
    result += product.AttributesCoverage == 0 ? "- Attributes Coverage\n" : "";
    result += product.DescriptionLength == 0 ? "- Description Length\n" : "";
    break;
  case "SEO":
    result += product.HasCustomMeta == 0 ? "- Has Custom Meta\n" : "";
    result += product.TitleBrand == 0 ? "- Title Brand\n" : "";
    result += product.TitleLength == 0 ? "- Title Length\n" : "";
    break;
  case "Video":
    result += product.Videos == 0 ? "- Videos\n" : "";
    break;
  case "Photo": 
    result += product.Images == 0 ? "- Images\n" : "";
    break;
  //default: break;
  }

  if (result != "") {
    result = "Missing: \n" + result;

    result += "\nDetails:\n";
    result += product.pyNumber + "\n";
    result += siteUrl.concat(product.pyNumber, "\n");
    result += "[WebAdmin](" + baseUrl + "kruto/nug.php?id=" + product.pyNumber + ")" + "\n";
    if (product.searchOpportunity != null) {
      result += "Search Opportunity Score: " + product.searchOpportunity + "\n";
    }
  }
  return result;
}

var tasksStatus = [];
//var err = false;
var baseUrl = "https://pyr-db01.pyramydair.com/";
var siteUrl = "https://www.pyramydair.com/";
if (retoolContext.environment == "UAT") {
  baseUrl = "https://uatpyr-db01.pyrworkshop.com";
  siteUrl = "https://uat.pyrworkshop.com/";
}

var brandCodes = [];
//var productTypes = [];
if (query_clickup_custom_fields.data != null && query_clickup_custom_fields.data.fields != undefined) {
  for (var customField of query_clickup_custom_fields.data.fields) {
    if (customField.name == "Brand Code" && 
        customField.type_config != null && 
        customField.type_config.options.length > 0 ) 
    {
      brandCodes = customField.type_config.options;
    } /*else if (customField.name == "Product Type" && 
      customField.type_config != null && 
      customField.type_config.options.length > 0 ) 
    {
      productTypes = customField.type_config.options;
    }*/
  }
}
//console.log(customFields);

for await (const t of tasksToAdd.value) {
  await processTask(t)
}
//tasksToAdd.value.forEach(t => 
//  tasksStatus = tasksStatus.concat(processTask(t))
//);
//console.log("tasksStatus", tasksStatus);

const success = tasksStatus.filter(t => t.isAdded == true);
const fail = tasksStatus.filter(t => t.isAdded == false);
//console.log(success);
//console.log(fail);

if (success != null && success.length > 0) {
  utils.showNotification({title: "ClickUp Tasks Created", description: success.length.toString() + " task(s) have been created.", notificationType: "success"});
} 

if (fail != null && fail.length > 0) {
  utils.showNotification({title: "ClickUp Tasks Failed", description: fail.length.toString() + " task(s) have been failed to create.", notificationType: "error"});
} 
