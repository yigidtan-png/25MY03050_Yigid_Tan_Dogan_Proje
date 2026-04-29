import 'package:flutter/material.dart';

// 25MY03050 - Yiğid Tan Doğan
// Android Temel Programlama - Şehir Rehberi (İkon Temalı Versiyon)

void main() {
  runApp(SehirRehberiApp());
}

class SehirRehberiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Türkiye Şehir Rehberi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: AnaSayfa(),
    );
  }
}

class AnaSayfa extends StatelessWidget {
  // 5 Şehir ve Kapsamlı Detaylar
  final List<Map<String, dynamic>> sehirler = [
    {
      'ad': 'İstanbul',
      'ozet': 'Dünyanın kalbi, tarihin merkezi.',
      'ikon': Icons.fort,
      'gezilecekYerler': [
        {'isim': 'Ayasofya Camii', 'bilgi': 'Dünyanın en önemli mimari yapılarından biridir.'},
        {'isim': 'Galata Kulesi', 'bilgi': 'İstanbulu 360 derece izleyebileceğiniz tarihi kule.'}
      ],
      'yemek': 'Boğazda Balık Ekmek, Ortaköy Kumpiri'
    },
    {
      'ad': 'Ankara',
      'ozet': 'Cumhuriyetimizin kalbi ve başkentimiz.',
      'ikon': Icons.account_balance,
      'gezilecekYerler': [
        {'isim': 'Anıtkabir', 'bilgi': 'Atatürk\'ün ebedi istirahatgahıdır.'},
        {'isim': 'Eski Meclis', 'bilgi': 'Cumhuriyet tarihimizin ilk meclis binası.'}
      ],
      'yemek': 'Ankara Tava, Beypazarı Kurusu'
    },
    {
      'ad': 'İzmir',
      'ozet': 'Egenin incisi, özgürlükler şehri.',
      'ikon': Icons.wb_sunny,
      'gezilecekYerler': [
        {'isim': 'Saat Kulesi', 'bilgi': 'Konak meydanının sembolü.'},
        {'isim': 'Efes Antik Kenti', 'bilgi': 'Dünya mirası listesinde yer alan Roma kenti.'}
      ],
      'yemek': 'İzmir Boyozu, Kumru'
    },
    {
      'ad': 'Bursa',
      'ozet': 'Osmanlının ilk başkenti, yeşil şehir.',
      'ikon': Icons.park,
      'gezilecekYerler': [
        {'isim': 'Ulu Cami', 'bilgi': 'Muazzam hat sanatıyla süslü tarihi cami.'},
        {'isim': 'Uludağ', 'bilgi': 'Türkiyenin en popüler kayak merkezi.'}
      ],
      'yemek': 'İskender Kebap, Kestane Şekeri'
    },
    {
      'ad': 'Antalya',
      'ozet': 'Turizmin başkenti, tatil cenneti.',
      'ikon': Icons.beach_access,
      'gezilecekYerler': [
        {'isim': 'Düden Şelalesi', 'bilgi': 'Denize dökülen muazzam bir doğa harikası.'},
        {'isim': 'Kaleiçi', 'bilgi': 'Antalyanın tarihi dokusunu koruyan eski yerleşim yeri.'}
      ],
      'yemek': 'Antalya Piyazı, Yanık Dondurma'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Yiğid Tan Doğan - Şehir Rehberi'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: sehirler.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 4,
            child: ListTile(
              leading: Icon(sehirler[index]['ikon'], size: 40, color: Colors.blueGrey),
              title: Text(sehirler[index]['ad'], style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(sehirler[index]['ozet']),
              trailing: Icon(Icons.chevron_right),
              onTap: () {
                // Sayfa Geçişi (Navigator)
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DetaySayfasi(sehir: sehirler[index])),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class DetaySayfasi extends StatelessWidget {
  final Map<String, dynamic> sehir;
  DetaySayfasi({required this.sehir});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(sehir['ad'])),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Şehir İkonu ve Başlık
              Row(
                children: [
                  Icon(sehir['ikon'], size: 60, color: Colors.blueGrey),
                  SizedBox(width: 20),
                  Expanded(child: Text(sehir['ozet'], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                ],
              ),
              Divider(height: 40),
              
              Text("🏛️ Gezilecek Yerler", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
              SizedBox(height: 10),
              
              // Gezilecek yerler listesi (ListView kullanımı)
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: sehir['gezilecekYerler'].length,
                itemBuilder: (context, i) {
                  return Card(
                    child: ListTile(
                      title: Text(sehir['gezilecekYerler'][i]['isim']),
                      trailing: Icon(Icons.info_outline),
                      onTap: () {
                        // Bilgi kutusu (Dialog)
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(sehir['gezilecekYerler'][i]['isim']),
                            content: Text(sehir['gezilecekYerler'][i]['bilgi']),
                            actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text("Kapat"))],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
              
              SizedBox(height: 20),
              Text("🍽️ Neyi Meşhur?", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.orange)),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(sehir['yemek'], style: TextStyle(fontSize: 18)),
              ),
              
              SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Geri Dön"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey, foregroundColor: Colors.white),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}