import 'dart:convert';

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
    this.photo = '',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'specialty': specialty,
        'salary': salary,
        'fee': fee,
        'photo': photo,
      };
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
    this.condition = '',
    this.photo = '',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'age': age,
        'doctorId': doctorId,
        'condition': condition,
        'photo': photo,
      };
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
}

class AlHayatHospitalSystem {
  static const String adminUser = 'mohammad';
  static const String adminPass = '0000';

  final List<Doctor> doctors = [
    Doctor(
      id: 'd1',
      name: 'د. سامر الخطيب',
      specialty: 'عيادة العظمية',
      salary: 2500,
      fee: 50,
    ),
    Doctor(
      id: 'd2',
      name: 'د. ريم الحسن',
      specialty: 'عيادة القلبية',
      salary: 2800,
      fee: 60,
    ),
    Doctor(
      id: 'd3',
      name: 'د. مازن النجار',
      specialty: 'عيادة الأطفال',
      salary: 2200,
      fee: 40,
    ),
  ];

  final List<Patient> patients = [
    Patient(
      id: 'p1',
      name: 'ليلى منصور',
      age: 32,
      doctorId: 'd1',
      condition: 'ألم في الركبة',
    ),
    Patient(
      id: 'p2',
      name: 'أحمد درويش',
      age: 45,
      doctorId: 'd2',
      condition: 'متابعة ضغط الدم',
    ),
  ];

  final List<Appointment> appointments = [];

  bool login(String username, String password) {
    return username.trim() == adminUser && password.trim() == adminPass;
  }

  int countPatientsForDoctor(String doctorId) {
    return patients.where((p) => p.doctorId == doctorId).length;
  }

  double totalConsultations() {
    double total = 0;
    for (final doc in doctors) {
      total += countPatientsForDoctor(doc.id) * doc.fee;
    }
    return total;
  }

  double totalSalaries() {
    double total = 0;
    for (final doc in doctors) {
      total += doc.salary;
    }
    return total;
  }

  double netProfit() {
    return totalConsultations() - totalSalaries();
  }

  String exportStateAsJson() {
    return jsonEncode({
      'doctors': doctors.map((d) => d.toJson()).toList(),
      'patients': patients.map((p) => p.toJson()).toList(),
      'appointments': appointments.map((a) => a.toJson()).toList(),
      'totalConsultations': totalConsultations(),
      'totalSalaries': totalSalaries(),
      'netProfit': netProfit(),
    });
  }
}

void main() {
  final hospital = AlHayatHospitalSystem();
  if (hospital.login('mohammad', '0000')) {
    print(hospital.exportStateAsJson());
  }
}
