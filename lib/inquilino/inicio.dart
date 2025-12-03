import 'package:flutter/material.dart';
import 'package:staygo/menu/menu.dart';
import 'package:staygo/models/propiedad.dart';
import 'package:staygo/models/bd.dart';
import 'package:staygo/theme/tema.dart';

class Listing {
  final String title;
  final String location;
  final String description;
  final int price;

  const Listing({
    required this.title,
    required this.location,
    required this.description,
    required this.price,
  });
}

class _ListingCard extends StatelessWidget {
  final Listing listing;

  const _ListingCard({required this.listing});

  @override
  Widget build(BuildContext context) {
    const double cardWidth = 160;

    return Container(
      width: cardWidth,
      decoration: BoxDecoration(
        color: MiTema.tarjetaClara,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: MiTema.navbar, width: 0.6),
      ),
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              listing.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: MiTema.textoPrincipal,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              listing.location,
              style: TextStyle(color: MiTema.gris, fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 8),
            Container(
              height: 90,
              decoration: BoxDecoration(
                border: Border.all(color: MiTema.navbar, width: 0.6),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  'Imagen',
                  style: TextStyle(fontSize: 16, color: MiTema.navbar),
                ),
              ),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    listing.description,
                    style: TextStyle(
                      color: MiTema.textoPrincipal,
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  '\$${listing.price}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: MiTema.textoPrincipal,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StayGoSearchBar extends StatelessWidget {
  const _StayGoSearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: MiTema.tarjetaClara,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: MiTema.navbar, width: 0.8),
      ),
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 8, right: 4),
            child: Icon(Icons.search, color: MiTema.navbar),
          ),
          Expanded(
            child: TextField(
              style: TextStyle(color: MiTema.textoPrincipal),
              decoration: InputDecoration(
                hintText: 'Buscar...',
                hintStyle: TextStyle(color: MiTema.gris),
                border: InputBorder.none,
                contentPadding: EdgeInsets.only(bottom: 10),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: Transform.rotate(
              angle: 3.14 / 2,
              child: Icon(Icons.tune, color: MiTema.navbar),
            ),
          ),
        ],
      ),
    );
  }
}

class Inquilino extends StatefulWidget {
  const Inquilino({super.key});

  @override
  State<Inquilino> createState() => _InquilinoState();
}

class _InquilinoState extends State<Inquilino> {
  List<Listing> rooms = [];
  List<Listing> houses = [];

  @override
  void initState() {
    super.initState();
    cargar();
  }

  Future<void> cargar() async {
    final db = await Conect.conecta();
    final data = await db.query("propiedades");
    final propiedades = data.map((e) => Propiedad.fromMap(e)).toList();

    rooms = propiedades
        .where((p) => p.tipoPropiedad.toLowerCase() == "cuarto")
        .map(
          (p) => Listing(
            title: p.titulo,
            location: p.direccion,
            description: p.descripcion,
            price: int.tryParse(p.precio) ?? 0,
          ),
        )
        .toList();

    houses = propiedades
        .where((p) => p.tipoPropiedad.toLowerCase() == "casa")
        .map(
          (p) => Listing(
            title: p.titulo,
            location: p.direccion,
            description: p.descripcion,
            price: int.tryParse(p.precio) ?? 0,
          ),
        )
        .toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MiTema.fondo,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: MiTema.navbar,
        elevation: 0,
        iconTheme: IconThemeData(color: MiTema.textoNavbar),
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: MiTema.textoNavbar),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: menu(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                _StayGoSearchBar(),
                SizedBox(height: 20),
                _buildSectionTitle('Cuartos'),
                SizedBox(height: 10),
                _buildListingRow(rooms),
                SizedBox(height: 20),
                _buildSectionTitle('Casas'),
                SizedBox(height: 10),
                _buildListingRow(houses),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: MiTema.textoPrincipal,
      ),
    );
  }

  Widget _buildListingRow(List<Listing> listings) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double itemWidth = (constraints.maxWidth / 2) - 10;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: listings.map((listing) {
            return SizedBox(
              width: itemWidth,
              child: _ListingCard(listing: listing),
            );
          }).toList(),
        );
      },
    );
  }
}
