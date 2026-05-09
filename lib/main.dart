import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BasvuruFormu(),
    );
  }
}

class BasvuruFormu extends StatefulWidget {
  const BasvuruFormu({super.key});

  @override
  State<BasvuruFormu> createState() => _BasvuruFormuState();
}

class _BasvuruFormuState extends State<BasvuruFormu> {
  // Durum değişkenleri
  bool robotDegilim = false;
  String cvDurumu = "CV Seçilmedi";

  InputDecoration ozelTasarim(String baslik) {
    return InputDecoration(
      labelText: baslik,
      filled: true,
      fillColor: Colors.white.withOpacity(0.5), 
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar'ı arka planla uyumlu hale getirdik
      appBar: AppBar(
        title: const Text("İş Başvuru Formu"),
        backgroundColor: const Color.fromARGB(255, 17, 144, 180),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 17, 144, 180),
              Color.fromARGB(255, 63, 214, 159),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            // Beyaz Kart Tasarımı
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2)
              ],
            ),
            child: Column(
              children: [
                const Text(
                  "Personel Bilgi Formu",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 25),
                
                // Form Elemanları
                TextField(decoration: ozelTasarim("Adınız")),
                const SizedBox(height: 15),
                
                TextField(decoration: ozelTasarim("Soyadınız")),
                const SizedBox(height: 15),

                DropdownButtonFormField(
                  decoration: ozelTasarim("Cinsiyet"),
                  items: const [
                    DropdownMenuItem(value: "K", child: Text("Kadın")),
                    DropdownMenuItem(value: "E", child: Text("Erkek")),
                  ],
                  onChanged: (v) {},
                ),
                const SizedBox(height: 15),

                DropdownButtonFormField(
                  decoration: ozelTasarim("Öğrenim Durumu"),
                  items: const [
                    DropdownMenuItem(value: "L", child: Text("Lise")),
                    DropdownMenuItem(value: "OL", child: Text("Ön Lisans")),
                    DropdownMenuItem(value: "LI", child: Text("Lisans")),
                  ],
                  onChanged: (v) {},
                ),
                const SizedBox(height: 15),

                TextField(
                  decoration: ozelTasarim("Telefon (5XX...)"),
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
                const SizedBox(height: 15),

                TextField(
                  decoration: ozelTasarim("Mesajınız"),
                  maxLines: 3,
                ),
                const SizedBox(height: 15),

                // CV Yükleme Butonu
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => setState(() => cvDurumu = "CV_Yüklendi.pdf"),
                    icon: const Icon(Icons.cloud_upload),
                    label: Text(cvDurumu),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Robot Doğrulaması
                CheckboxListTile(
                  title: const Text("Ben robot değilim"),
                  value: robotDegilim,
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (v) => setState(() => robotDegilim = v!),
                ),
                const SizedBox(height: 20),

                // Gönder Butonu
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 17, 144, 180),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text("BAŞVURUYU GÖNDER", style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}