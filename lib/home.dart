import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  TextEditingController _controllerAlcool = TextEditingController();
  TextEditingController _controllerGasolina = TextEditingController();
  var _resultado = "Vamos calcular o Resultado!";

  void _calcular(){
    double _precoAlcool = double.tryParse(_controllerAlcool.text.replaceAll(",", ".")) ?? 0;
    double _precoGasolina = double.tryParse(_controllerGasolina.text.replaceAll(",", ".")) ?? 0;
    /*
    * Se o preço do alcool dividido pelo preço da gasolina for maior que 0.7,
    * então é melhor abastecer com gasolina.
    * */
    double _calculoFinal = _precoAlcool / _precoGasolina;
    if(_calculoFinal>=0.7){
      this.setState(() {
        this._resultado = "Gasolina é a melhor opção para abastecimento do seu carro.";
      });
    } else {
      this.setState(() {
        this._resultado = "Alcool é a melhor opção para abastecimento do seu carro.";
      });
    }

    _limparCampos();
  }

  void _limparCampos(){
    this._controllerAlcool.text = "";
    this._controllerGasolina.text = "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Alcool ou Gasolina"),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(32),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            // crossAxisAlignment: CrossAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch, // Pra preencher a tela inteira horizontalmente, ja que está dentro de uma coluna.
            children: [
              Padding(
                  padding: EdgeInsets.only(bottom: 32),
                  child: Image.asset("images/logo.png")
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 32),
                child: Text(
                  "Saiba qual a melhor opção para abastecimento do seu carro",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Preço do Álcool, ex: 4.82",
                ),
                controller: _controllerAlcool,
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Preço da Gasolina, ex: 6.59",
                ),
                controller: _controllerGasolina,
              ),
              Padding(
                padding: EdgeInsets.only(top: 32),
                child: ElevatedButton(
                    onPressed: _calcular,
                    child: Text("Calcular")
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 10),
                child: Text(
                  this._resultado,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ],
          ),
        )
      )
    );
  }
}
