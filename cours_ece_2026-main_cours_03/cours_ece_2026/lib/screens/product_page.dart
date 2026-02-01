import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:formation_flutter/l10n/app_localizations.dart';
import 'package:formation_flutter/model/product.dart';
import 'package:formation_flutter/res/app_colors.dart';
import 'package:formation_flutter/res/app_icons.dart';
import 'package:formation_flutter/res/app_theme_extension.dart';
import 'package:provider/provider.dart';



class ApiResponse {
  final ApiProduct response;

  ApiResponse.fromJSON(Map<String, dynamic> json)
      : response = ApiProduct.fromJSON(json['response']);
}

class ApiProduct {
  final String barcode;
  final String? name;
  final String? altName;
  final ApiPictures? pictures; 
  final String? quantity;
  final List<String>? brands;
  final List<String>? manufacturingCountries;
  final String? nutriScore;
  final int? novaScore;
  final String? ecoScoreGrade;
  final ApiIngredients? ingredients;
  final ApiNutrientLevels? nutrientLevels;
  final ApiNutritionFacts? nutritionFacts;
  final ApiLevels? levels;
  final ApiTraces? traces;
  final ApiAdditives? additives;
  final ApiAllergens? allergens;
  final ApiAnalysis? analysis;

  ApiProduct.fromJSON(Map<String, dynamic> json)
      : barcode = json['barcode'],
        name = json['name'],
        altName = json['altName'],
        pictures = json['pictures'] != null
            ? ApiPictures.fromJSON(json['pictures'])
            : null,
        quantity = json['quantity'],
        brands = (json['brands'] as List?)?.map((e) => e.toString()).toList(),
        manufacturingCountries =
            (json['manufacturingCountries'] as List?)?.map((e) => e.toString()).toList(),
        nutriScore = json['nutriScore'],
        novaScore = json['novaScore'],
        ecoScoreGrade = json['ecoScoreGrade'],
        ingredients = json['ingredients'] != null
            ? ApiIngredients.fromJSON(json['ingredients'])
            : null,
        nutrientLevels = json['nutrientLevels'] != null
            ? ApiNutrientLevels.fromJSON(json['nutrientLevels'])
            : null,
        nutritionFacts = json['nutritionFacts'] != null
            ? ApiNutritionFacts.fromJSON(json['nutritionFacts'])
            : null,
        levels = json['levels'] != null ? ApiLevels.fromJSON(json['levels']) : null,
        traces = json['traces'] != null ? ApiTraces.fromJSON(json['traces']) : null,
        additives = json['additives'] != null
            ? ApiAdditives.fromJSON(json['additives'])
            : null,
        allergens = json['allergens'] != null
            ? ApiAllergens.fromJSON(json['allergens'])
            : null,
        analysis =
            json['analysis'] != null ? ApiAnalysis.fromJSON(json['analysis']) : null;
}

class ApiPictures {
  final String? product;
  final String? front;
  final String? ingredients;
  final String? nutrition;

  ApiPictures.fromJSON(Map<String, dynamic> json)
      : product = json['product'],
        front = json['front'],
        ingredients = json['ingredients'],
        nutrition = json['nutrition'];
}

class ApiIngredients {
  final bool? containsPalmOil;
  final List<String>? list;
  final String? withAllergens;

  ApiIngredients.fromJSON(Map<String, dynamic> json)
      : containsPalmOil = json['containsPalmOil'],
        list = (json['list'] as List?)?.map((e) => e.toString()).toList(),
        withAllergens = json['withAllergens'];
}

class ApiNutrientLevels {
  final ApiNutrientLevel? fat;
  final ApiNutrientLevel? salt;
  final ApiNutrientLevel? saturatedFat;
  final ApiNutrientLevel? sugars;

  ApiNutrientLevels.fromJSON(Map<String, dynamic> json)
      : fat = json['fat'] != null ? ApiNutrientLevel.fromJSON(json['fat']) : null,
        salt =
            json['salt'] != null ? ApiNutrientLevel.fromJSON(json['salt']) : null,
        saturatedFat = json['saturatedFat'] != null
            ? ApiNutrientLevel.fromJSON(json['saturatedFat'])
            : null,
        sugars = json['sugars'] != null
            ? ApiNutrientLevel.fromJSON(json['sugars'])
            : null;
}

