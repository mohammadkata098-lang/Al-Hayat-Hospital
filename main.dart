import 'dart:convert';
import 'dart:js_interop';
import 'package:web/web.dart' as web;

const String _storageKey = 'alhayat_hospital_state_v1';

class Doctor {
  String id;
  String name;
  String specialty;
  double salary;
  double fee;
  String photo;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.salary,
    required this.fee,
    required this.photo,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'specialty': specialty,
        'salary': salary,
        'fee': fee,
        'photo': photo,
      };

  factory Doctor.fromJson(Map<String, dynamic> json) => Doctor(
        id: (json['id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        specialty: (json['specialty'] ?? 'عيادة العظمية').toString(),
        salary: (json['salary'] as num?)?.toDouble() ?? 2500,
        fee: (json['fee'] as num?)?.toDouble() ?? 50,
        photo: (json['photo'] ?? '').toString(),
      );
}

class Patient {
  String id;
  String name;
  int age;
  String doctorId;
  String condition;
  String photo;

  Patient({
    required this.id,
    required this.name,
    required this.age,
    required this.doctorId,
    required this.condition,
    required this.photo,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'age': age,
        'doctorId': doctorId,
        'condition': condition,
        'photo': photo,
      };

  factory Patient.fromJson(Map<String, dynamic> json) => Patient(
        id: (json['id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        age: (json['age'] as num?)?.toInt() ?? 25,
        doctorId: (json['doctorId'] ?? '').toString(),
        condition: (json['condition'] ?? 'مراجعة عامة').toString(),
        photo: (json['photo'] ?? '').toString(),
      );
}

class Appointment {
  String id;
  String patientId;
  String doctorId;
  String date;
  String time;

  Appointment({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.date,
    required this.time,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'patientId': patientId,
        'doctorId': doctorId,
        'date': date,
        'time': time,
      };

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
        id: (json['id'] ?? '').toString(),
        patientId: (json['patientId'] ?? '').toString(),
        doctorId: (json['doctorId'] ?? '').toString(),
        date: (json['date'] ?? '').toString(),
        time: (json['time'] ?? '').toString(),
      );
}

final Map<String, String> specialtyImages = {
  'عيادة العظمية':
      'https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=700&q=80',
  'عيادة القلبية':
      'https://images.unsplash.com/photo-1628348068343-c6a848d2b6dd?auto=format&fit=crop&w=700&q=80',
  'عيادة الأطفال':
      'https://images.unsplash.com/photo-1666214280557-f1b5022eb634?auto=format&fit=crop&w=700&q=80',
  'عيادة الجلدية':
      'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=700&q=80',
  'عيادة الباطنية':
      'https://images.unsplash.com/photo-1551076805-e1869033e561?auto=format&fit=crop&w=700&q=80',
};

const String defaultPatientPhoto =
    'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=600&q=80';

List<Doctor> _seedDoctors() => [
      Doctor(
        id: 'd1',
        name: 'د. أحمد العلي',
        specialty: 'عيادة العظمية',
        salary: 2800,
        fee: 60,
        photo:
            'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=700&q=80',
      ),
      Doctor(
        id: 'd2',
        name: 'د. سارة منصور',
        specialty: 'عيادة القلبية',
        salary: 3400,
        fee: 80,
        photo:
            'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?auto=format&fit=crop&w=700&q=80',
      ),
      Doctor(
        id: 'd3',
        name: 'د. محمود الحسن',
        specialty: 'عيادة الأطفال',
        salary: 2400,
        fee: 45,
        photo:
            'https://images.unsplash.com/photo-1622253692010-333f2da6031d?auto=format&fit=crop&w=700&q=80',
      ),
    ];

List<Patient> _seedPatients() => [
      Patient(
        id: 'p1',
        name: 'رامي يوسف',
        age: 29,
        doctorId: 'd1',
        condition: 'كسر في الكاحل',
        photo:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=600&q=80',
      ),
      Patient(
        id: 'p2',
        name: 'نور الهدى',
        age: 41,
        doctorId: 'd1',
        condition: 'آلام أسفل الظهر',
        photo:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=600&q=80',
      ),
      Patient(
        id: 'p3',
        name: 'خالد درويش',
        age: 54,
        doctorId: 'd2',
        condition: 'متابعة ضغط الدم',
        photo:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=600&q=80',
      ),
      Patient(
        id: 'p4',
        name: 'جنى الصغير',
        age: 7,
        doctorId: 'd3',
        condition: 'نزلة برد وحرارة',
        photo:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=600&q=80',
      ),
    ];

List<Appointment> _seedAppointments() => [
      Appointment(
        id: 'a1',
        patientId: 'p1',
        doctorId: 'd1',
        date: '2026-12-12',
        time: '11:00',
      ),
    ];

List<Doctor> doctors = [];
List<Patient> patients = [];
List<Appointment> appointments = [];

String activeTab = 'doctors';
String selectedClinicFilter = 'ALL';
int _idCounter = 100;

String nextId(String prefix) {
  _idCounter++;
  return '${prefix}_$_idCounter';
}

void saveToLocalStorage() {
  try {
    final payload = jsonEncode({
      'idCounter': _idCounter,
      'doctors': doctors.map((d) => d.toJson()).toList(),
      'patients': patients.map((p) => p.toJson()).toList(),
      'appointments': appointments.map((a) => a.toJson()).toList(),
    });
    web.window.localStorage.setItem(_storageKey, payload);
  } catch (_) {
    // تجاهل أي خطأ في بيئات تمنع الوصول إلى localStorage
  }
}

void loadFromLocalStorage() {
  try {
    final raw = web.window.localStorage.getItem(_storageKey);
    if (raw == null || raw.trim().isEmpty) {
      doctors = _seedDoctors();
      patients = _seedPatients();
      appointments = _seedAppointments();
      saveToLocalStorage();
      return;
    }

    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid state format');
    }

    _idCounter = (decoded['idCounter'] as num?)?.toInt() ?? 100;

    final rawDocs = decoded['doctors'];
    doctors = rawDocs is List
        ? rawDocs
            .whereType>()
            .map(Doctor.fromJson)
            .toList()
        : _seedDoctors();

    final rawPats = decoded['patients'];
    patients = rawPats is List
        ? rawPats
            .whereType>()
            .map(Patient.fromJson)
            .toList()
        : _seedPatients();

    final rawAppts = decoded['appointments'];
    appointments = rawAppts is List
        ? rawAppts
            .whereType>()
            .map(Appointment.fromJson)
            .toList()
        : _seedAppointments();
  } catch (_) {
    doctors = _seedDoctors();
    patients = _seedPatients();
    appointments = _seedAppointments();
    saveToLocalStorage();
  }
}

web.HTMLElement? el(String id) =>
    web.document.getElementById(id) as web.HTMLElement?;

web.HTMLInputElement? inputEl(String id) =>
    web.document.getElementById(id) as web.HTMLInputElement?;

web.HTMLSelectElement? selectEl(String id) =>
    web.document.getElementById(id) as web.HTMLSelectElement?;

String esc(String text) => text
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');

void showToast(String msg) {
  final toast = el('toast');
  if (toast == null) return;
  toast.textContent = msg;
  toast.style.display = 'block';
  web.window.setTimeout(
    (() {
      toast.style.display = 'none';
    }).toJS,
    2600,
  );
}

int patientCountForDoctor(String doctorId) =>
    patients.where((p) => p.doctorId == doctorId).length;

Doctor? findDoctor(String id) {
  for (final d in doctors) {
    if (d.id == id) return d;
  }
  return null;
}

Patient? findPatient(String id) {
  for (final p in patients) {
    if (p.id == id) return p;
  }
  return null;
}

void renderAll() {
  renderKpis();
  renderDoctors();
  renderPatients();
  renderAppointmentDropdowns();
  renderAppointments();
  renderAccounting();
}

void renderKpis() {
  final kpiRow = el('kpi-row');
  if (kpiRow == null) return;

  final totalFees = doctors.fold<double>(
    0,
    (sum, d) => sum + (patientCountForDoctor(d.id) * d.fee),
  );
  final totalSalaries = doctors.fold<double>(0, (sum, d) => sum + d.salary);
  final netProfit = totalFees - totalSalaries;

  kpiRow.innerHTML = '''
    <div class="stat-card">
      <div>عدد الأطباء</div>
      <div class="stat-val">${doctors.length}</div>
    </div>
    <div class="stat-card">
      <div>إجمالي المرضى</div>
      <div class="stat-val">${patients.length}</div>
    </div>
    <div class="stat-card">
      <div>المواعيد المحجوزة</div>
      <div class="stat-val">${appointments.length}</div>
    </div>
    <div class="stat-card">
      <div>صافي ربح المشفى</div>
      <div class="stat-val" style="color:${netProfit >= 0 ? '#15803d' : '#e11d48'};">${netProfit.toStringAsFixed(0)} \$</div>
    </div>
  '''
      .toJS;
}

void renderDoctors() {
  final grid = el('doctors-grid');
  if (grid == null) return;

  final visibleDoctors = selectedClinicFilter == 'ALL'
      ? doctors
      : doctors.where((d) => d.specialty == selectedClinicFilter).toList();

  final buffer = StringBuffer();
  for (final d in visibleDoctors) {
    final count = patientCountForDoctor(d.id);
    final specImg = specialtyImages[d.specialty] ??
        'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?auto=format&fit=crop&w=700&q=80';

    buffer.write('''
      <div class="profile-card">
        <img src="${esc(d.photo)}" alt="${esc(d.name)}" onerror="this.src='https://placehold.co/600x350/0d9488/ffffff?text=Doctor'" />
        <div class="profile-body">
          <div>
            <span class="pill">${esc(d.specialty)}</span>
            <h3 style="margin:2px 0 6px;">${esc(d.name)}</h3>
            <div style="font-size:13px; color:#475569;">الراتب: <b>${d.salary.toStringAsFixed(0)} \$</b> | المعاينة: <b>${d.fee.toStringAsFixed(0)} \$</b></div>
            <div class="count-badge">عدد مرضى الدكتور: $count</div>
            <div style="margin-top:8px; display:flex; align-items:center; gap:8px; font-size:12px; color:#64748b;">
              <img src="$specImg" alt="${esc(d.specialty)}" style="width:42px; height:32px; border-radius:8px; object-fit:cover;" />
              <span>صورة اختصاص ${esc(d.specialty)}</span>
            </div>
          </div>
          <div style="display:flex; gap:8px; margin-top:14px;">
            <button class="btn btn-outline" style="flex:1;" data-edit-doc="${esc(d.id)}">تعديل</button>
            <button class="btn btn-danger" style="flex:1;" data-del-doc="${esc(d.id)}">حذف</button>
          </div>
        </div>
      </div>
    ''');
  }

  grid.innerHTML = buffer.toString().toJS;

  final editButtons = grid.querySelectorAll('[data-edit-doc]');
  for (var i = 0; i < editButtons.length; i++) {
    final btn = editButtons.item(i) as web.HTMLElement;
    final id = btn.getAttribute('data-edit-doc') ?? '';
    btn.addEventListener(
      'click',
      ((web.Event _) {
        startEditDoctor(id);
      }).toJS,
    );
  }

  final delButtons = grid.querySelectorAll('[data-del-doc]');
  for (var i = 0; i < delButtons.length; i++) {
    final btn = delButtons.item(i) as web.HTMLElement;
    final id = btn.getAttribute('data-del-doc') ?? '';
    btn.addEventListener(
      'click',
      ((web.Event _) {
        deleteDoctor(id);
      }).toJS,
    );
  }
}

void startEditDoctor(String id) {
  final d = findDoctor(id);
  if (d == null) return;
  inputEl('doc-edit-id')?.value = d.id;
  inputEl('doc-name')?.value = d.name;
  selectEl('doc-specialty')?.value = d.specialty;
  inputEl('doc-salary')?.value = d.salary.toStringAsFixed(0);
  inputEl('doc-fee')?.value = d.fee.toStringAsFixed(0);
  inputEl('doc-photo')?.value = d.photo;
  el('save-doc-btn')?.textContent = 'حفظ التعديلات';
  el('cancel-doc-btn')?.style.display = 'inline-flex';
}

void resetDoctorForm() {
  inputEl('doc-edit-id')?.value = '';
  inputEl('doc-name')?.value = '';
  inputEl('doc-salary')?.value = '';
  inputEl('doc-fee')?.value = '';
  inputEl('doc-photo')?.value = '';
  el('save-doc-btn')?.textContent = 'إضافة دكتور';
  el('cancel-doc-btn')?.style.display = 'none';
}

void saveDoctor() {
  final editId = inputEl('doc-edit-id')?.value.trim() ?? '';
  final name = inputEl('doc-name')?.value.trim() ?? '';
  final specialty = selectEl('doc-specialty')?.value ?? 'عيادة العظمية';
  final salary =
      double.tryParse(inputEl('doc-salary')?.value.trim() ?? '') ?? 2500;
  final fee = double.tryParse(inputEl('doc-fee')?.value.trim() ?? '') ?? 50;
  var photo = inputEl('doc-photo')?.value.trim() ?? '';

  if (name.isEmpty) {
    showToast('يرجى إدخال اسم الدكتور');
    return;
  }

  if (photo.isEmpty) {
    photo = specialtyImages[specialty] ??
        'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=700&q=80';
  }

  if (editId.isNotEmpty) {
    final existing = findDoctor(editId);
    if (existing != null) {
      existing.name = name;
      existing.specialty = specialty;
      existing.salary = salary;
      existing.fee = fee;
      existing.photo = photo;
      saveToLocalStorage();
      showToast('تم تعديل بيانات الدكتور وحفظها');
    }
  } else {
    doctors.add(
      Doctor(
        id: nextId('d'),
        name: name,
        specialty: specialty,
        salary: salary,
        fee: fee,
        photo: photo,
      ),
    );
    saveToLocalStorage();
    showToast('تمت إضافة الدكتور وحفظه تلقائياً');
  }

  resetDoctorForm();
  renderAll();
}

void deleteDoctor(String id) {
  doctors.removeWhere((d) => d.id == id);
  patients.removeWhere((p) => p.doctorId == id);
  appointments.removeWhere((a) => a.doctorId == id);
  saveToLocalStorage();
  showToast('تم حذف الدكتور وتحديث التخزين');
  renderAll();
}

void renderPatients() {
  final docSelect = selectEl('pat-doctor');
  if (docSelect != null) {
    final prev = docSelect.value;
    final opts = StringBuffer();
    for (final d in doctors) {
      opts.write(
        '<option value="${esc(d.id)}">${esc(d.name)} (${esc(d.specialty)})</option>',
      );
    }
    docSelect.innerHTML = opts.toString().toJS;
    if (prev.isNotEmpty && findDoctor(prev) != null) {
      docSelect.value = prev;
    }
  }

  final grid = el('patients-grid');
  if (grid == null) return;

  final buffer = StringBuffer();
  for (final p in patients) {
    final doc = findDoctor(p.doctorId);
    final docName = doc != null ? '${doc.name} - ${doc.specialty}' : 'غير محدد';

    buffer.write('''
      <div class="profile-card">
        <img src="${esc(p.photo)}" alt="${esc(p.name)}" onerror="this.src='$defaultPatientPhoto'" />
        <div class="profile-body">
          <div>
            <span class="pill">العمر: ${p.age} سنة</span>
            <h3 style="margin:2px 0 6px;">${esc(p.name)}</h3>
            <div style="font-size:13px; color:#475569; margin-bottom:6px;">الحالة: <b>${esc(p.condition)}</b></div>
            <div style="font-size:13px; color:#0f766e; font-weight:700;">الدكتور: ${esc(docName)}</div>
          </div>
          <div style="display:flex; gap:8px; margin-top:14px;">
            <button class="btn btn-outline" style="flex:1;" data-edit-pat="${esc(p.id)}">تعديل</button>
            <button class="btn btn-danger" style="flex:1;" data-del-pat="${esc(p.id)}">حذف</button>
          </div>
        </div>
      </div>
    ''');
  }

  grid.innerHTML = buffer.toString().toJS;

  final editButtons = grid.querySelectorAll('[data-edit-pat]');
  for (var i = 0; i < editButtons.length; i++) {
    final btn = editButtons.item(i) as web.HTMLElement;
    final id = btn.getAttribute('data-edit-pat') ?? '';
    btn.addEventListener(
      'click',
      ((web.Event _) {
        startEditPatient(id);
      }).toJS,
    );
  }

  final delButtons = grid.querySelectorAll('[data-del-pat]');
  for (var i = 0; i < delButtons.length; i++) {
    final btn = delButtons.item(i) as web.HTMLElement;
    final id = btn.getAttribute('data-del-pat') ?? '';
    btn.addEventListener(
      'click',
      ((web.Event _) {
        deletePatient(id);
      }).toJS,
    );
  }
}

void startEditPatient(String id) {
  final p = findPatient(id);
  if (p == null) return;
  inputEl('pat-edit-id')?.value = p.id;
  inputEl('pat-name')?.value = p.name;
  inputEl('pat-age')?.value = p.age.toString();
  selectEl('pat-doctor')?.value = p.doctorId;
  inputEl('pat-condition')?.value = p.condition;
  inputEl('pat-photo')?.value = p.photo;
  el('save-pat-btn')?.textContent = 'حفظ تعديل المريض';
  el('cancel-pat-btn')?.style.display = 'inline-flex';
}

void resetPatientForm() {
  inputEl('pat-edit-id')?.value = '';
  inputEl('pat-name')?.value = '';
  inputEl('pat-age')?.value = '';
  inputEl('pat-condition')?.value = '';
  inputEl('pat-photo')?.value = '';
  el('save-pat-btn')?.textContent = 'تسجيل مريض';
  el('cancel-pat-btn')?.style.display = 'none';
}

void savePatient() {
  final editId = inputEl('pat-edit-id')?.value.trim() ?? '';
  final name = inputEl('pat-name')?.value.trim() ?? '';
  final age = int.tryParse(inputEl('pat-age')?.value.trim() ?? '') ?? 25;
  final doctorId =
      selectEl('pat-doctor')?.value ?? (doctors.isNotEmpty ? doctors.first.id : '');
  final condition = inputEl('pat-condition')?.value.trim() ?? 'مراجعة عامة';
  var photo = inputEl('pat-photo')?.value.trim() ?? '';

  if (name.isEmpty || doctorId.isEmpty) {
    showToast('يرجى إدخال اسم المريض واختيار الدكتور');
    return;
  }

  if (photo.isEmpty) {
    photo = defaultPatientPhoto;
  }

  if (editId.isNotEmpty) {
    final existing = findPatient(editId);
    if (existing != null) {
      existing.name = name;
      existing.age = age;
      existing.doctorId = doctorId;
      existing.condition = condition;
      existing.photo = photo;
      saveToLocalStorage();
      showToast('تم تعديل بيانات المريض وحفظها');
    }
  } else {
    patients.add(
      Patient(
        id: nextId('p'),
        name: name,
        age: age,
        doctorId: doctorId,
        condition: condition,
        photo: photo,
      ),
    );
    saveToLocalStorage();
    showToast('تم تسجيل المريض وحفظه تلقائياً');
  }

  resetPatientForm();
  renderAll();
}

void deletePatient(String id) {
  patients.removeWhere((p) => p.id == id);
  appointments.removeWhere((a) => a.patientId == id);
  saveToLocalStorage();
  showToast('تم حذف المريض وتحديث التخزين');
  renderAll();
}

void renderAppointmentDropdowns() {
  final patSelect = selectEl('appt-patient');
  if (patSelect != null) {
    final buf = StringBuffer();
    for (final p in patients) {
      buf.write('<option value="${esc(p.id)}">${esc(p.name)}</option>');
    }
    patSelect.innerHTML = buf.toString().toJS;
  }

  final docSelect = selectEl('appt-doctor');
  if (docSelect != null) {
    final buf = StringBuffer();
    for (final d in doctors) {
      buf.write(
        '<option value="${esc(d.id)}">${esc(d.name)} - ${esc(d.specialty)}</option>',
      );
    }
    docSelect.innerHTML = buf.toString().toJS;
  }

  final dateInput = inputEl('appt-date');
  if (dateInput != null && dateInput.value.isEmpty) {
    dateInput.value = '2026-12-15';
  }
}

void bookAppointment() {
  final patientId = selectEl('appt-patient')?.value ?? '';
  final doctorId = selectEl('appt-doctor')?.value ?? '';
  final date = inputEl('appt-date')?.value.trim() ?? '';
  final time = inputEl('appt-time')?.value.trim() ?? '';

  if (patientId.isEmpty || doctorId.isEmpty || date.isEmpty || time.isEmpty) {
    showToast('يرجى تعبئة جميع حقول الموعد');
    return;
  }

  final appt = Appointment(
    id: nextId('a'),
    patientId: patientId,
    doctorId: doctorId,
    date: date,
    time: time,
  );
  appointments.add(appt);
  saveToLocalStorage();

  final pat = findPatient(patientId);
  final doc = findDoctor(doctorId);

  final box = el('latest-appointment-box');
  if (box != null) {
    box.style.display = 'block';
    box.innerHTML = '''
      ✅ تم تأكيد حجز الموعد وحفظه! <br/>
      المريض: <b>${esc(pat?.name ?? '')}</b> |
      الدكتور: <b>${esc(doc?.name ?? '')}</b> |
      موعد الحجز: <b>$date الساعة $time</b>
    '''
        .toJS;
  }

  showToast('تم حجز الموعد في $date الساعة $time');
  renderAll();
}

void renderAppointments() {
  final tbody = el('appointments-tbody');
  if (tbody == null) return;

  final buf = StringBuffer();
  for (final a in appointments) {
    final pat = findPatient(a.patientId);
    final doc = findDoctor(a.doctorId);

    buf.write('''
      <tr>
        <td><b>${esc(pat?.name ?? 'مريض')}</b></td>
        <td>${esc(doc?.name ?? 'دكتور')} (${esc(doc?.specialty ?? '')})</td>
        <td><span class="pill">${esc(a.date)} — ${esc(a.time)}</span></td>
        <td>${(doc?.fee ?? 0).toStringAsFixed(0)} \$</td>
        <td><button class="btn btn-danger" data-del-appt="${esc(a.id)}">إلغاء</button></td>
      </tr>
    ''');
  }

  tbody.innerHTML = buf.toString().toJS;

  final delBtns = tbody.querySelectorAll('[data-del-appt]');
  for (var i = 0; i < delBtns.length; i++) {
    final btn = delBtns.item(i) as web.HTMLElement;
    final id = btn.getAttribute('data-del-appt') ?? '';
    btn.addEventListener(
      'click',
      ((web.Event _) {
        appointments.removeWhere((a) => a.id == id);
        saveToLocalStorage();
        showToast('تم إلغاء الموعد وتحديث التخزين');
        renderAll();
      }).toJS,
    );
  }
}

void renderAccounting() {
  final kpis = el('accounting-kpis');
  final tbody = el('accounting-tbody');
  if (kpis == null || tbody == null) return;

  var totalConsultations = 0.0;
  var totalSalaries = 0.0;
  final rows = StringBuffer();

  for (final d in doctors) {
    final count = patientCountForDoctor(d.id);
    final consultTotal = count * d.fee;
    final netClinic = consultTotal - d.salary;

    totalConsultations += consultTotal;
    totalSalaries += d.salary;

    rows.write('''
      <tr>
        <td><b>${esc(d.name)}</b></td>
        <td>${esc(d.specialty)}</td>
        <td><b>$count</b></td>
        <td>${d.fee.toStringAsFixed(0)} \$</td>
        <td style="color:#0284c7; font-weight:700;">${consultTotal.toStringAsFixed(0)} \$</td>
        <td style="color:#e11d48; font-weight:700;">${d.salary.toStringAsFixed(0)} \$</td>
        <td style="color:${netClinic >= 0 ? '#15803d' : '#e11d48'}; font-weight:800;">${netClinic.toStringAsFixed(0)} \$</td>
      </tr>
    ''');
  }

  final hospitalProfit = totalConsultations - totalSalaries;

  kpis.innerHTML = '''
    <div class="stat-card">
      <div>إجمالي أجور المعاينات</div>
      <div class="stat-val" style="color:#0284c7;">${totalConsultations.toStringAsFixed(0)} \$</div>
    </div>
    <div class="stat-card">
      <div>إجمالي رواتب الأطباء</div>
      <div class="stat-val" style="color:#e11d48;">${totalSalaries.toStringAsFixed(0)} \$</div>
    </div>
    <div class="stat-card">
      <div>صافي أرباح مشفى الحياة</div>
      <div class="stat-val" style="color:${hospitalProfit >= 0 ? '#15803d' : '#e11d48'};">${hospitalProfit.toStringAsFixed(0)} \$</div>
    </div>
  '''
      .toJS;

  tbody.innerHTML = rows.toString().toJS;
}

void switchTab(String tabName) {
  activeTab = tabName;
  final tabs = ['doctors', 'patients', 'appointments', 'accounting'];
  for (final t in tabs) {
    final section = el('tab-$t');
    if (section != null) {
      section.style.display = (t == tabName) ? 'block' : 'none';
    }
  }

  final navButtons = web.document.querySelectorAll('.nav-btn');
  for (var i = 0; i < navButtons.length; i++) {
    final btn = navButtons.item(i) as web.HTMLElement;
    final btnTab = btn.getAttribute('data-tab') ?? '';
    if (btnTab == tabName) {
      btn.classList.add('active');
    } else {
      btn.classList.remove('active');
    }
  }
}

void setupLoginAndNavigation() {
  el('login-btn')?.addEventListener(
    'click',
    ((web.Event _) {
      final user = inputEl('login-user')?.value.trim() ?? '';
      final pass = inputEl('login-pass')?.value.trim() ?? '';
      final err = el('login-error');

      if (user == 'mohammad' && pass == '0000') {
        err?.style.display = 'none';
        el('login-screen')?.style.display = 'none';
        el('app-screen')?.style.display = 'block';
        renderAll();
        showToast('أهلاً بك في مشفى الحياة');
      } else if (err != null) {
        err.textContent =
            'اسم المستخدم أو كلمة المرور غير صحيحة (استخدم admin / 1234)';
        err.style.display = 'block';
      }
    }).toJS,
  );

  el('logout-btn')?.addEventListener(
    'click',
    ((web.Event _) {
      el('app-screen')?.style.display = 'none';
      el('login-screen')?.style.display = 'flex';
    }).toJS,
  );

  final navButtons = web.document.querySelectorAll('.nav-btn');
  for (var i = 0; i < navButtons.length; i++) {
    final btn = navButtons.item(i) as web.HTMLElement;
    final t = btn.getAttribute('data-tab') ?? 'doctors';
    btn.addEventListener(
      'click',
      ((web.Event _) {
        switchTab(t);
      }).toJS,
    );
  }

  el('save-doc-btn')?.addEventListener(
    'click',
    ((web.Event _) {
      saveDoctor();
    }).toJS,
  );
  el('cancel-doc-btn')?.addEventListener(
    'click',
    ((web.Event _) {
      resetDoctorForm();
    }).toJS,
  );

  selectEl('clinic-filter')?.addEventListener(
    'change',
    ((web.Event _) {
      selectedClinicFilter = selectEl('clinic-filter')?.value ?? 'ALL';
      renderDoctors();
    }).toJS,
  );

  el('save-pat-btn')?.addEventListener(
    'click',
    ((web.Event _) {
      savePatient();
    }).toJS,
  );
  el('cancel-pat-btn')?.addEventListener(
    'click',
    ((web.Event _) {
      resetPatientForm();
    }).toJS,
  );

  el('book-appt-btn')?.addEventListener(
    'click',
    ((web.Event _) {
      bookAppointment();
    }).toJS,
  );
}

void main() {
  loadFromLocalStorage();
  setupLoginAndNavigation();
}
