import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'models/photo.dart';
import 'services/photo_service.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_info.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final configString = await rootBundle.loadString('env.json');
  final config = jsonDecode(configString);

  await Supabase.initialize(
    url: config[' https://gphobbxzvvuehqaskpaa.supabase.co'],
    publishableKey: config['sb_publishable_P7iuJ1FjoiJGRAhWLic4MQ_wEeHUg08'],
  );

  runApp(const GaleriFotoApp());
}

class GaleriFotoApp extends StatelessWidget {
  const GaleriFotoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppInfo.appTitle,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PhotoService _photoService = PhotoService();
  final ImagePicker _picker = ImagePicker();

  final TextEditingController _titleController =
  TextEditingController();

  final TextEditingController _descriptionController =
  TextEditingController();

  List<Photo> _photos = [];
  XFile? _selectedImage;

  bool _isLoading = false;
  bool _isSaving = false;
  String? _error;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _loadPhotos() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final result = await _photoService.getPhotos();

      if (!mounted) return;

      setState(() {
        _photos = result;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _pickImage() async {
    final image = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null && mounted) {
      setState(() {
        _selectedImage = image;
      });
    }
  }

  Future<void> _savePhoto() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul harus diisi')),
      );
      return;
    }

    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih gambar terlebih dahulu')),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      await _photoService.createPhoto(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        image: _selectedImage!,
      );

      if (!mounted) return;

      _titleController.clear();
      _descriptionController.clear();

      setState(() {
        _selectedImage = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Foto berhasil ditambahkan!'),
        ),
      );

      await _loadPhotos();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menambahkan foto: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengujian Galeri Foto'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Pengujian Create Photo',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul Foto',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Deskripsi Foto',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.image),
              label: const Text('Pilih Gambar'),
            ),

            Text(
              _selectedImage?.name ?? 'Belum ada gambar dipilih',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: _isSaving ? null : _savePhoto,
              child: Text(
                _isSaving ? 'Menyimpan...' : 'Simpan Foto',
              ),
            ),

            const Divider(height: 32),

            ElevatedButton(
              onPressed: _isLoading ? null : _loadPhotos,
              child: const Text('Uji Get Photos'),
            ),

            const SizedBox(height: 12),

            if (_isLoading)
              const Center(child: CircularProgressIndicator()),

            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: Colors.red),
              ),

            if (!_isLoading && _error == null && _photos.isEmpty)
              const Text(
                'Belum ada data foto.',
                textAlign: TextAlign.center,
              ),

            ..._photos.map(
                  (photo) => ListTile(
                leading: Image.network(
                  photo.imageUrl,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.broken_image);
                  },
                ),
                title: Text(photo.title),
                subtitle: Text(
                  photo.description ?? 'Tidak ada deskripsi',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
