void addCategorie({
  required String categorie,
  required Function(String) onSuccess,
  required Function(String) onError,
}) {
  if (categorie.isEmpty) {
    onError('Le nom de la catégorie ne peut pas être vide.');
    return;
  }

  final newCategorie = categorie.trim();

  // Simule l'ajout de la catégorie
  onSuccess(newCategorie);
}