class ApiNutrientLevel {
  final String? level;
  final double? per100g;

  ApiNutrientLevel.fromJSON(Map<String, dynamic> json)
      : level = json['level'],
        per100g = (json['per100g'] as num?)?.toDouble();
}

class ApiNutritionFacts {
  final String? servingSize;
  final ApiNutriment? calories;
  final ApiNutriment? fat;
  final ApiNutriment? saturatedFat;
  final ApiNutriment? carbohydrate;
  final ApiNutriment? sugar;
  final ApiNutriment? fiber;
  final ApiNutriment? proteins;
  final ApiNutriment? sodium;
  final ApiNutriment? salt;
  final ApiNutriment? energy;

  ApiNutritionFacts.fromJSON(Map<String, dynamic> json)
      : servingSize = json['servingSize'],
        calories = json['calories'] != null ? ApiNutriment.fromJSON(json['calories']) : null,
        fat = json['fat'] != null ? ApiNutriment.fromJSON(json['fat']) : null,
        saturatedFat = json['saturatedFat'] != null
            ? ApiNutriment.fromJSON(json['saturatedFat'])
            : null,
        carbohydrate = json['carbohydrate'] != null
            ? ApiNutriment.fromJSON(json['carbohydrate'])
            : null,
        sugar = json['sugar'] != null ? ApiNutriment.fromJSON(json['sugar']) : null,
        fiber = json['fiber'] != null ? ApiNutriment.fromJSON(json['fiber']) : null,
        proteins = json['proteins'] != null
            ? ApiNutriment.fromJSON(json['proteins'])
            : null,
        sodium = json['sodium'] != null ? ApiNutriment.fromJSON(json['sodium']) : null,
        salt = json['salt'] != null ? ApiNutriment.fromJSON(json['salt']) : null,
        energy = json['energy'] != null ? ApiNutriment.fromJSON(json['energy']) : null;
}

class ApiNutriment {
  final String? unit;
  final dynamic perServing;
  final dynamic per100g;

  ApiNutriment.fromJSON(Map<String, dynamic> json)
      : unit = json['unit'],
        perServing = json['perServing'],
        per100g = json['per100g'];
}

class ApiLevels {
  final ApiLevel? energy;
  final ApiLevel? fiber;
  final ApiLevel? fruitsVegetablesLegumes;
  final ApiLevel? proteins;
  final ApiLevel? salt;
  final ApiLevel? saturatedFat;
  final ApiLevel? sugars;

  ApiLevels.fromJSON(Map<String, dynamic> json)
      : energy = json['energy'] != null ? ApiLevel.fromJSON(json['energy']) : null,
        fiber = json['fiber'] != null ? ApiLevel.fromJSON(json['fiber']) : null,
        fruitsVegetablesLegumes = json['fruitsVegetablesLegumes'] != null
            ? ApiLevel.fromJSON(json['fruitsVegetablesLegumes'])
            : null,
        proteins = json['proteins'] != null ? ApiLevel.fromJSON(json['proteins']) : null,
        salt = json['salt'] != null ? ApiLevel.fromJSON(json['salt']) : null,
        saturatedFat = json['saturatedFat'] != null
            ? ApiLevel.fromJSON(json['saturatedFat'])
            : null,
        sugars = json['sugars'] != null ? ApiLevel.fromJSON(json['sugars']) : null;
}

class ApiLevel {
  final double? points;
  final double? maxPoints;
  final String? unit;
  final double? value;
  final String? type;

  ApiLevel.fromJSON(Map<String, dynamic> json)
      : points = (json['points'] as num?)?.toDouble(),
        maxPoints = (json['maxPoints'] as num?)?.toDouble(),
        unit = json['unit'],
        value = (json['value'] as num?)?.toDouble(),
        type = json['type'];
}

class ApiTraces {
  final List<String>? list;

  ApiTraces.fromJSON(Map<String, dynamic> json)
      : list = (json['list'] as List?)?.map((e) => e.toString()).toList();
}

class ApiAdditives {
  final Map<String, String> items;

  ApiAdditives.fromJSON(Map<String, dynamic> json)
      : items = json.map((key, value) => MapEntry(key, value.toString()));
}

class ApiAllergens {
  final List<String>? list;

