import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../utils/format.dart';

/// Estado en memoria de la aplicación. Los datos de ejemplo se pierden al
/// cerrar la app; más adelante se puede reemplazar por una base de datos.
class AppState extends ChangeNotifier {
  AppState() {
    _seed();
  }

  int _counter = 0;
  String _id() => 'id${_counter++}';
  String newId() => _id();

  final List<Patient> patients = [];
  final List<Appointment> appointments = [];
  final List<Payment> payments = [];
  final List<Expense> expenses = [];

  Patient? patientById(String id) {
    for (final p in patients) {
      if (p.id == id) return p;
    }
    return null;
  }

  String patientName(String id) => patientById(id)?.nombre ?? 'Consultante';

  Patient addPatient({
    required String nombre,
    required String contacto,
    required String estatus,
    required bool terms,
  }) {
    final p = Patient(
      id: _id(),
      nombre: nombre,
      contacto: contacto,
      estatus: estatus,
      termsDelivered: terms,
    );
    patients.add(p);
    notifyListeners();
    return p;
  }

  void updatePatient() => notifyListeners();

  int nextSessionNumber(String patientId) =>
      (patientById(patientId)?.sessions.length ?? 0) + 1;

  void addSession(String patientId, SessionRecord s) {
    patientById(patientId)?.sessions.add(s);
    notifyListeners();
  }

  void addAppointment(Appointment a) {
    appointments.add(a);
    notifyListeners();
  }

  void removeAppointment(String id) {
    appointments.removeWhere((a) => a.id == id);
    notifyListeners();
  }

  void addPayment(Payment p) {
    payments.add(p);
    notifyListeners();
  }

  void addExpense(Expense e) {
    expenses.add(e);
    notifyListeners();
  }

  void _seed() {
    final now = DateTime.now();
    final today = dateOnly(now);
    final monday = weekStart(now);

    final a = Patient(id: _id(), nombre: 'Consultante A', contacto: 'ejemplo@correo.com', estatus: 'Activo', termsDelivered: true);
    final b = Patient(id: _id(), nombre: 'Consultante B', contacto: '000 000 0000', estatus: 'Activo', termsDelivered: true);
    final c = Patient(id: _id(), nombre: 'Consultante C', contacto: '', estatus: 'En pausa');
    patients.addAll([a, b, c]);

    a.motivo = 'Ejemplo de motivo de consulta (versión breve).';
    a.objetivos = 'Ejemplo de objetivo del proceso.';
    a.sessions.add(SessionRecord(
      id: _id(),
      number: 1,
      date: today.subtract(const Duration(days: 7)),
      modalidad: Modalidad.presencial,
      sesion: 'Ejemplo de lo trabajado en la sesión.',
      formulacion: 'Ejemplo de hipótesis o patrón observado.',
      palabraClave: 'Ejemplo',
      seguimiento: 'Retomar el tema pendiente.',
      proxima: today,
    ));

    appointments.addAll([
      Appointment(id: _id(), patientId: a.id, start: DateTime(monday.year, monday.month, monday.day, 9), modalidad: Modalidad.presencial),
      Appointment(id: _id(), patientId: b.id, start: DateTime(monday.year, monday.month, monday.day + 2, 10), modalidad: Modalidad.enLinea),
      Appointment(id: _id(), patientId: a.id, start: DateTime(monday.year, monday.month, monday.day + 4, 11), modalidad: Modalidad.presencial),
    ]);

    payments.addAll([
      Payment(id: _id(), patientId: a.id, date: today.subtract(const Duration(days: 3)), amount: 600, metodo: MetodoPago.efectivo),
      Payment(id: _id(), patientId: b.id, date: today.subtract(const Duration(days: 1)), amount: 600, metodo: MetodoPago.transferencia),
    ]);

    expenses.add(Expense(id: _id(), concepto: 'Material de papelería', date: today.subtract(const Duration(days: 2)), amount: 250, categoria: 'Materiales'));
  }
}

final AppState appState = AppState();