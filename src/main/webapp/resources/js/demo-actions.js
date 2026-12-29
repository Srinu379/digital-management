(() => {
  "use strict";
  const message = "This is a read-only demo. Changes are not saved.";
  const editor = document.createElement("dialog");
  editor.className = "demo-dialog";
  editor.setAttribute("aria-labelledby", "demo-editor-title");
  editor.innerHTML = `<h2 id="demo-editor-title"></h2>
    <p>Try the original workflow using fictional details only. Nothing will be submitted.</p>
    <form method="dialog" novalidate>
      <div class="demo-fields"></div>
      <div class="demo-buttons"><button class="demo-action demo-cancel" type="button">Cancel</button>
      <button class="demo-action" type="submit">Submit</button></div>
    </form>`;
  const notice = document.createElement("dialog");
  notice.className = "demo-dialog";
  notice.setAttribute("aria-labelledby", "demo-notice-title");
  notice.innerHTML = `<h2 id="demo-notice-title">Read-only demo</h2><p></p>
    <form method="dialog"><div class="demo-buttons"><button class="demo-action" type="submit" autofocus>OK</button></div></form>`;
  notice.querySelector("p").textContent = message;
  document.body.append(editor, notice);
  const form = editor.querySelector("form");
  const fields = editor.querySelector(".demo-fields");
  const title = editor.querySelector("h2");
  const submit = form.querySelector("[type=submit]");
  const labels = {student:"Student", faculty:"Faculty", staff:"Non-teaching staff", medicine:"Medicine"};
  const issueFields = `<label>Name <input type="text" autocomplete="off"></label>
    <label>Roll number / ID <input type="text" autocomplete="off"></label>
    <label>Department <input type="text" autocomplete="off"></label>
    <label>Gender <select><option value="">Select gender</option><option>Male</option><option>Female</option></select></label>
    <label>Description <textarea></textarea></label>
    <div class="demo-medicines"><label>Medicine <input type="text" placeholder="Fictional medicine"></label></div>
    <button class="demo-action" type="button" data-demo-add-medicine>Add another medicine</button>`;
  const medicineFields = `<label>Medicine name <input type="text" autocomplete="off"></label>
    <label>Quantity <input type="number" min="0"></label>
    <label>Description <textarea></textarea></label>
    <label>Expiry date <input type="date"></label>`;
  function openCreate(kind) {
    title.textContent = kind === "choose" ? "Create medical issue" : "Create " + labels[kind] + (kind === "medicine" ? " record" : " issue");
    submit.textContent = "Submit";
    fields.innerHTML = kind === "medicine" ? medicineFields :
      (kind === "choose" ? `<label>Record type <select><option>Student</option><option>Faculty</option><option>Non-teaching staff</option></select></label>` : "") + issueFields;
    editor.showModal();
  }
  function openDelete(button) {
    title.textContent = "Delete record";
    submit.textContent = "Delete";
    fields.replaceChildren();
    const prompt = document.createElement("p");
    const row = button.closest("tr");
    const name = row && row.cells.length ? row.cells[0].textContent.trim() : "this record";
    prompt.textContent = "Are you sure you want to delete " + name + "?";
    fields.append(prompt);
    editor.showModal();
  }
  form.addEventListener("submit", event => {
    event.preventDefault();
    if (!notice.open) notice.showModal();
  });
  editor.querySelector(".demo-cancel").addEventListener("click", () => editor.close());
  editor.addEventListener("click", event => {
    if (!event.target.closest("[data-demo-add-medicine]")) return;
    const label = document.createElement("label");
    label.textContent = "Additional medicine ";
    const input = document.createElement("input");
    input.type = "text";
    input.placeholder = "Fictional medicine";
    label.append(input);
    fields.querySelector(".demo-medicines").append(label);
    input.focus();
  });
  document.addEventListener("click", event => {
    const create = event.target.closest("[data-demo-create]");
    const remove = event.target.closest("[data-demo-delete]");
    if (create) openCreate(create.dataset.demoCreate);
    else if (remove) openDelete(remove);
  });
})();
