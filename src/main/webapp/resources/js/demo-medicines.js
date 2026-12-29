(() => {
  "use strict";
  let medicineCount = 1;
  const container = document.getElementById("medicineContainer");
  const firstSelect = container.querySelector("select");
  const addMedicine = document.getElementById("addMedicine");
  let medicineNames = [];
  function populate(select) {
    const selected = select.value;
    select.replaceChildren(new Option("Select a medicine", ""));
    for (const name of medicineNames) select.add(new Option(name, name));
    if (medicineNames.includes(selected)) select.value = selected;
  }
  addMedicine.addEventListener("click", function () {
    const newSelect = document.createElement("div");
    const select = document.createElement("select");
    select.name = "medicines[" + medicineCount + "]";
    select.className = "medicine-select";
    select.required = true;
    populate(select);
    newSelect.appendChild(select);
    container.appendChild(newSelect);
    medicineCount++;
  });
  fetch("/view-medical", {method:"GET", credentials:"same-origin"}).then(response => {
    if (!response.ok) throw new Error("Medicine list unavailable");
    return response.text();
  }).then(html => {
    const page = new DOMParser().parseFromString(html, "text/html");
    medicineNames = [...new Set(Array.from(page.querySelectorAll(".appointments-table tbody tr"))
      .filter(row => row.cells.length >= 7)
      .map(row => row.cells[1].textContent.trim()).filter(Boolean))];
    container.querySelectorAll("select").forEach(populate);
  }).catch(() => { firstSelect.options[0].textContent = "Medicine list unavailable; please reload"; });
})();
