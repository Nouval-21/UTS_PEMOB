import 'package:flutter/material.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({Key? key}) : super(key: key);

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final List<Map<String, String>> _contacts = [
    {
      'name': 'Ahmad Fadhil',
      'phone': '+62 812-3456-7890',
      'email': 'ahmad.fadhil@example.com',
      'status': 'online',
    },
    {
      'name': 'Siti Nurhaliza',
      'phone': '+62 813-4567-8901',
      'email': 'siti.nurhaliza@example.com',
      'status': 'offline',
    },
    {
      'name': 'Budi Santoso',
      'phone': '+62 814-5678-9012',
      'email': 'budi.santoso@example.com',
      'status': 'online',
    },
    {
      'name': 'Dewi Lestari',
      'phone': '+62 815-6789-0123',
      'email': 'dewi.lestari@example.com',
      'status': 'offline',
    },
    {
      'name': 'Eko Prasetyo',
      'phone': '+62 816-7890-1234',
      'email': 'eko.prasetyo@example.com',
      'status': 'online',
    },
    {
      'name': 'Fitri Handayani',
      'phone': '+62 817-8901-2345',
      'email': 'fitri.handayani@example.com',
      'status': 'offline',
    },
    {
      'name': 'Gilang Ramadhan',
      'phone': '+62 818-9012-3456',
      'email': 'gilang.ramadhan@example.com',
      'status': 'online',
    },
    {
      'name': 'Hani Safitri',
      'phone': '+62 819-0123-4567',
      'email': 'hani.safitri@example.com',
      'status': 'offline',
    },
    {
      'name': 'Irfan Hakim',
      'phone': '+62 820-1234-5678',
      'email': 'irfan.hakim@example.com',
      'status': 'online',
    },
    {
      'name': 'Jasmine Putri',
      'phone': '+62 821-2345-6789',
      'email': 'jasmine.putri@example.com',
      'status': 'offline',
    },
    {
      'name': 'Kirana Larasati',
      'phone': '+62 822-3456-7890',
      'email': 'kirana.larasati@example.com',
      'status': 'online',
    },
    {
      'name': 'Lukman Wijaya',
      'phone': '+62 823-4567-8901',
      'email': 'lukman.wijaya@example.com',
      'status': 'offline',
    },
    {
      'name': 'Maya Sari',
      'phone': '+62 824-5678-9012',
      'email': 'maya.sari@example.com',
      'status': 'online',
    },
    {
      'name': 'Nanda Pratama',
      'phone': '+62 825-6789-0123',
      'email': 'nanda.pratama@example.com',
      'status': 'offline',
    },
    {
      'name': 'Olivia Kusuma',
      'phone': '+62 826-7890-1234',
      'email': 'olivia.kusuma@example.com',
      'status': 'online',
    },
  ];

  List<Map<String, String>> _filteredContacts = [];

  @override
  void initState() {
    super.initState();
    _filteredContacts = _contacts;
  }

  void _filterContacts(String query) {
    setState(() {
      _filteredContacts = _contacts
          .where((contact) =>
      contact['name']!.toLowerCase().contains(query.toLowerCase()) ||
          contact['phone']!.contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kontak'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: _filterContacts,
              decoration: InputDecoration(
                hintText: 'Cari kontak...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.people, size: 20),
                const SizedBox(width: 8),
                Text(
                  '${_filteredContacts.length} Kontak',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredContacts.length,
              itemBuilder: (context, index) {
                final contact = _filteredContacts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: ListTile(
                    leading: Stack(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.blue,
                          child: Text(
                            contact['name']![0].toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: contact['status'] == 'online'
                                  ? Colors.green
                                  : Colors.grey,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    title: Text(
                      contact['name']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(contact['phone']!),
                        Text(
                          contact['email']!,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                    trailing: PopupMenuButton(
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'call',
                          child: Row(
                            children: [
                              Icon(Icons.phone),
                              SizedBox(width: 10),
                              Text('Panggil'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'message',
                          child: Row(
                            children: [
                              Icon(Icons.message),
                              SizedBox(width: 10),
                              Text('Kirim Pesan'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'email',
                          child: Row(
                            children: [
                              Icon(Icons.email),
                              SizedBox(width: 10),
                              Text('Kirim Email'),
                            ],
                          ),
                        ),
                      ],
                      onSelected: (value) {
                        _showActionDialog(context, contact, value.toString());
                      },
                    ),
                    onTap: () => _showContactDetail(context, contact),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showContactDetail(BuildContext context, Map<String, String> contact) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(contact['name']!),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.phone, size: 20),
                const SizedBox(width: 10),
                Text(contact['phone']!),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.email, size: 20),
                const SizedBox(width: 10),
                Expanded(child: Text(contact['email']!)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.circle, size: 12),
                const SizedBox(width: 10),
                Text(
                  contact['status'] == 'online' ? 'Online' : 'Offline',
                  style: TextStyle(
                    color: contact['status'] == 'online'
                        ? Colors.green
                        : Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showActionDialog(
      BuildContext context, Map<String, String> contact, String action) {
    String message = '';
    IconData icon = Icons.info;

    switch (action) {
      case 'call':
        message = 'Memanggil ${contact['name']}...';
        icon = Icons.phone;
        break;
      case 'message':
        message = 'Mengirim pesan ke ${contact['name']}...';
        icon = Icons.message;
        break;
      case 'email':
        message = 'Mengirim email ke ${contact['email']}...';
        icon = Icons.email;
        break;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 10),
            Text(message),
          ],
        ),
      ),
    );
  }
}