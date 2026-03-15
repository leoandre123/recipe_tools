import 'dart:io';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:recipe_tools/features/recipes/presentation/models/recipe_model.dart';

class RecipeCard extends StatelessWidget {
  static const String defaultImage =
      "https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png";

  final void Function()? onClick;
  final RecipeModel recipe;

  const RecipeCard({super.key, required this.recipe, this.onClick});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(0),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      child: InkWell(
        borderRadius: BorderRadius.circular(5),
        onTap: () => onClick?.call(),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LEFT
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            recipe.name,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),

                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Icon(Icons.chat_bubble_outline, size: 18),
                              const SizedBox(width: 6),
                              Text(
                                '${54}',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // RIGHT (image + overlay buttons)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: SizedBox(
                      width: 110,
                      height: 110,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image(
                            image: recipe.imagePath == null
                                ? NetworkImage(defaultImage)
                                : FileImage(File(recipe.imagePath!)),
                            fit: BoxFit.cover,
                          ),

                          // Heart
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Material(
                              color: Colors.red,
                              shape: const CircleBorder(),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: () {},
                                child: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Icon(
                                    Icons.favorite,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // More
                          Positioned(
                            top: 56,
                            right: 8,
                            child: IconButton.filled(
                              icon: Icon(Icons.more_horiz),
                              color: Colors.black87,
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  spacing: 5,
                  children: [
                    FaIcon(FontAwesomeIcons.creditCard),
                    Text("${recipe.pricePerPortion ?? '-'} sek"),
                    Spacer(),
                    FaIcon(FontAwesomeIcons.carrot),
                    Text("${recipe.ingredients.length}"),
                    Spacer(),
                    FaIcon(FontAwesomeIcons.clock),
                    Text("60min"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
