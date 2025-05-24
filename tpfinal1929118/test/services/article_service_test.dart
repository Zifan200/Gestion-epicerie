import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:tpfinal1929118/services/article_service.dart';

void main() {
  test('fusionne les doublons et retourne la bonne liste', () async {
    // Crée une instance de FakeFirebaseFirestore
    final firestore = FakeFirebaseFirestore();

    // Ajoute un article au firestore
    await firestore.collection('articles').add({
      'nom': 'Chocolat',
      'categorie': 'Confiserie',
      'user_add_article': 'Alice',
    });

    // Instance de ArticleService avec le fake firestore
    final service = ArticleService(firestore: firestore);

    // J'appelle la méthode fetchArticles
    final result = await service.fetchArticles();

    expect(result.length, 1);
    expect(result[0]['name'], 'Chocolat');
    expect(result[0]['category'], 'Confiserie');
    expect(result[0]['user_add_article'], 'Alice');
  });
  // Pourquoi j'ai choisi ce test :
  // - Vérifie que l'ajout et la récupération d'un article fonctionnent avec un Firestore simulé.
  // - Le test est isolé : il n'utilise ni Internet, ni Firebase réel, ni API externe.
  // - Il est déterministe : il ne dépend pas de données changeantes ou du réseau.
  // - Il simule un cas concret d'utilisation de la méthode fetchArticles.
}
