import 'package:flutter/material.dart';

import '../models/user.dart';
import 'avatar_image.dart';

class UserListItem extends StatelessWidget {
  const UserListItem({
    super.key,
    required this.user,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final UserModel user;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: Key('user_item_${user.id}'),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: <Widget>[
              AvatarImage(
                key: Key('user_item_avatar_${user.id}'),
                avatar: user.avatar,
                radius: 22,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      user.fullName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      user.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                key: Key('user_item_edit_${user.id}'),
                icon: const Icon(Icons.edit),
                onPressed: onEdit,
                visualDensity: VisualDensity.compact,
                tooltip: 'Sửa',
              ),
              IconButton(
                key: Key('user_item_delete_${user.id}'),
                icon: const Icon(Icons.delete),
                onPressed: onDelete,
                visualDensity: VisualDensity.compact,
                tooltip: 'Xoá',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
