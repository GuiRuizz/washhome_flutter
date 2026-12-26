import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/domain/entities/user.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/masks.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_text_field.dart';
import '../../../auth/presentation/auth_controller.dart';
import '../widgets/avatar_crop.dart';

class ProfileEditPage extends ConsumerStatefulWidget {
  const ProfileEditPage({super.key});

  @override
  ConsumerState<ProfileEditPage> createState() => _ProfileEditPageState();
}

class _ProfileEditPageState extends ConsumerState<ProfileEditPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  /// Cropped PNG, not saved yet.
  Uint8List? _photo;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authControllerProvider).value;
    _nameController.text = user?.name ?? '';
    _emailController.text = user?.email ?? '';
    _phoneController.text = user?.phone ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  ImageProvider? _avatarFor(User? user) {
    final picked = _photo;
    if (picked != null) return MemoryImage(picked);
    final photo = user?.photoUrl;
    if (photo == null || photo.isEmpty) return null;
    return NetworkImage(ref.read(apiClientProvider).mediaUrl(photo));
  }

  Future<void> _pickPhoto() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 90,
      maxWidth: 1600, // room to zoom in the crop
    );
    final bytes = await image?.readAsBytes();
    if (bytes == null || !mounted) return;
    final cropped = await cropAvatar(context, bytes);
    if (cropped != null && mounted) setState(() => _photo = cropped);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final current = ref.read(authControllerProvider).value;
    if (current == null) return;

    setState(() => _saving = true);
    try {
      final updated = current.copyWith(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
      );
      await ref.read(authControllerProvider.notifier).updateProfile(
            updated,
            photo: _photo == null ? null : XFile.fromData(_photo!, name: 'avatar.png', mimeType: 'image/png'),
          );
      if (!mounted) return;
      WHAppBar.back(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perfil atualizado')),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível salvar o perfil.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).value;
    final avatar = _avatarFor(user);

    return Scaffold(
      appBar: WHAppBar(title: 'Editar perfil'),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 24, 20, 32 + MediaQuery.paddingOf(context).bottom),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 54,
                      backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                      backgroundImage: avatar,
                      child: avatar == null
                          ? Icon(PhosphorIcons.user, size: 48, color: AppColors.primaryOn(context))
                          : null,
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: IconButton.filled(
                        onPressed: _pickPhoto,
                        icon: const Icon(Icons.camera_alt, size: 18),
                        tooltip: 'Trocar foto',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Toque na câmera para escolher uma foto da galeria.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 28),
              WHTextField(
                controller: _nameController,
                label: 'Nome',
                prefixIcon: Icons.person_outline,
                validator: Validators.name,
              ),
              const SizedBox(height: 16),
              WHTextField(
                controller: _emailController,
                label: 'E-mail',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
              ),
              const SizedBox(height: 16),
              WHTextField(
                controller: _phoneController,
                label: 'Telefone',
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                inputFormatters: [Masks.phone],
                validator: Validators.phone,
              ),
              const SizedBox(height: 28),
              WHButton(
                label: 'Salvar alterações',
                loading: _saving,
                onPressed: _saving ? null : _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
