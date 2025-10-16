import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pokedex_flutter/constants/constants.dart';
import 'package:pokedex_flutter/model/pokemen_model.dart';
import 'package:pokedex_flutter/ui_helper/ui_helper.dart';

class PokeInformation extends StatelessWidget {
  final PokemonModel pokemon;

  const PokeInformation({Key? key, required this.pokemon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10.w)),
        color: Colors.white,
      ),
      padding: UIHelper.getIconPadding(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInformationRow('Name', pokemon.name),
          _buildInformationRow('Height', pokemon.height),
          _buildInformationRow('Weight', pokemon.weight),
          _buildInformationRow('Spawn Time', pokemon.spawnTime),
          _buildInformationRow('Weakness', pokemon.weaknesses),
          _buildInformationRow('Pre Evolution', pokemon.prevEvolution),
          _buildInformationRow('Next Evolution', pokemon.nextEvolution),
        ],
      ),
    );

  }


  _buildInformationRow(String label, dynamic value) {
    String displayValue;

    if (value == null) {
      displayValue = 'Not available';
    } else if (value is List) {
      if (value.isEmpty) {
        displayValue = 'Not available';
      } else if (value.first is Evolution) {
        // List<Evolution> içindeyse sadece isimlerini al
        displayValue = value.map((e) => e.name ?? '').join(', ');
      } else {
        // List<String> gibi durumlarda
        displayValue = value.join(', ');
      }
    } else {
      displayValue = value.toString();
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Constants.getPokeInfoLabelTextStyle()),
          Flexible(
            child: Text(
              displayValue,
              textAlign: TextAlign.right,
              style: Constants.getPokeInfoTextStyle(),
            ),
          ),
        ],
      ),
    );
  }
}

