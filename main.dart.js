(function () {
  const VALID_USER = "mohammad";
  const VALID_PASS = "0000";
  const STORAGE_KEY = "alhayat_hospital_state_v1";

  const DEFAULT_DATA = {
    doctors: [
      {
        id: "d1",
        name: "د. سامر الخطيب",
        specialty: "عيادة العظمية",
        salary: 2500,
        fee: 50,
        photo: "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=600&q=80"
      },
      {
        id: "d2",
        name: "د. ريم الحسن",
        specialty: "عيادة القلبية",
        salary: 2800,
        fee: 60,
        photo: "https://images.unsplash.com/photo-1594824476967-48c8b964ac31?auto=format&fit=crop&w=600&q=80"
      },
      {
        id: "d3",
        name: "د. مازن النجار",
        specialty: "عيادة الأطفال",
        salary: 2200,
        fee: 40,
        photo: "https://images.unsplash.com/photo-1622253692010-333f2da6031d?auto=format&fit=crop&w=600&q=80"
      }
    ],
    patients: [
      {
        id: "p1",
        name: "ليلى منصور",
        age: 32,
        doctorId: "d1",
        condition: "ألم في الركبة",
        photo: "https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=600&q=80"
      },
      {
        id: "p2",
        name: "أحمد درويش",
        age: 45,
        doctorId: "d2",
        condition: "متابعة ضغط الدم",
        photo: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=600&q=80"
      }
    ],
    appointments: [
      {
        id: "a1",
        patientId: "p1",
        doctorId: "d1",
        date: new Date().toISOString().split("T")[0],
        time: "10:30"
      }
    ]
  };

  let state = loadState();
  let activeTab = "doctors";

  function loadState() {
    try {
      const raw = localStorage.getItem(STORAGE_KEY);
      if (raw) {
        const parsed = JSON.parse(raw);
        if (parsed && Array.isArray(parsed.doctors) && Array.isArray(parsed.patients) && Array.isArray(parsed.appointments)) {
          return parsed;
        }
      }
    } catch (e) {}
    return JSON.parse(JSON.stringify(DEFAULT_DATA));
  }

  function saveState() {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
    } catch (e) {}
  }

  function showToast(msg) {
    const toast = document.getElementById("toast");
    if (!toast) return;
    toast.textContent = msg;
    toast.style.display = "block";
    clearTimeout(showToast._timer);
    showToast._timer = setTimeout(() => {
      toast.style.display = "none";
    }, 3000);
  }

  function enterApp() {
    const loginScreen = document.getElementById("login-screen");
    const appScreen = document.getElementById("app-screen");
    if (loginScreen) loginScreen.style.display = "none";
    if (appScreen) appScreen.style.display = "block";
    renderAll();
  }

  function exitApp() {
    const loginScreen = document.getElementById("login-screen");
    const appScreen = document.getElementById("app-screen");
    if (appScreen) appScreen.style.display = "none";
    if (loginScreen) loginScreen.style.display = "flex";
  }

  function handleLogin() {
    const userEl = document.getElementById("login-user");
    const passEl = document.getElementById("login-pass");
    const errEl = document.getElementById("login-error");

    const username = userEl ? userEl.value.trim() : "";
    const password = passEl ? passEl.value.trim() : "";

    if (username === VALID_USER && password === VALID_PASS) {
      if (errEl) errEl.style.display = "none";
      try {
        localStorage.setItem("alhayat_logged_in", "1");
      } catch (e) {}
      enterApp();
      showToast("تم تسجيل الدخول بنجاح إلى مشفى الحياة");
    } else {
      if (errEl) {
        errEl.textContent = "اسم المستخدم أو كلمة المرور غير صحيحة (البيانات المطلوبة: mohammad / 0000)";
        errEl.style.display = "block";
      }
    }
  }

  function switchTab(tabName) {
    activeTab = tabName;
    document.querySelectorAll(".nav-btn").forEach((btn) => {
      btn.classList.toggle("active", btn.getAttribute("data-tab") === tabName);
    });

    const tabs = ["doctors", "patients", "appointments", "accounting"];
    tabs.forEach((t) => {
      const el = document.getElementById("tab-" + t);
      if (el) el.style.display = t === tabName ? "block" : "none";
    });
  }

  function getDoctorPatientsCount(doctorId) {
    return state.patients.filter((p) => p.doctorId === doctorId).length;
  }

  function renderKPIs() {
    const kpiRow = document.getElementById("kpi-row");
    if (!kpiRow) return;

    const totalRevenue = state.doctors.reduce((sum, doc) => {
      return sum + getDoctorPatientsCount(doc.id) * Number(doc.fee || 0);
    }, 0);
    const totalSalaries = state.doctors.reduce((sum, doc) => sum + Number(doc.salary || 0), 0);

    kpiRow.innerHTML = `
      <div class="stat-card">
        <div>عدد الأطباء</div>
        <div class="stat-val">${state.doctors.length}</div>
      </div>
      <div class="stat-card">
        <div>عدد المرضى المسجلين</div>
        <div class="stat-val">${state.patients.length}</div>
      </div>
      <div class="stat-card">
        <div>المواعيد المحجوزة</div>
        <div class="stat-val">${state.appointments.length}</div>
      </div>
      <div class="stat-card">
        <div>صافي الأرباح التقديري ($)</div>
        <div class="stat-val">${totalRevenue - totalSalaries} $</div>
      </div>
    `;
  }

  function renderClinicFilter() {
    const filter = document.getElementById("clinic-filter");
    if (!filter) return;
    const current = filter.value || "ALL";
    const specialties = Array.from(new Set(state.doctors.map((d) => d.specialty)));
    filter.innerHTML = <option value="ALL">كل العيادات والاختصاصات</option> +
      specialties.map((s) => <option value="${s}">${s}</option>).join("");
    filter.value = specialties.includes(current) ? current : "ALL";
  }

  function renderDoctors() {
    renderClinicFilter();
    const grid = document.getElementById("doctors-grid");
    const filterVal = document.getElementById("clinic-filter")?.value || "ALL";
    if (!grid) return;

    const list = filterVal === "ALL"
      ? state.doctors
      : state.doctors.filter((d) => d.specialty === filterVal);

    if (!list.length) {
      grid.innerHTML = <p style="color:var(--muted);">لا يوجد أطباء ضمن هذا الاختصاص حالياً.</p>;
      return;
    }

    grid.innerHTML = list.map((doc) => {
      const count = getDoctorPatientsCount(doc.id);
      const fallbackImg = "https://placehold.co/600x350/0d9488/ffffff?text=" + encodeURIComponent(doc.name);
      return `
        <div class="profile-card">
          <img src="${doc.photo || fallbackImg}" alt="${doc.name}" onerror="this.src='${fallbackImg}'" />
          <div class="profile-body">
            <div>
              <span class="pill">${doc.specialty}</span>
              <h3 style="margin:4px 0;">${doc.name}</h3>
              <div style="font-size:13px; color:var(--muted);">الراتب الشهري: <strong>${doc.salary} $</strong> | المعاينة: <strong>${doc.fee} $</strong></div>
              <div class="count-badge">عدد المرضى: ${count}</div>
            </div>
            <div style="display:flex; gap:8px; margin-top:10px;">
              <button class="btn btn-outline" style="flex:1;" onclick="editDoctor('${doc.id}')">تعديل</button>
              <button class="btn btn-danger" onclick="deleteDoctor('${doc.id}')">حذف</button>
            </div>
          </div>
        </div>
      `;
    }).join("");
  }

  function renderDoctorSelects() {
    const patDocSelect = document.getElementById("pat-doctor");
    const apptDocSelect = document.getElementById("appt-doctor");
    const options = state.doctors.map((d) => <option value="${d.id}">${d.name} (${d.specialty})</option>).join("");
    if (patDocSelect) patDocSelect.innerHTML = options;
    if (apptDocSelect) apptDocSelect.innerHTML = options;
  }

  function renderPatientSelect() {
    const apptPatSelect = document.getElementById("appt-patient");
    if (!apptPatSelect) return;
    apptPatSelect.innerHTML = state.patients.map((p) => <option value="${p.id}">${p.name}</option>).join("");
  }

  function renderPatients() {
    renderDoctorSelects();
    renderPatientSelect();
    const grid = document.getElementById("patients-grid");
    if (!grid) return;

    if (!state.patients.length) {
      grid.innerHTML = <p style="color:var(--muted);">لا يوجد مرضى مسجلون حالياً.</p>;
      return;
    }

    grid.innerHTML = state.patients.map((pat) => {
      const doc = state.doctors.find((d) => d.id === pat.doctorId);
      const fallbackImg = "https://placehold.co/600x350/0284c7/ffffff?text=" + encodeURIComponent(pat.name);
      return `
        <div class="profile-card">
          <img src="${pat.photo || fallbackImg}" alt="${pat.name}" onerror="this.src='${fallbackImg}'" />
          <div class="profile-body">
            <div>
              <span class="pill">العمر: ${pat.age} سنة</span>
              <h3 style="margin:4px 0;">${pat.name}</h3>
              <div style="font-size:13px; color:var(--muted);">الحالة: <strong>${pat.condition || "غير محددة"}</strong></div>
              <div style="font-size:13px; color:var(--primary-dark); margin-top:6px;">الدكتور المتابع: <strong>${doc ? doc.name : "غير محدد"}</strong></div>
            </div>
            <div style="display:flex; gap:8px; margin-top:12px;">
              <button class="btn btn-outline" style="flex:1;" onclick="editPatient('${pat.id}')">تعديل</button>
              <button class="btn btn-danger" onclick="deletePatient('${pat.id}')">حذف</button>
            </div>
          </div>
        </div>
      `;
    }).join("");
  }

  function renderAppointments() {
    const tbody = document.getElementById("appointments-tbody");
    if (!tbody) return;

    if (!state.appointments.length) {
      tbody.innerHTML = <tr><td colspan="5" style="text-align:center; color:var(--muted);">لا توجد مواعيد محجوزة حالياً.</td></tr>;
      return;
    }

    tbody.innerHTML = state.appointments.map((appt) => {
      const pat = state.patients.find((p) => p.id === appt.patientId);
      const doc = state.doctors.find((d) => d.id === appt.doctorId);
      return `
        <tr>
          <td>${pat ? pat.name : "مريض"}</td>
          <td>${doc ? ${doc.name} - ${doc.specialty} : "طبيب"}</td>
          <td>${appt.date} الساعة ${appt.time}</td>
          <td>${doc ? doc.fee : 0} $</td>
          <td><button class="btn btn-danger" onclick="deleteAppointment('${appt.id}')">إلغاء</button></td>
        </tr>
      `;
    }).join("");
  }

  function renderAccounting() {
    const kpis = document.getElementById("accounting-kpis");
    const tbody = document.getElementById("accounting-tbody");
    if (!tbody) return;

    let totalConsults = 0;
    let totalSalaries = 0;

    const rows = state.doctors.map((doc) => {
      const count = getDoctorPatientsCount(doc.id);
      const fee = Number(doc.fee || 0);
      const salary = Number(doc.salary || 0);
      const consultSum = count * fee;
      const net = consultSum - salary;
      totalConsults += consultSum;
      totalSalaries += salary;

      return `
        <tr>
          <td><strong>${doc.name}</strong></td>
          <td>${doc.specialty}</td>
          <td>${count}</td>
          <td>${fee} $</td>
          <td>${consultSum} $</td>
          <td>${salary} $</td>
          <td style="font-weight:800; color:${net >= 0 ? "var(--success)" : "var(--danger)"};">${net} $</td>
        </tr>
      `;
    }).join("");

    tbody.innerHTML = rows || <tr><td colspan="7" style="text-align:center; color:var(--muted);">لا توجد بيانات محاسبية بعد.</td></tr>;

    if (kpis) {
      kpis.innerHTML = `
        <div class="stat-card">
          <div>إجمالي المعاينات ($)</div>
          <div class="stat-val">${totalConsults} $</div>
        </div>
        <div class="stat-card">
          <div>إجمالي الرواتب الشهرية ($)</div>
          <div class="stat-val">${totalSalaries} $</div>
        </div>
        <div class="stat-card">
          <div>صافي الأرباح ($)</div>
          <div class="stat-val">${totalConsults - totalSalaries} $</div>
        </div>
      `;
    }
  }

  function renderAll() {
    renderKPIs();
    renderDoctors();
    renderPatients();
    renderAppointments();
    renderAccounting();
  }

  function resetDoctorForm() {
    document.getElementById("doc-edit-id").value = "";
    document.getElementById("doc-name").value = "";
    document.getElementById("doc-salary").value = "";
    document.getElementById("doc-fee").value = "";
    document.getElementById("doc-photo").value = "";
    document.getElementById("save-doc-btn").textContent = "إضافة دكتور";
    document.getElementById("cancel-doc-btn").style.display = "none";
  }

  function saveDoctor() {
    const id = document.getElementById("doc-edit-id").value;
    const name = document.getElementById("doc-name").value.trim();
    const specialty = document.getElementById("doc-specialty").value;
    const salary = Number(document.getElementById("doc-salary").value || 0);
    const fee = Number(document.getElementById("doc-fee").value || 0);
    const photo = document.getElementById("doc-photo").value.trim();

    if (!name) {
      showToast("يرجى إدخال اسم الدكتور");
      return;
    }

    if (id) {
      const idx = state.doctors.findIndex((d) => d.id === id);
      if (idx > -1) {
        state.doctors[idx] = { ...state.doctors[idx], name, specialty, salary, fee, photo };
      }
      showToast("تم تعديل بيانات الدكتور");
    } else {
      state.doctors.push({
        id: "d_" + Date.now(),
        name,
        specialty,
        salary,
        fee,
        photo
      });
      showToast("تمت إضافة الدكتور بنجاح");
    }

    saveState();
    resetDoctorForm();
    renderAll();
  }

  window.editDoctor = function (id) {
    const doc = state.doctors.find((d) => d.id === id);
    if (!doc) return;
    document.getElementById("doc-edit-id").value = doc.id;
    document.getElementById("doc-name").value = doc.name;
    document.getElementById("doc-specialty").value = doc.specialty;
    document.getElementById("doc-salary").value = doc.salary;
    document.getElementById("doc-fee").value = doc.fee;
    document.getElementById("doc-photo").value = doc.photo || "";
    document.getElementById("save-doc-btn").textContent = "حفظ التعديل";
    document.getElementById("cancel-doc-btn").style.display = "inline-flex";
  };

  window.deleteDoctor = function (id) {
    state.doctors = state.doctors.filter((d) => d.id !== id);
    saveState();
    renderAll();
    showToast("تم حذف الطبيب");
  };

  function resetPatientForm() {
    document.getElementById("pat-edit-id").value = "";
    document.getElementById("pat-name").value = "";
    document.getElementById("pat-age").value = "";
    document.getElementById("pat-condition").value = "";
    document.getElementById("pat-photo").value = "";
    document.getElementById("save-pat-btn").textContent = "تسجيل مريض";
    document.getElementById("cancel-pat-btn").style.display = "none";
  }

  function savePatient() {
    const id = document.getElementById("pat-edit-id").value;
    const name = document.getElementById("pat-name").value.trim();
    const age = Number(document.getElementById("pat-age").value || 0);
    const doctorId = document.getElementById("pat-doctor").value;
    const condition = document.getElementById("pat-condition").value.trim();
    const photo = document.getElementById("pat-photo").value.trim();

    if (!name) {
      showToast("يرجى إدخال اسم المريض");
      return;
    }

    if (id) {
      const idx = state.patients.findIndex((p) => p.id === id);
      if (idx > -1) {
        state.patients[idx] = { ...state.patients[idx], name, age, doctorId, condition, photo };
      }
      showToast("تم تحديث بيانات المريض");
    } else {
      state.patients.push({
        id: "p_" + Date.now(),
        name,
        age,
        doctorId,
        condition,
        photo
      });
      showToast("تم تسجيل المريض بنجاح");
    }

    saveState();
    resetPatientForm();
    renderAll();
  }

  window.editPatient = function (id) {
    const pat = state.patients.find((p) => p.id === id);
    if (!pat) return;
    document.getElementById("pat-edit-id").value = pat.id;
    document.getElementById("pat-name").value = pat.name;
    document.getElementById("pat-age").value = pat.age;
    document.getElementById("pat-doctor").value = pat.doctorId;
    document.getElementById("pat-condition").value = pat.condition || "";
    document.getElementById("pat-photo").value = pat.photo || "";
    document.getElementById("save-pat-btn").textContent = "حفظ التعديل";
    document.getElementById("cancel-pat-btn").style.display = "inline-flex";
  };

  window.deletePatient = function (id) {
    state.patients = state.patients.filter((p) => p.id !== id);
    saveState();
    renderAll();
    showToast("تم حذف المريض");
  };

  function bookAppointment() {
    const patientId = document.getElementById("appt-patient").value;
    const doctorId = document.getElementById("appt-doctor").value;
    const date = document.getElementById("appt-date").value;
    const time = document.getElementById("appt-time").value;

    if (!patientId || !doctorId || !date || !time) {
      showToast("يرجى اختيار المريض والدكتور والتاريخ والوقت");
      return;
    }

    state.appointments.unshift({
      id: "a_" + Date.now(),
      patientId,
      doctorId,
      date,
      time
    });

    saveState();
    renderKPIs();
    renderAppointments();

    const pat = state.patients.find((p) => p.id === patientId);
    const doc = state.doctors.find((d) => d.id === doctorId);
    const box = document.getElementById("latest-appointment-box");
    if (box) {
      box.style.display = "block";
      box.textContent = تم تأكيد موعد المريض (${pat ? pat.name : ""}) مع (${doc ? doc.name : ""}) بتاريخ ${date} الساعة ${time}.;
    }
    showToast("تم تأكيد حجز الموعد");
  }

  window.deleteAppointment = function (id) {
    state.appointments = state.appointments.filter((a) => a.id !== id);
    saveState();
    renderKPIs();
    renderAppointments();
    showToast("تم إلغاء الموعد");
  };

  function initEvents() {
    const loginBtn = document.getElementById("login-btn");
    if (loginBtn) loginBtn.addEventListener("click", handleLogin);

    ["login-user", "login-pass"].forEach((id) => {
      const input = document.getElementById(id);
      if (input) {
        input.addEventListener("keydown", function (e) {
          if (e.key === "Enter") handleLogin();
        });
      }
    });

    const logoutBtn = document.getElementById("logout-btn");
    if (logoutBtn) {
      logoutBtn.addEventListener("click", function () {
        try {
          localStorage.removeItem("alhayat_logged_in");
        } catch (e) {}
        exitApp();
      });
    }

    document.querySelectorAll(".nav-btn").forEach((btn) => {
      btn.addEventListener("click", function () {
        const tab = btn.getAttribute("data-tab");
        if (tab) switchTab(tab);
      });
    });

    const clinicFilter = document.getElementById("clinic-filter");
    if (clinicFilter) clinicFilter.addEventListener("change", renderDoctors);

    document.getElementById("save-doc-btn")?.addEventListener("click", saveDoctor);
    document.getElementById("cancel-doc-btn")?.addEventListener("click", resetDoctorForm);

    document.getElementById("save-pat-btn")?.addEventListener("click", savePatient);
    document.getElementById("cancel-pat-btn")?.addEventListener("click", resetPatientForm);

    document.getElementById("book-appt-btn")?.addEventListener("click", bookAppointment);

    const dateInput = document.getElementById("appt-date");
    if (dateInput && !dateInput.value) {
      dateInput.value = new Date().toISOString().split("T")[0];
    }

    try {
      if (localStorage.getItem("alhayat_logged_in") === "1") {
        enterApp();
      }
    } catch (e) {}
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", initEvents);
  } else {
    initEvents();
  }
})();
