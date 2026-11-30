import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:quran_app_abbas/core/di/injection.dart';
import 'package:quran_app_abbas/core/sources/assets_manager.dart';
import 'package:quran_app_abbas/core/sources/colors_manager.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/domain/entities/azkar_entities.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/presentation/cubit/azkar_cubit.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/time/presentation/cubit/azkar_state.dart';

class AzkarScreen extends StatelessWidget {
  const AzkarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final azkarCategory =
        ModalRoute.of(context)!.settings.arguments as AzkarCategoryEntity;
    return BlocProvider(
      create: (_) => getIt<AzkarCubit>()..loadAzkar(azkarCategory.id),
      child: _AzkarView(categoryName: azkarCategory.name),
    );
  }
}

class _AzkarView extends StatelessWidget {
  const _AzkarView({required this.categoryName});

  final String categoryName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(categoryName)),
      body: Stack(
        children: [
          Image.asset(
            ImageAssets.timeBg,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          BlocBuilder<AzkarCubit, AzkarState>(
            builder: (context, state) {
              return switch (state) {
                AzkarLoading() => const Center(
                    child: CircularProgressIndicator(
                      color: ColorsManager.gold,
                    ),
                  ),
                AzkarError(message: final msg) => Center(
                    child: Text(
                      msg,
                      style: const TextStyle(color: ColorsManager.gold),
                    ),
                  ),
                AzkarLoaded(
                  items: final azkarList,
                  remainingCounts: final remainingCounts,
                ) =>
                  ListView.builder(
                    padding: context.edgeInsets(all: 12),
                    itemCount: azkarList.length,
                    itemBuilder: (context, index) {
                      final item = azkarList[index];
                      final remainingCount = remainingCounts[index];
                      final isCompleted = remainingCount == 0;

                      return Card(
                        color: ColorsManager.black,
                        margin: context.edgeInsets(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: context.borderRadius(all: 20),
                          side: const BorderSide(
                            color: ColorsManager.gold,
                            width: 2,
                          ),
                        ),
                        child: Padding(
                          padding: context.edgeInsets(all: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                item.content,
                                textAlign: TextAlign.center,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: context.sp(18),
                                  fontWeight: FontWeight.w600,
                                  height: 1.6,
                                ),
                              ),
                              if (item.description.isNotEmpty) ...[
                                context.verticalSpace(12),
                                Text(
                                  item.description,
                                  textAlign: TextAlign.center,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: ColorsManager.gold,
                                    fontSize: context.sp(14),
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                              if (item.reference.isNotEmpty) ...[
                                context.verticalSpace(8),
                                Text(
                                  item.reference,
                                  textAlign: TextAlign.center,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: ColorsManager.ofWhite,
                                    fontSize: context.sp(12),
                                  ),
                                ),
                              ],
                              context.verticalSpace(16),
                              InkWell(
                                onTap: () {
                                  context
                                      .read<AzkarCubit>()
                                      .decrementCount(index);
                                },
                                borderRadius: context.borderRadius(all: 20),
                                child: Container(
                                  padding: context.edgeInsets(
                                    horizontal: 24,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isCompleted
                                        ? Colors.green
                                        : ColorsManager.gold,
                                    borderRadius:
                                        context.borderRadius(all: 20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (isCompleted) ...[
                                        Icon(
                                          Icons.check_circle,
                                          color: Colors.white,
                                          size: context.sp(20),
                                        ),
                                        context.horizontalSpace(6),
                                        Text(
                                          "مكتمل",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: context.sp(15),
                                          ),
                                        ),
                                      ] else ...[
                                        Text(
                                          "تكرار: $remainingCount",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                            fontSize: context.sp(15),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
              };
            },
          ),
        ],
      ),
    );
  }
}
