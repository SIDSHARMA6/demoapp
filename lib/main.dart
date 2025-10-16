import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'whatsapp_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyBKuNOCce7zB3OKS5AbX4e2m7LqcU6GEms',
      appId: '1:722955308887:android:62fdb7137f4c4c86c23812',
      messagingSenderId: '722955308887',
      projectId: 'fir-b22d8',
      storageBucket: 'fir-b22d8.firebasestorage.app',
    ),
  );
  runApp(const WhatsAppApp());
}

class WhatsAppApp extends StatelessWidget {
  const WhatsAppApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp Template Sender',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: const ChatScreen(),
    );
  }
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool _isLoading = false;
  String _selectedTemplate = 'hello_world';

  final String phoneNumberId = '857815490746141';
  final String accessToken =
      'EAAPteAlTBC8BPg48mVgbNQZAf6grXLtVqdRZCjN6iGd6ywPNap7wZCt3XVYfeIxVl9LlX18t6k2az2OWWzCDmTa4RjCuBjeofrkJNUQXMrFMolmDKbpf1ZBX5pOhRD6NoZCe3ypreJ87FBDo9CgsRsbRwj52WEZCedZCIB9zjOCd6LZCe1pgO3xJB4f1sUJQpgZDZD';

  // Get approved templates from config
  Map<String, Map<String, dynamic>> get approvedTemplates {
    return Map.fromEntries(
      WhatsAppConfig.templates.entries
          .where((entry) => entry.value['status'] == 'APPROVED'),
    );
  }

  String formatPhoneNumber(String phone) {
    return WhatsAppConfig.formatPhoneNumber(phone);
  }

  Future<void> sendTemplateMessage() async {
    if (_phoneController.text.isEmpty) {
      showMessage('Please enter phone number', Colors.red);
      return;
    }

    setState(() => _isLoading = true);

    final formattedNumber = formatPhoneNumber(_phoneController.text);

    try {
      final response = await http.post(
        Uri.parse('https://graph.facebook.com/v22.0/$phoneNumberId/messages'),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "messaging_product": "whatsapp",
          "to": formattedNumber,
          "type": "template",
          "template": {
            "name": _selectedTemplate,
            "language": {"code": "en_US"}
          }
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        showMessage(
            '✅ Template sent successfully!\nCheck WhatsApp in 1-2 minutes',
            Colors.green);

        // Save to Firestore
        await FirebaseFirestore.instance.collection('messages').add({
          'to': formattedNumber,
          'template': _selectedTemplate,
          'messageId': responseData['messages']?[0]?['id'],
          'timestamp': FieldValue.serverTimestamp(),
          'status': 'sent',
        });
      } else {
        final errorData = jsonDecode(response.body);
        String errorMsg = errorData['error']?['message'] ?? 'Unknown error';
        showMessage('❌ Failed to send:\n$errorMsg', Colors.red);
      }
    } catch (e) {
      showMessage('❌ Error: $e', Colors.red);
    }

    setState(() => _isLoading = false);
  }

  void showMessage(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WhatsApp Template Sender'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Business Info Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.business, color: Colors.green[700]),
                      const SizedBox(width: 8),
                      Text(
                        WhatsAppConfig.businessName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green[700],
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '🌐 ${WhatsAppConfig.businessWebsite}\n'
                    '📧 ${WhatsAppConfig.businessEmail}\n'
                    '🕒 ${WhatsAppConfig.businessHours}',
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // WhatsApp Rules Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info, color: Colors.blue[700]),
                      const SizedBox(width: 8),
                      Text(
                        'WhatsApp Business Rules',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '• Only pre-approved templates can be sent\n'
                    '• Custom messages require user to message you first\n'
                    '• Templates may take 1-2 minutes to deliver\n'
                    '• Auto-replies work when users message you',
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Auto-Reply Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.smart_toy, color: Colors.orange[700]),
                      const SizedBox(width: 8),
                      Text(
                        'Auto-Reply Bot Status',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange[700],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Active & Running',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Webhook: ${WhatsAppConfig.webhookUrl}',
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Phone Number Input
            const Text(
              'Recipient Phone Number',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _phoneController,
              decoration: InputDecoration(
                hintText: 'Enter phone number (e.g., 8930899260)',
                prefixText: '+91 ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                prefixIcon: const Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 24),

            // Template Selection
            const Text(
              'Select Template Message',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            ...approvedTemplates.entries.map((entry) {
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: _selectedTemplate == entry.key
                        ? Colors.green
                        : Colors.grey[300]!,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: RadioListTile<String>(
                  title: Text(entry.value['name']!.toString()),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(entry.value['description']!.toString()),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Preview: ${entry.value['preview']!}',
                          style: const TextStyle(
                            fontStyle: FontStyle.italic,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '✅ ${entry.value['status']}',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.green[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  value: entry.key,
                  groupValue: _selectedTemplate,
                  onChanged: (value) {
                    setState(() {
                      _selectedTemplate = value!;
                    });
                  },
                ),
              );
            }),

            const SizedBox(height: 32),

            // Send Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isLoading ? null : sendTemplateMessage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.send),
                          const SizedBox(width: 8),
                          Text(
                            'Send ${approvedTemplates[_selectedTemplate]!['name']} Template',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 32),

            // Message History
            const Text(
              'Recent Messages',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            SizedBox(
              height: 200,
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('messages')
                    .orderBy('timestamp', descending: true)
                    .limit(5)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.data!.docs.isEmpty) {
                    return const Center(
                      child: Text(
                        'No messages sent yet\nSend your first template message!',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (context, index) {
                      final doc = snapshot.data!.docs[index];
                      final data = doc.data() as Map<String, dynamic>;

                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.check_circle,
                              color: Colors.green),
                          title: Text('To: +${data['to']}'),
                          subtitle: Text('Template: ${data['template']}'),
                          trailing: data['timestamp'] != null
                              ? Text(
                                  (data['timestamp'] as Timestamp)
                                      .toDate()
                                      .toString()
                                      .substring(5, 16),
                                  style: const TextStyle(fontSize: 10),
                                )
                              : null,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
