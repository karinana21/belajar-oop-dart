class NotificationService {
  void send(String msg) => print("Mengirim notifikasi dasar: $msg");
}

class PushNotification extends NotificationService {
  @override // Menimpa method milik parent
  void send(String msg) => print("[FCM Push Notif] Muncul di layar: $msg");
}

class EmailNotification extends NotificationService {
  @override // Menimpa method milik parent
  void send(String msg) => print("[Email] Terkirim ke kotak masuk: $msg");
}

void main() {
  // Polimorfisme: Tipe deklarasi Parent, tapi instance Child
  NotificationService notif1 = PushNotification();
  NotificationService notif2 = EmailNotification();

  notif1.send("Ada pesan baru!");
  notif2.send("Laporan bulanna Anda.");
}