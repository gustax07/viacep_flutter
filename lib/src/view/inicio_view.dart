import 'package:flutter/material.dart';
import 'package:viacep/src/controller/inicio_controller.dart';

class InicioView extends StatefulWidget {
  const InicioView({super.key});

  @override
  State<InicioView> createState() => _InicioViewState();
}

class _InicioViewState extends State<InicioView> {
  var controller = InicioController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ViaCep'), centerTitle: true,),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          SizedBox(
            width: double.infinity,
            child: Image.asset(
              'assets/images/location.png',
              width: 200,
              height: 200,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 16, 0, 6),
            child: Text(
              'Seja Bem-Vindo ao ViaCep',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: TextTheme().displayLarge?.backgroundColor),
            ),
          ),
          Text('Digite o seu Cep', style: TextStyle(fontSize: 16)),
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
               
                hintText: 'Digite o Cep',
                label: Text('Digite o Cep'),
                suffixIcon: Icon(Icons.search),
                prefixIcon: Icon(Icons.location_on),
                filled: true,
             
              ),
              keyboardType: TextInputType.number,
              maxLength: 8,
              controller: controller.cepTextEdicaoController,
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              controller.buscarEndereco(controller.cepTextEdicaoController.text).then(
                (endereco) => {
                  showDialog(context: context, builder: (context) => AlertDialog(
                    title: Text('Endereço encontrado'),
                    content: Text('Logradouro: ${endereco.logradouro}\n'
                    'Bairro: ${endereco.bairro}\n'
                    'Cidade: ${endereco.localidade}\n'
                    'Estado: ${endereco.uf}'),
                    actions: [
                      TextButton(onPressed: () {
                        Navigator.pop(context);
                      }, child: Text('Ok'))
                    ],
                  ))
                },
                onError: (erro) => {
                  showDialog(context: context, builder: (context) => AlertDialog(
                    title: Text('Erro'),
                    content: Text('${erro.toString()}'),
                    actions: [
                      TextButton(onPressed: () {
                        Navigator.pop(context);
                      }, child: Text('Ok'))
                    ])
                  )
                }
                
                
              );
            },
              
              
            
            label: Text('Buscar'),
            icon: Icon(Icons.search),
           
          ),
        ],
      ),
    );
  }
}
