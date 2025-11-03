class Encuesta {
  String id;
  String nombre;
  int votos;

  Encuesta({required this.id, required this.nombre, required this.votos});


  factory Encuesta.fromMap(Map<String, dynamic> obj) => Encuesta(
        id: obj.containsKey('id') ? obj['id'] : '',
        nombre: obj.containsKey('name') ? obj['name'] : '',
        votos: obj.containsKey('votes') ? obj['votes'] : 0,
      );
}