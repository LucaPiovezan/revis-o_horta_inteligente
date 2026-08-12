import 'package:flutter/material.dart';
import 'tela_relatorio.dart';

class TelaHorta extends StatefulWidget {
  const TelaHorta({super.key});

  @override
  State<TelaHorta> createState() => _TelaHortaState();
}
 
class _TelaHortaState extends State<TelaHorta> {
  double nivelagua = 50;
  final TextEditingController nomeController = TextEditingController(); 

  String mensagemSituacao() {
   if (nivelagua <= 30) {
      return "A planta precisa de água.";
    } else if (nivelagua <= 70) {
      return "A planta está bem cuidada.";
    } else {
      return "Cuidado com o excesso de água.";
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text('Horta Inteligente'),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            
            const Text('Escreva o nome da planta'),

           TextField(
  controller: nomeController,   // ← adicione aqui
  decoration: const InputDecoration(
    labelText: 'Nome da planta',
  ),
),
            const Icon(
              Icons.nature,
              color: Colors.green,
            ),
             Text(mensagemSituacao()),


            Text("Nivel atual da planta"),
           
              
             Text(nivelagua == 0 ? "Sem agua" : "$nivelagua%"),
              IconButton(onPressed: (){
                  
              setState(() {
                nivelagua += 10; 
                if (nivelagua > 100){
                  nivelagua = 100;
                }
              
              });
            },  icon: Icon(Icons.add)),
             
              IconButton(onPressed: (){
              setState(() {
                nivelagua -= 10; 
                if (nivelagua < 0){
                  nivelagua = 0;
                
                }
                
              });
            },  icon: Icon(Icons.remove)),

           ElevatedButton(
  onPressed: () {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return const Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Cuidados com a planta',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text('Não deixar a planta sem luz.'),
              SizedBox(height: 8),
              Text(' Evitar excesso de água.'),
              SizedBox(height: 8),
              Text('Verificar a terra diariamente.'),
            ],
          ),
        );
      },
    );
  },
  child: const Text('Ver cuidados'),
),
ElevatedButton(
  onPressed: () {
    if (nomeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe o nome da planta.')),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TelaRelatorio(
            nomePlanta: nomeController.text,
            nivelAgua: nivelagua,
            situacao: mensagemSituacao(),
          ),
        ),
      );
    }
  },
  child: const Text('Ver relatório'),
),
          ],
        ),
      ),
    );
  }
}