  ApiAllergens.fromJSON(Map<String, dynamic> json)
      : list = (json['list'] as List?)?.map((e) => e.toString()).toList();
}

class ApiAnalysis {
  final String? palmOil;
  final String? vegan;
  final String? vegetarian;

  ApiAnalysis.fromJSON(Map<String, dynamic> json)
      : palmOil = json['palmOil'],
        vegan = json['vegan'],
        vegetarian = json['vegetarian'];
}



Product convertApiToProduct(ApiProduct apiProduct) {
  return Product(
    barcode: apiProduct.barcode,
    name: apiProduct.name,
    altName: apiProduct.altName,
    picture: apiProduct.pictures?.product,
    quantity: apiProduct.quantity,
    brands: apiProduct.brands,
    manufacturingCountries: apiProduct.manufacturingCountries,
    nutriScore: convertNutriScore(apiProduct.nutriScore),
    novaScore: convertNovaScore(apiProduct.novaScore),
    greenScore: convertGreenScore(apiProduct.ecoScoreGrade),
    ingredients: apiProduct.ingredients?.list,
    ingredientsWithAllergens: apiProduct.ingredients?.withAllergens,
    traces: apiProduct.traces?.list,
    allergens: apiProduct.allergens?.list,
    additives: apiProduct.additives?.items,
    ingredientsFromPalmOil: apiProduct.ingredients?.containsPalmOil,
    containsPalmOil: ProductAnalysis.fromString(apiProduct.analysis?.palmOil),
    isVegan: ProductAnalysis.fromString(apiProduct.analysis?.vegan),
    isVegetarian: ProductAnalysis.fromString(apiProduct.analysis?.vegetarian),
    nutrientLevels: convertNutrientLevels(apiProduct.nutrientLevels),
    nutritionFacts: convertNutritionFacts(apiProduct.nutritionFacts),
    nutriScoreLevels: convertNutriScoreLevels(apiProduct.levels),
  );
}

ProductNutriScore convertNutriScore(String? score) {
  return switch (score) {
    'A' => ProductNutriScore.A,
    'B' => ProductNutriScore.B,
    'C' => ProductNutriScore.C,
    'D' => ProductNutriScore.D,
    'E' => ProductNutriScore.E,
    _ => ProductNutriScore.unknown,
  };
}

ProductNovaScore convertNovaScore(int? score) {
  return switch (score) {
    1 => ProductNovaScore.group1,
    2 => ProductNovaScore.group2,
    3 => ProductNovaScore.group3,
    4 => ProductNovaScore.group4,
    _ => ProductNovaScore.unknown,
  };
}

ProductGreenScore convertGreenScore(String? grade) {
  return switch (grade) {
    'A+' => ProductGreenScore.APlus,
    'A' => ProductGreenScore.A,
    'B' => ProductGreenScore.B,
    'C' => ProductGreenScore.C,
    'D' => ProductGreenScore.D,
    'E' => ProductGreenScore.E,
    'F' => ProductGreenScore.F,
    _ => ProductGreenScore.unknown,
  };
}

NutrientLevels? convertNutrientLevels(ApiNutrientLevels? apiLevels) {
  if (apiLevels == null) return null;
  return NutrientLevels(
    fat: apiLevels.fat?.level,
    salt: apiLevels.salt?.level,
    saturatedFat: apiLevels.saturatedFat?.level,
    sugars: apiLevels.sugars?.level,
  );
}

NutritionFacts? convertNutritionFacts(ApiNutritionFacts? apiFacts) {
  if (apiFacts == null) return null;
  return NutritionFacts(
    servingSize: apiFacts.servingSize ?? '',
    calories: convertNutriment(apiFacts.calories),
    fat: convertNutriment(apiFacts.fat),
    saturatedFat: convertNutriment(apiFacts.saturatedFat),
    carbohydrate: convertNutriment(apiFacts.carbohydrate),
    sugar: convertNutriment(apiFacts.sugar),
    fiber: convertNutriment(apiFacts.fiber),
    proteins: convertNutriment(apiFacts.proteins),
    sodium: convertNutriment(apiFacts.sodium),
    salt: convertNutriment(apiFacts.salt),
    energy: convertNutriment(apiFacts.energy),
  );
}

