import 'package:flutter/material.dart';

import 'avatar_image.dart';

/// Danh sách avatar mẫu có sẵn trong template (assets/).
/// Thêm ảnh mới: bỏ file vào assets/, khai báo trong pubspec.yaml
/// rồi thêm đường dẫn vào danh sách này.
const List<String> templateAvatars = <String>[
  defaultAvatarPath,
];

Future<String?> showAvatarPicker(
  BuildContext context, {
  String? selected,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => AvatarPickerDialog(selected: selected),
  );
}

class AvatarPickerDialog extends StatelessWidget {
  const AvatarPickerDialog({super.key, this.selected});

  final String? selected;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      key: const Key('avatar_picker_dialog'),
      title: const Text('Chọn ảnh đại diện'),
      content: SizedBox(
        width: double.maxFinite,
        child: GridView.builder(
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: templateAvatars.length,
          itemBuilder: (context, index) {
            final path = templateAvatars[index];
            final isSelected = path == selected;
            return InkWell(
              key: Key('avatar_option_$index'),
              borderRadius: BorderRadius.circular(100),
              onTap: () => Navigator.of(context).pop(path),
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  AvatarImage(avatar: path, radius: 32),
                  if (isSelected)
                    const Positioned(
                      right: -2,
                      bottom: -2,
                      child: CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 18,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
      actions: <Widget>[
        TextButton(
          key: const Key('btn_close_avatar_picker'),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Đóng'),
        ),
      ],
    );
  }
}
