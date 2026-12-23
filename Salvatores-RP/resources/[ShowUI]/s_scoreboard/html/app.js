let activeTab = "jobs";

const dataStore = {
  config: {
    Jobs: [],
    Robs: [],
    Businesses: {},
    PoliceJobs: [],
  },

  jobsOnline: {},
  robsState: {},
  businessesState: {},

  jobs: [],
  robs: [],
  businesses: [],
  gangs: [],
  gangs2: [],
  totalPlayers: 0,
  maxPlayers: 1000,

  discord: "discord.gg/gx9KZvPms2",
};

const sb = document.getElementById("scoreboard");
const isNui = typeof GetParentResourceName === "function";

if (isNui) {
  document.documentElement.classList.add("nui-env");
}

function safeById(id) {
  return document.getElementById(id);
}

function safeQS(sel) {
  return document.querySelector(sel);
}

function safeQSA(sel) {
  return document.querySelectorAll(sel);
}

function nf(num) {
  try {
    return new Intl.NumberFormat("fa-IR").format(Number(num || 0));
  } catch {
    return String(num || 0);
  }
}

function toNumber(value, fallback = 0) {
  const n = Number(value);
  return Number.isFinite(n) ? n : fallback;
}

function esc(value) {
  return String(value ?? "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/\"/g, "&quot;")
    .replace(/'/g, "&#39;");
}

function updatePlayerCount() {
  const valueEl = safeById("date-text");
  if (!valueEl) return;

  const total = toNumber(dataStore.totalPlayers);
  const maxPlayers = toNumber(dataStore.maxPlayers, 1000);
  valueEl.textContent = `${nf(total)}/${nf(maxPlayers)}`;
}

function setActiveTab(tab) {
  activeTab = tab;

  safeQSA(".tab").forEach((btn) => {
    btn.classList.toggle("active", btn.dataset.tab === tab);
  });

  safeQSA(".view").forEach((v) => {
    v.classList.toggle("active", v.dataset.view === tab);
  });

  render();
}

safeQSA(".tab").forEach((btn) => {
  btn.addEventListener("click", () => setActiveTab(btn.dataset.tab));
});

function getSearchValue() {
  const input = safeById("search-input");
  return (input?.value || "").trim().toLowerCase();
}

function filterBySearch(list, keys) {
  const q = getSearchValue();
  if (!q) return list;

  return list.filter((i) =>
    keys.some((k) => (i?.[k] ?? "").toString().toLowerCase().includes(q)),
  );
}

safeById("search-input")?.addEventListener("input", () => render());

function getJobsMerged() {
  if (Array.isArray(dataStore.jobs) && dataStore.jobs.length > 0) {
    return dataStore.jobs.map((j) => ({
      ...j,
      count: toNumber(j.count),
    }));
  }

  return (dataStore.config.Jobs || []).map((j) => ({
    ...j,
    count: toNumber(dataStore.jobsOnline?.[j.name]),
  }));
}

function getRobsMerged() {
  if (Array.isArray(dataStore.robs) && dataStore.robs.length > 0) {
    return dataStore.robs.map((r) => ({
      ...r,
      active: !!r.active,
      policeOnline: toNumber(r.policeOnline),
      requiredPolice: toNumber(r.requiredPolice),
    }));
  }

  return (dataStore.config.Robs || []).map((r) => {
    const st = dataStore.robsState?.[r.id] || {};
    return {
      ...r,
      active: !!st.active,
      policeOnline: toNumber(st.policeOnline),
      requiredPolice: toNumber(r.requiredPolice),
    };
  });
}

function getBusinessesMerged() {
  if (Array.isArray(dataStore.businesses) && dataStore.businesses.length > 0) {
    return dataStore.businesses.map((b) => ({
      ...b,
      active: !!(b.active ?? b.isOpen),
      x: Number.isFinite(Number(b.x)) ? Number(b.x) : null,
      y: Number.isFinite(Number(b.y)) ? Number(b.y) : null,
      z: Number.isFinite(Number(b.z)) ? Number(b.z) : null,
    }));
  }

  return Object.values(dataStore.config.Businesses || {}).map((b) => {
    const id = b.id || b.name;
    const state = dataStore.businessesState?.[id] || {};

    return {
      ...b,
      active: !!(state.active ?? b.active),
      x: Number.isFinite(Number(b.x)) ? Number(b.x) : null,
      y: Number.isFinite(Number(b.y)) ? Number(b.y) : null,
      z: Number.isFinite(Number(b.z)) ? Number(b.z) : null,
    };
  });
}

function postNui(eventName, payload = {}) {
  if (!isNui || typeof fetch !== "function") return;

  fetch(`https://${GetParentResourceName()}/${eventName}`, {
    method: "POST",
    headers: { "Content-Type": "application/json; charset=UTF-8" },
    body: JSON.stringify(payload),
  }).catch(() => { });
}

function isScoreboardVisible() {
  return !!sb && !sb.classList.contains("hidden");
}

function closeScoreboardUi() {
  if (!isScoreboardVisible()) return;
  sb.classList.add("hidden");
  postNui("nuiExit");
}

function applyLegacyPayload(payload) {
  if (payload.config) dataStore.config = payload.config;
  if (payload.jobsOnline) dataStore.jobsOnline = payload.jobsOnline;
  if (payload.robsState) dataStore.robsState = payload.robsState;
  if (payload.businessesState) dataStore.businessesState = payload.businessesState;
  if (Array.isArray(payload.gangs)) dataStore.gangs = payload.gangs;
  if (Array.isArray(payload.gangs2)) dataStore.gangs2 = payload.gangs2;

  if (payload.totalPlayers !== undefined) {
    dataStore.totalPlayers = toNumber(payload.totalPlayers);
  }

  if (payload.maxPlayers !== undefined) {
    dataStore.maxPlayers = toNumber(payload.maxPlayers, 1000);
  }
}

function applyLuaPayload(payload) {
  if (Array.isArray(payload.jobs)) dataStore.jobs = payload.jobs;
  if (Array.isArray(payload.robs)) dataStore.robs = payload.robs;
  if (Array.isArray(payload.businesses)) dataStore.businesses = payload.businesses;
  if (Array.isArray(payload.gangs)) dataStore.gangs = payload.gangs;
  if (Array.isArray(payload.gangs2)) dataStore.gangs2 = payload.gangs2;

  if (payload.totalPlayers !== undefined) {
    dataStore.totalPlayers = toNumber(payload.totalPlayers);
  }

  if (payload.maxPlayers !== undefined) {
    dataStore.maxPlayers = toNumber(payload.maxPlayers, 1000);
  }
}

function applyPayload(payload) {
  if (!payload || typeof payload !== "object") return;

  const isLuaShape =
    Array.isArray(payload.jobs) ||
    Array.isArray(payload.robs) ||
    Array.isArray(payload.businesses) ||
    payload.totalPlayers !== undefined;

  if (isLuaShape) {
    applyLuaPayload(payload);
  } else {
    applyLegacyPayload(payload);
  }

  updatePlayerCount();
}

function render() {
  if (activeTab === "jobs") renderJobs();
  else if (activeTab === "robs") renderRobs();
  else if (activeTab === "gangs") renderGangs();
  else if (activeTab === "gangs2") renderGangs2();
  else if (activeTab === "businesses") renderBusinesses();
}

function renderJobs() {
  const el = safeById("job-list");
  if (!el) return;

  const list = filterBySearch(getJobsMerged(), ["label", "name"]);
  el.innerHTML = list
    .map(
      (j) => `
      <div class="job">
        <div class="diamond-container">
          <div class="diamond"><i class="fa-solid ${esc(j.icon || "fa-briefcase")}"></i></div>
        </div>
        <div class="job-name">${esc(j.label || j.name || "-")}</div>
        <div class="job-online">آنلاین : ${nf(j.count)}</div>
      </div>
    `,
    )
    .join("");
}

function cardIcon(type) {
  const iconClass = type === "business" ? "fa-store" : "fa-mask";
  const typeClass = type === "business" ? "business" : "rob";
  return `<i class="fa-solid ${iconClass} rob-icon-glyph ${typeClass}" aria-hidden="true"></i>`;
}

function renderRobs() {
  const el = safeById("rob-list");
  if (!el) return;

  const list = filterBySearch(getRobsMerged(), ["label", "description"]);

  el.innerHTML = list
    .map((r) => {
      const icon = cardIcon("rob");
      return `
      <div class="rob-card-container ${r.active ? "active-container" : ""}">
        <div class="rob-card ${r.active ? "active" : ""}">
          <div class="rob-row">
            <div class="rob-icon">
              ${icon}
            </div>

            <div class="rob-content">
              <div class="rob-pill">${r.active ? "دسترسی" : "قفل"}</div>
              <div class="rob-title">${esc(r.label || "-")}</div>
              <div class="rob-desc">${esc(r.description || "")}</div>

              <div class="rob-meta">
                <div class="meta-pill">پلیس آنلاین : ${nf(r.policeOnline)}</div>
                <div class="meta-pill">پلیس مورد نیاز : ${nf(r.requiredPolice)}</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    `;
    })
    .join("");
}

function renderGangs() {
  const tbody = safeById("gang-body");
  if (!tbody) return;

  const list = filterBySearch(dataStore.gangs || [], ["label", "name"]);

  tbody.innerHTML = list
    .map((g, i) => {
      const logoHtml = g.logo
        ? `<img class="gang-logo" src="" alt="${esc(g.label || g.name || "gang")}" onerror="this.outerHTML='<span class=&quot;logo-dot&quot;></span>'" />`
        : '<span class="logo-dot"></span>';

      return `
      <tr>
        <td>${nf(i + 1)}</td>
        <td>${logoHtml}</td>
        <td>${esc(g.label || g.name || "-")}</td>
        <td>${nf(g.level)}</td>
        <td>${nf(g.xp)}</td>
        <td>${nf(g.members ?? 0)}</td>
        <td>${nf(g.kills ?? 0)}</td>
      </tr>
    `;
    })
    .join("");
}

function renderGangs2() {
  const tbody = safeById("gang-body2");
  if (!tbody) return;

  const list = filterBySearch(dataStore.gangs2 || [], ["label", "name"]);

  tbody.innerHTML = list
    .map((g, i) => {
      const logoHtml = g.logo
        ? `<img class="gang-logo" src="" alt="${esc(g.label || g.name || "gang")}" onerror="this.outerHTML='<span class=&quot;logo-dot&quot;></span>'" />`
        : '<span class="logo-dot"></span>';
      return `
      <tr>
        <td>${nf(i + 1)}</td>
        <td>${logoHtml}</td>
        <td>${esc(g.label || g.name || "-")}</td>
        <td>${nf(g.level)}</td>
        <td>${nf(g.point)}</td>
      </tr>
    `;
    })
    .join("");
}

function bindBusinessWaypoint(el) {
  el.querySelectorAll(".business-waypoint[data-waypoint='1']").forEach((btn) => {
    btn.addEventListener("click", (event) => {
      event.preventDefault();
      event.stopPropagation();

      const x = Number(btn.dataset.x);
      const y = Number(btn.dataset.y);

      if (!Number.isFinite(x) || !Number.isFinite(y)) return;
      postNui("setBusinessWaypoint", { x, y });
    });
  });
}

function renderBusinesses() {
  const el =
    safeById("business-list") ||
    safeQS('.view[data-view="businesses"] .businesses-grid');
  if (!el) return;

  const list = filterBySearch(getBusinessesMerged(), [
    "label",
    "name",
    "description",
    "job",
  ]);

  el.innerHTML = list
    .map((b) => {
      const hasWaypoint = Number.isFinite(Number(b.x)) && Number.isFinite(Number(b.y));
      const icon = cardIcon("business");

      return `
      <div
        class="rob-card-container business-card ${b.active ? "active-container" : ""}"
        data-waypoint="${hasWaypoint ? "1" : "0"}"
        data-x="${hasWaypoint ? Number(b.x) : ""}"
        data-y="${hasWaypoint ? Number(b.y) : ""}"
      >
        <div class="rob-card ${b.active ? "active" : ""}">
          <div class="rob-row">
            <div class="rob-icon">
              ${icon}
            </div>

            <div class="rob-content">
              <div class="rob-pill">${b.active ? "باز" : "بسته"}</div>
              <div class="rob-title">${esc(b.label || b.name || "-")}</div>
              <div class="rob-desc">${esc(b.description || "")}</div>

              <div class="business-meta">
                <div class="meta-pill">شغل: ${esc(b.job || "عمومی")}</div>
                ${hasWaypoint ? `<button class="meta-pill business-waypoint" type="button" title="Set waypoint" data-waypoint="1" data-x="${Number(b.x)}" data-y="${Number(b.y)}"><i class="fa-solid fa-location-dot"></i></button>` : ""}
              </div>
            </div>
          </div>
        </div>
      </div>
    `;
    })
    .join("");

  bindBusinessWaypoint(el);
}

window.addEventListener("message", (e) => {
  const msg = e.data || {};
  const payload = msg.data || {};

  if (msg.action === "open") {
    sb?.classList.remove("hidden");
    applyPayload(payload);
    setActiveTab("jobs");
    return;
  }

  if (msg.action === "update") {
    applyPayload(payload);

    if (!sb?.classList.contains("hidden")) {
      render();
    }
    return;
  }

  if (msg.action === "display") {
    const show = !!msg.show;
    sb?.classList.toggle("hidden", !show);

    if (show) {
      applyPayload(payload);
      render();
    }
    return;
  }

  if (msg.action === "close") {
    sb?.classList.add("hidden");
  }
});

window.addEventListener("keydown", (event) => {
  if (event.key !== "Escape" && event.code !== "Escape") return;
  if (!isScoreboardVisible()) return;

  event.preventDefault();
  closeScoreboardUi();
});

updatePlayerCount();
setActiveTab("jobs");