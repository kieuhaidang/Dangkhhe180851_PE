import 'package:flutter/material.dart';

import '../utils/validators.dart';
import 'avatar_image.dart';

class UserFormFields extends StatelessWidget {
  const UserFormFields({
    super.key,
    required this.formKey,
    required this.fullNameController,
    required this.emailController,
    required this.avatarController,
    required this.isEditing,
    required this.onSubmit,
    required this.onCancel,
    required this.onPickAvatar,
    this.fullNameFocusNode,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController avatarController;
  final bool isEditing;
  final VoidCallback onSubmit;
  final VoidCallback onCancel;
  final VoidCallback onPickAvatar;
  final FocusNode? fullNameFocusNode;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: <Widget>[
          TextFormField(
            key: const Key('input_fullname'),
            controller: fullNameController,
            focusNode: fullNameFocusNode,
            decoration: const InputDecoration(
              labelText: 'Họ và tên',
              hintText: 'Nhập họ và tên',
              border: OutlineInputBorder(),
            ),
            validator: Validators.validateFullName,
          ),
          const SizedBox(height: 8),
          TextFormField(
            key: const Key('input_email'),
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email',
              hintText: 'example@gmail.com',
              border: OutlineInputBorder(),
            ),
            validator: Validators.validateEmail,
          ),
          const SizedBox(height: 8),
          TextFormField(
            key: const Key('input_avatar'),
            controller: avatarController,
            readOnly: true,
            onTap: onPickAvatar,
            decoration: InputDecoration(
              labelText: 'Avatar',
              hintText: defaultAvatarPath,
              border: const OutlineInputBorder(),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(6),
                child: AvatarImage(avatar: avatarController.text, radius: 14),
              ),
              suffixIcon: const Icon(Icons.image_outlined),
            ),
            validator: Validators.validateAvatar,
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: ElevatedButton(
                  key: const Key('btn_add_user'),
                  onPressed: onSubmit,
                  child: Text(isEditing ? 'UPDATE USER' : 'ADD USER'),
                ),
              ),
              if (isEditing) ...<Widget>[
                const SizedBox(width: 8),
                OutlinedButton(
                  key: const Key('btn_cancel_edit'),
                  onPressed: onCancel,
                  child: const Text('CANCEL'),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
