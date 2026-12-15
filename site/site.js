// Picks the install tab for the visitor's system, and copies the command.
const install = document.getElementById("install");
const guess = /Win/.test(navigator.platform) ? "windows" : /Linux|X11/.test(navigator.userAgent) && !/Android/.test(navigator.userAgent) ? "linux" : "mac";
function choose(os) {
  install.dataset.os = os;
  for (const b of install.querySelectorAll(".tabs button")) b.setAttribute("aria-selected", String(b.dataset.os === os));
}
for (const b of install.querySelectorAll(".tabs button")) b.addEventListener("click", () => choose(b.dataset.os));
for (const c of install.querySelectorAll(".copy")) c.addEventListener("click", async () => {
  await navigator.clipboard.writeText(c.previousElementSibling.textContent);
  c.textContent = "Copied"; setTimeout(() => { c.textContent = "Copy"; }, 1600);
});
choose(guess);