Nutriment? convertNutriment(ApiNutriment? apiNutriment) {
  if (apiNutriment == null) return null;
  return Nutriment(
    unit: apiNutriment.unit ?? '',
    perServing: apiNutriment.perServing,
    per100g: apiNutriment.per100g,
  );
}

ProductNutriScoreLevels? convertNutriScoreLevels(ApiLevels? apiLevels) {
  if (apiLevels == null) return null;
  return ProductNutriScoreLevels(
    energy: convertNutriScoreLevel(apiLevels.energy),
    fiber: convertNutriScoreLevel(apiLevels.fiber),
    fruitsVegetablesLegumes:
        convertNutriScoreLevel(apiLevels.fruitsVegetablesLegumes),
    proteins: convertNutriScoreLevel(apiLevels.proteins),
    salt: convertNutriScoreLevel(apiLevels.salt),
    saturatedFat: convertNutriScoreLevel(apiLevels.saturatedFat),
    sugars: convertNutriScoreLevel(apiLevels.sugars),
  );
}

ProductNutriScoreLevel? convertNutriScoreLevel(ApiLevel? apiLevel) {
  if (apiLevel == null) return null;
  return ProductNutriScoreLevel(
    points: apiLevel.points ?? 0,
    maxPoints: apiLevel.maxPoints ?? 0,
    unit: apiLevel.unit ?? '',
    value: apiLevel.value ?? 0,
    type: convertNutriScoreLevelType(apiLevel.type),
  );
}

ProductNutriScoreLevelType convertNutriScoreLevelType(String? type) {
  return switch (type) {
    'positive' => ProductNutriScoreLevelType.positive,
    'negative' => ProductNutriScoreLevelType.negative,
    _ => ProductNutriScoreLevelType.unknown,
  };
}



class ProductNotifier extends ChangeNotifier {
  Product? _product;

  Product? get product => _product;

  ProductNotifier() {
    loadProduct();
  }

  void loadProduct() async {
    try {
      Dio dio = Dio();

      Response response = await dio.get(
        'https://api.formation-flutter.fr/v2/getProduct',
        queryParameters: {'barcode': '5000159484695'},
      );

      Map<String, dynamic> json;

      if (response.data is String) {
        json = jsonDecode(response.data);
      } else {
        json = response.data as Map<String, dynamic>;
      }

      ApiResponse apiResponse = ApiResponse.fromJSON(json);

      _product = convertApiToProduct(apiResponse.response);

      notifyListeners();
    } catch (e) {
      print("ERREUR loadProduct: $e");
    }
  }
}



class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  static const double IMAGE_HEIGHT = 300.0;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProductNotifier(),
      child: Consumer<ProductNotifier>(
        builder: (context, notifier, child) {
          if (notifier.product == null) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          Product product = notifier.product!;

          return Scaffold(
            body: SizedBox.expand(
              child: Stack(
                children: [
                  PositionedDirectional(
                    top: 0.0,
                    start: 0.0,
                    end: 0.0,
                    height: IMAGE_HEIGHT,
                    child: Image.network(
                      product.picture ?? '',
                      fit: BoxFit.cover,
                      cacheHeight:
                          (IMAGE_HEIGHT * MediaQuery.devicePixelRatioOf(context))
                              .toInt(),
                    ),
                  ),
                  PositionedDirectional(
                    top: IMAGE_HEIGHT - 16.0,
                    start: 0.0,
                    end: 0.0,
                    bottom: 0.0,
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16.0),
                        ),
                        color: Colors.white,
                      ),
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 20.0,
                        vertical: 30.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name ?? '',
                            style: context.theme.title1,
                          ),
                          Text(
                            product.brands?.join(', ') ?? '',
                            style: context.theme.title2,
                          ),
                          const Scores(),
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
    );
  }
}

class Scores extends StatelessWidget {
  const Scores({super.key});

  @override
  Widget build(BuildContext context) {
    Product product = Provider.of<ProductNotifier>(context).product!;

    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 44,
                child: _Nutriscore(
                  nutriscore: product.nutriScore ?? ProductNutriScore.unknown,
                ),
              ),
              const VerticalDivider(),
              Expanded(
                flex: 56,
                child: _NovaGroup(
                  novaScore: product.novaScore ?? ProductNovaScore.unknown,
                ),
              ),
            ],
          ),
        ),
        const Divider(),
        _GreenScore(
          greenScore: product.greenScore ?? ProductGreenScore.unknown,
        ),
      ],
    );
  }
}

