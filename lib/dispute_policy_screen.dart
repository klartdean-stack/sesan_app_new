import 'package:flutter/material.dart';

class DisputePolicyScreen extends StatelessWidget {
  const DisputePolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String t(String km, String en) => Localizations.localeOf(context).languageCode == 'en' ? en : km;
    return Scaffold(
      appBar: AppBar(
        title: Text(t("គោលការណ៍គតិយុត្ត", "Legal policy")),
        backgroundColor: Colors.grey[800],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t("សេចក្តីជូនដំណឹង និងលក្ខខណ្ឌគតិយុត្តនៃការដាក់ពាក្យបណ្ដឹង", "Notice and legal conditions for filing complaints"),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.red,
              ),
            ),
            const Divider(height: 30),
            _buildLegalText(
              t("១. និយមន័យនៃបណ្ដឹងស្របច្បាប់៖", "1. Definition of a valid complaint:"),
              t("ការដាក់ពាក្យបណ្ដឹង (Dispute) អាចធ្វើទៅបានលុះត្រាតែមានភស្តុតាងបញ្ជាក់ច្បាស់លាស់អំពីការរំលោភលើកិច្ចសន្យាទិញ-លក់ ដូចជា៖\n"
                  "• អវត្តមាននៃការផ្តល់ទំនិញ (Non-Delivery): រយៈពេលលើសពី ០3 ថ្ងៃនៃថ្ងៃធ្វើការ គិតចាប់ពីថ្ងៃដែលការបញ្ជាទិញត្រូវបានបញ្ជាក់ជាផ្លូវការ។\n"
                  "• អនុលោមភាពទំនិញ (Product Non-Conformity): ទំនិញដែលទទួលបានមានលក្ខណៈខុសប្លែកទាំងស្រុងពីការពិពណ៌នា ឬមានការខូចខាតជាទម្ងន់។", "A dispute may be filed only when clear evidence demonstrates a breach of the sales agreement, such as:\n• Non-delivery: More than three business days have elapsed since the order was officially confirmed.\n• Product non-conformity: The received product differs substantially from its description or is severely damaged."),
            ),
            _buildLegalText(
              t("២. ការដាក់កម្រិតលើបណ្ដឹងអសុពលភាព៖", "2. Restrictions on invalid complaints:"),
              t("ប្រព័ន្ធនឹងមិនទទួលយក ឬដោះស្រាយរាល់បណ្ដឹងដែលកើតចេញពី៖\n"
                  "• ការផ្លាស់ប្តូរការសម្រេចចិត្តផ្ទាល់ខ្លួន (Change of mind) ដោយគ្មានមូលហេតុបច្ចេកទេស។\n"
                  "• ការពន្យារពេលបន្តិចបន្តួចដែលបង្កឡើងដោយភ្នាក់ងារដឹកជញ្ជូន ឬករណីប្រធានស័ក្តិ (Force Majeure)។", "The system will not accept or resolve complaints arising from:\n• A personal change of mind without a technical reason.\n• Minor delays caused by delivery agents or force majeure."),
            ),
            _buildLegalText(
              t("៣. ផលវិបាកនៃការផ្តល់ព័ត៌មានមិនពិត៖", "3. Consequences of providing false information:"),
              t("រាល់ការដាក់ពាក្យបណ្ដឹងដោយចេតនាទុច្ចរិត ក្នុងគោលបំណងបង្ខូចកេរ្តិ៍ឈ្មោះអ្នកដទៃ ឬការផ្តល់ភស្តុតាងក្លែងក្លាយ គឺជាការរំលោភលើលក្ខខណ្ឌប្រើប្រាស់។ ម្ចាស់កម្មវិធីរក្សាសិទ្ធិក្នុងការបិទគណនី (Block Account) ជាអចិន្ត្រៃយ៍។", "Filing a complaint in bad faith to damage another person's reputation or providing fabricated evidence violates the terms of use. The app owner reserves the right to permanently block the account."),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(t("ខ្ញុំបានអាន និងយល់ព្រម", "I have read and agree")),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildLegalText(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
