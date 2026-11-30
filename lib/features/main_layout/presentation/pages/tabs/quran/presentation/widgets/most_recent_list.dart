import 'package:flutter/material.dart';
import 'package:quran_app_abbas/core/extensions/context_ex.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/domain/entities/sura_entity.dart';
import 'package:quran_app_abbas/features/main_layout/presentation/pages/tabs/quran/presentation/widgets/most_recent_item.dart';

class MostRecentList extends StatelessWidget {
  const MostRecentList({super.key, required this.mostRecentSuras});

  final List<SuraEntity> mostRecentSuras;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: mostRecentSuras.isNotEmpty,
      child: SizedBox(
        height: context.getHeight * 0.17,
        child: Column(
          children: [
            Text("Most Recently", style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                separatorBuilder: (context, index) => const SizedBox(width: 5),
                itemBuilder: (context, index) =>
                    MostRecentItem(sura: mostRecentSuras[index]),
                itemCount: mostRecentSuras.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
