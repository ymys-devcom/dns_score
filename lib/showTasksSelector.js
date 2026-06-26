if (scoreTable.selectedRows.length == 0) return;

var tasks = [];

if (scoreTable.selectedRows.some(e => e.RichContent == 0)) {
  tasks.push("RichContent");
}
if (scoreTable.selectedRows.some(e => e.Videos == 0)) {
  tasks.push("Video");
}
if (scoreTable.selectedRows.some(e => e.Images == 0)) {
  tasks.push("Photo");
}
if (scoreTable.selectedRows.some(e => e.TitleLength == 0 || e.TitleBrand == 0 || e.HasCustomMeta == 0)) {
  tasks.push("SEO");
}
if (scoreTable.selectedRows.some(e => e.NonTopCategory == 0 || 
  e.DescriptionLength == 0 || 
  e.BulletPoints == 0 || e.AttributesCoverage == 0)) {
  tasks.push("Details");
}

await tasksToAdd.setValue(tasks);
modalTasks.show();
