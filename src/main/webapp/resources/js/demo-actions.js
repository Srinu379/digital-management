(() => {
  "use strict";
  const message = "This is a read-only demo. Changes are not saved.";
  document.addEventListener("submit", event => {
    if (!event.target.matches("[data-readonly-form]")) return;
    event.preventDefault();
    window.alert(message);
  });
  document.addEventListener("click", event => {
    if (!event.target.closest("[data-demo-delete]")) return;
    if (window.confirm("Are you sure you want to delete this record?")) {
      window.alert(message);
    }
  });
})();
