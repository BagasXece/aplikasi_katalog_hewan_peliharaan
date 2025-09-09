class Pet {
  String nama;
  String jenis;
  String foto;
  String karakteristik;

  Pet({
    this.nama = "",
    this.jenis = "",
    this.foto = "",
    this.karakteristik = ""
  });

  static List<Pet> petList = [
    Pet(nama: "kucing", jenis: "binatang lucu", foto: "kucing.jpg", karakteristik: "suka memakan daging"),
    Pet(nama: "kucing", jenis: "binatang lucu", foto: "tupai.jpg", karakteristik: "suka memakan daging"),
    Pet(nama: "kucing", jenis: "binatang lucu", foto: "anjing.jpg", karakteristik: "suka memakan daging"),
    Pet(nama: "kucing", jenis: "binatang lucu", foto: "ayam.jpg", karakteristik: "suka memakan daging"),
  ];
}