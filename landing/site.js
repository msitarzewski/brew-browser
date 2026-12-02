// Brew Browser — appearance toggle. No dependencies, no network calls.
(() => {
  const root = document.documentElement;
  const saved = (() => { try { return localStorage.getItem("theme"); } catch { return null; } })();
  if (saved === "light" || saved === "dark") root.dataset.theme = saved;
  const themeButton = document.querySelector("[data-theme-toggle]");
  const label = () => {
    if (!themeButton) return;
    const t = root.dataset.theme || "system";
    themeButton.textContent = t === "dark" ? "☾" : t === "light" ? "☀︎" : "◐";
    themeButton.title = `Appearance: ${t}`;
  };
  label();
  themeButton?.addEventListener("click", () => {
    const next = { system: "light", light: "dark", dark: "system" }[root.dataset.theme || "system"];
    if (next === "system") delete root.dataset.theme; else root.dataset.theme = next;
    try { next === "system" ? localStorage.removeItem("theme") : localStorage.setItem("theme", next); } catch {}
    label();
  });
})();