class _Nutriscore extends StatelessWidget {
  const _Nutriscore({required this.nutriscore});

  final ProductNutriScore nutriscore;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppLocalizations.of(context)!.nutriscore,
          style: context.theme.title3,
        ),
        const SizedBox(height: 5.0),
        Image.asset(_findAssetName(), height: 42.0),
      ],
    );
  }

  String _findAssetName() {
    return switch (nutriscore) {
      ProductNutriScore.A => 'res/drawables/nutriscore_a.png',
      ProductNutriScore.B => 'res/drawables/nutriscore_b.png',
      ProductNutriScore.C => 'res/drawables/nutriscore_c.png',
      ProductNutriScore.D => 'res/drawables/nutriscore_d.png',
      ProductNutriScore.E => 'res/drawables/nutriscore_e.png',
      ProductNutriScore.unknown => 'TODO',
    };
  }
}

class _NovaGroup extends StatelessWidget {
  const _NovaGroup({required this.novaScore});

  final ProductNovaScore novaScore;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppLocalizations.of(context)!.nova_group,
          style: context.theme.title3,
        ),
        const SizedBox(height: 5.0),
        Text(_findLabel(), style: const TextStyle(color: AppColors.grey2)),
      ],
    );
  }

  String _findLabel() {
    return switch (novaScore) {
      ProductNovaScore.group1 =>
        'Aliments non transformés ou transformés minimalement',
      ProductNovaScore.group2 => 'Ingrédients culinaires transformés',
      ProductNovaScore.group3 => 'Aliments transformés',
      ProductNovaScore.group4 =>
        'Produits alimentaires et boissons ultra-transformés',
      ProductNovaScore.unknown => 'Score non calculé',
    };
  }
}

class _GreenScore extends StatelessWidget {
  const _GreenScore({required this.greenScore});

  final ProductGreenScore greenScore;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          AppLocalizations.of(context)!.greenscore,
          style: context.theme.title3,
        ),
        const SizedBox(height: 5.0),
        Row(
          children: <Widget>[
            Icon(_findIcon(), color: _findIconColor()),
            const SizedBox(width: 10.0),
            Expanded(
              child: Text(
                _findLabel(),
                style: const TextStyle(color: AppColors.grey2),
              ),
            ),
          ],
        ),
      ],
    );
  }

  IconData _findIcon() {
    return switch (greenScore) {
      ProductGreenScore.APlus => AppIcons.ecoscore_a_plus,
      ProductGreenScore.A => AppIcons.ecoscore_a,
      ProductGreenScore.B => AppIcons.ecoscore_b,
      ProductGreenScore.C => AppIcons.ecoscore_c,
      ProductGreenScore.D => AppIcons.ecoscore_d,
      ProductGreenScore.E => AppIcons.ecoscore_e,
      ProductGreenScore.F => AppIcons.ecoscore_f,
      ProductGreenScore.unknown => AppIcons.ecoscore_e,
    };
  }

  Color _findIconColor() {
    return switch (greenScore) {
      ProductGreenScore.APlus => AppColors.greenScoreAPlus,
      ProductGreenScore.A => AppColors.greenScoreA,
      ProductGreenScore.B => AppColors.greenScoreB,
      ProductGreenScore.C => AppColors.greenScoreC,
      ProductGreenScore.D => AppColors.greenScoreD,
      ProductGreenScore.E => AppColors.greenScoreE,
      ProductGreenScore.F => AppColors.greenScoreF,
      ProductGreenScore.unknown => Colors.transparent,
    };
  }

  String _findLabel() {
    return switch (greenScore) {
      ProductGreenScore.APlus => 'Très faible impact environnemental',
      ProductGreenScore.A => 'Très faible impact environnemental',
      ProductGreenScore.B => 'Faible impact environnemental',
      ProductGreenScore.C => "Impact modéré sur l'environnement",
      ProductGreenScore.D => 'Impact environnemental élevé',
      ProductGreenScore.E => 'Impact environnemental très élevé',
      ProductGreenScore.F => 'Impact environnemental très élevé',
      ProductGreenScore.unknown => 'Score non calculé',
    };
  }
}
