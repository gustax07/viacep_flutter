import 'package:flutter/material.dart';
import 'package:viacep/src/model/endereco_model.dart';

class InicioController {
  var cepTextEdicaoController = TextEditingController();

  Future<Endereco> buscarEndereco(String cep) async {
    Endereco endereco = await Endereco().getEndereco(cep);
    return endereco;
  }
}
