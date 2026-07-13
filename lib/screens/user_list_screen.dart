import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user.dart';
import '../viewmodels/user_view_model.dart';
import '../widgets/avatar_picker.dart';
import '../widgets/user_form_fields.dart';
import '../widgets/user_list_item.dart';
import 'user_detail_screen.dart';

/// Chiều rộng tối thiểu để coi thiết bị là tablet (dùng cho responsive).
const double _tabletBreakpoint = 600;

class UserListScreen extends ConsumerStatefulWidget {
  const UserListScreen({super.key});

  @override
  ConsumerState<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends ConsumerState<UserListScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _avatarController = TextEditingController();
  final _fullNameFocusNode = FocusNode();

  UserModel? _editingUser;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _avatarController.dispose();
    _fullNameFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(userViewModelProvider);

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Manager'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: <Widget>[
          IconButton(
            key: const Key('btn_quick_add'),
            icon: const Icon(Icons.add),
            tooltip: 'Thêm người dùng',
            onPressed: () => _fullNameFocusNode.requestFocus(),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isLandscape = constraints.maxWidth >= constraints.maxHeight;
            final isWide = constraints.maxWidth >= _tabletBreakpoint;
            final crossAxisCount = (isLandscape || isWide) ? 2 : 1;
            final showSideForm = isLandscape;

            final form = _buildForm();
            final list = _buildUserList(
              users: state.items,
              crossAxisCount: crossAxisCount,
            );

            if (showSideForm) {
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SizedBox(
                      width: 320,
                      child: SingleChildScrollView(child: form),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: list),
                  ],
                ),
              );
            }

            return Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: <Widget>[
                  form,
                  const SizedBox(height: 12),
                  Expanded(child: list),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildForm() {
    return UserFormFields(
      formKey: _formKey,
      fullNameController: _fullNameController,
      emailController: _emailController,
      avatarController: _avatarController,
      isEditing: _editingUser != null,
      onSubmit: _handleSubmit,
      onCancel: _cancelEdit,
      onPickAvatar: _pickAvatar,
      fullNameFocusNode: _fullNameFocusNode,
    );
  }

  Widget _buildUserList({
    required List<UserModel> users,
    required int crossAxisCount,
  }) {
    // Lưu ý: kể cả users rỗng vẫn phải render widget Key('user_list').
    // Không thay bằng Center/Text riêng, vì testcase kiểm tra list rỗng không crash.
    return GridView.builder(
      key: const Key('user_list'),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisExtent: 104,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        return UserListItem(
          user: user,
          onTap: () => _openDetail(user),
          onEdit: () => _startEdit(user),
          onDelete: () => _confirmDelete(user),
        );
      },
    );
  }

  Future<void> _pickAvatar() async {
    final selected = await showAvatarPicker(
      context,
      selected: _avatarController.text,
    );
    if (selected != null) {
      setState(() {
        _avatarController.text = selected;
      });
      _formKey.currentState?.validate();
    }
  }

  Future<void> _handleSubmit() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      if (_editingUser != null) {
        _fullNameController.clear();
        _avatarController.clear();
        setState(() {});
      }
      return;
    }

    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final avatar = _avatarController.text.trim();
    final notifier = ref.read(userViewModelProvider.notifier);

    if (_editingUser == null) {
      await notifier.addUser(fullName: fullName, email: email, avatar: avatar);
    } else {
      await notifier.updateUser(
        _editingUser!.copyWith(
          fullName: fullName,
          email: email,
          avatar: avatar,
        ),
      );
    }

    setState(() {
      _editingUser = null;
    });
    _formKey.currentState?.reset();
    _fullNameController.clear();
    _emailController.clear();
    _avatarController.clear();
  }

  void _startEdit(UserModel user) {
    setState(() {
      _editingUser = user;
      _fullNameController.text = user.fullName;
      _emailController.text = user.email;
      _avatarController.text = user.avatar;
    });
  }

  void _cancelEdit() {
    setState(() {
      _editingUser = null;
    });
    _formKey.currentState?.reset();
    _fullNameController.clear();
    _emailController.clear();
    _avatarController.clear();
  }

  Future<void> _confirmDelete(UserModel user) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        key: const Key('delete_confirm_dialog'),
        title: const Text('Xác nhận xoá'),
        content: Text('Bạn có chắc muốn xoá "${user.fullName}"?'),
        actions: <Widget>[
          TextButton(
            key: const Key('btn_cancel_delete'),
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Huỷ'),
          ),
          TextButton(
            key: const Key('btn_confirm_delete'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Xoá'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(userViewModelProvider.notifier).deleteUser(user.id);
      if (_editingUser?.id == user.id) {
        _cancelEdit();
      }
    }
  }

  void _openDetail(UserModel user) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => UserDetailScreen(user: user),
      ),
    );
  }
}
