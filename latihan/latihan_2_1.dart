// 1. PUBLIC CLASS
class SwitchWidget {
  final String label;

  SwitchWidget({required this.label});

  _SwitchState createState() => _SwitchState();
}

// 2. PRIVATE CLASS
class _SwitchState {
  bool _isOn = false;

  void toggle() {
    _isOn = !_isOn;
    print("Logika State: Switch ditekan!");
  }

  void build(SwitchWidget widget) {
    print("Merender UI: ${widget.label} saat ini [${_isOn ? "Menyala" : "Mati"}]");
  }
}

void main() {
  var mySwitch = SwitchWidget(label: "Tombol Switch");

  var state = mySwitch.createState();

  state.build(mySwitch); // Awal (Mati)

  state.toggle();        // Toggle pertama
  state.build(mySwitch); // Menyala

  state.toggle();        // Toggle kedua
  state.build(mySwitch); // Mati
}