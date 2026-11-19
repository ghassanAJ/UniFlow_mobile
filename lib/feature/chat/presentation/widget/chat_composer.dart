import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uniflow/core/color/app_colors.dart';
import 'package:uniflow/core/style/app_text_styles.dart';
// import 'package:uniflow/core/text_style/app_text_styles.dart';

import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';

/// شريط الإدخال: [+] [ Ask tutor about this lecture...  🎤 ] [➤]
/// - بدون setState: الزر بيتغيّر عبر ValueListenableBuilder (نص فاضي؟) + BlocSelector (عم يبث؟).
/// - أثناء البث الزر بيتحول لـ Stop.
class ChatComposer extends StatefulWidget {
  const ChatComposer({
    super.key,
    this.hint = 'Ask tutor about this lecture...',
    this.onAttach,
    this.onMic,
  });

  final String hint;
  final VoidCallback? onAttach;
  final VoidCallback? onMic;

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    final cubit = context.read<ChatCubit>();
    if (cubit.state.isStreaming) return;
    cubit.send(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backgroundWhiteWidget,
        border: Border(top: BorderSide(color: AppColors.borderBrand)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 10.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _RoundButton(
                icon: Icons.add_rounded,
                background: AppColors.ligthGray,
                color: AppColors.textBlack,
                onTap: widget.onAttach,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(left: 14.w, right: 4.w),
                  decoration: BoxDecoration(
                    color: AppColors.ligthGray,
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          focusNode: _focus,
                          minLines: 1,
                          maxLines: 4,
                          keyboardType: TextInputType.text,
                          textInputAction: TextInputAction.send,
                          textCapitalization: TextCapitalization.sentences,
                          cursorColor: AppColors.primary,
                          onSubmitted: (_) {
                            _submit();
                            _focus.requestFocus();
                          },
                          style: AppTextStyles.s14w400.copyWith(
                            fontSize: 10.sp,
                            color: AppColors.textBlack,
                          ),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 12.h,
                            ),
                            hintText: widget.hint,
                            hintStyle: AppTextStyles.s14w400.copyWith(
                              fontSize: 13.sp,
                              color: AppColors.textGrey,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: widget.onMic,
                        icon: Icon(
                          Icons.mic_none_rounded,
                          size: 20.sp,
                          color: AppColors.textGrey,
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              BlocSelector<ChatCubit, ChatState, bool>(
                selector: (s) => s.isStreaming,
                builder: (context, streaming) {
                  if (streaming) {
                    return _RoundButton(
                      icon: Icons.stop_rounded,
                      background: AppColors.textBlack,
                      color: AppColors.textWhite,
                      onTap: () => context.read<ChatCubit>().stop(),
                    );
                  }
                  return ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _controller,
                    builder: (context, value, _) {
                      final canSend = value.text.trim().isNotEmpty;
                      return AnimatedOpacity(
                        duration: const Duration(milliseconds: 150),
                        opacity: canSend ? 1 : .5,
                        child: _RoundButton(
                          icon: Icons.send_rounded,
                          background: AppColors.primary,
                          color: AppColors.textWhite,
                          onTap: canSend ? _submit : null,
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.background,
    required this.color,
    this.onTap,
  });

  final IconData icon;
  final Color background;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44.r,
        height: 44.r,
        decoration: BoxDecoration(color: background, shape: BoxShape.circle),
        child: Icon(icon, size: 20.sp, color: color),
      ),
    );
  }
}
