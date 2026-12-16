
class Recipe {
  // レシピ名
  final String name;

  // 料理ジャンル
  final String genre;

  // 使用する食材
  final List<String> ingredients;

  // 1人分の目安費用
  final int price;

  // 調理時間（分）
  final int cookingTime;

  // 材料と分量
  final List<String> materials;

  // 作り方
  final List<String> steps;

  // 冷凍保存方法
  final String freezingMethod;

  // コンストラクタ
  Recipe({
    required this.name,
    required this.genre,
    required this.ingredients,
    required this.price,
    required this.cookingTime,
    required this.materials,
    required this.steps,
    required this.freezingMethod,
  });
}

// レシピ一覧
final List<Recipe> recipes = [
  Recipe(
    name: '鶏肉の照り焼き',
    genre: '和食',
    ingredients: ['鶏肉'],
    price: 300,
    cookingTime: 15,
    materials: [
      '鶏もも肉 150g',
      '醤油 大さじ1',
      'みりん 大さじ1',
      '砂糖 小さじ1',
    ],
    steps: [
      '鶏肉を食べやすい大きさに切る。',
      'フライパンで鶏肉を焼く。',
      '醤油、みりん、砂糖を加える。',
      'タレを絡めながら火を通す。',
    ],
    freezingMethod: '粗熱を取り、1食分ずつ保存容器に入れて冷凍する。',
  ),

  Recipe(
    name: '豚肉の生姜焼き',
    genre: '和食',
    ingredients: ['豚肉', '生姜'],
    price: 350,
    cookingTime: 15,
    materials: [
      '豚肉 150g',
      '玉ねぎ 1/4個',
      '生姜 小さじ1',
      '醤油 大さじ1',
      'みりん 大さじ1',
    ],
    steps: [
      '玉ねぎを薄切りにする。',
      '豚肉と玉ねぎをフライパンで炒める。',
      '生姜、醤油、みりんを加える。',
      '全体に味が馴染むまで炒める。',
    ],
    freezingMethod: '粗熱を取り、1食分ずつ保存容器に入れて冷凍する。',
  ),

  Recipe(
    name: '鮭のホイル焼き',
    genre: '和食',
    ingredients: ['鮭', '野菜'],
    price: 400,
    cookingTime: 20,
    materials: [
      '鮭 1切れ',
      '玉ねぎ 1/4個',
      'しめじ 30g',
      'バター 5g',
      '塩こしょう 少々',
    ],
    steps: [
      '玉ねぎとしめじを食べやすい大きさに切る。',
      'アルミホイルに鮭と野菜をのせる。',
      'バターと塩こしょうを加えて包む。',
      '十分に火が通るまで加熱する。',
    ],
    freezingMethod: '十分に加熱して冷まし、1食分ずつ冷凍する。',
  ),
];
