import 'package:flutter/material.dart';
import 'package:quizapp/heroe_brain.dart';

class HeroePage extends StatefulWidget {
  const HeroePage({super.key});

  @override
  State<HeroePage> createState() => _HeroePageState();
}

class _HeroePageState extends State<HeroePage> {
  List<Widget> score = [];
  HeroeBrain quizbrain = HeroeBrain();

  Widget itemScore(String numberQuestion, bool isCorrect) {
    return Row(
      children: [
        Text(
          numberQuestion,
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        Icon(
          isCorrect ? Icons.check : Icons.close,
          color: isCorrect ? Colors.greenAccent : Colors.redAccent,
        ),
      ],
    );
  }

  void checkAnswer(String userAnswer) {
    bool correctAnswer = quizbrain.getQuestionAnswer(userAnswer);

    if (correctAnswer) {
      score.add(itemScore((quizbrain.questionIndex + 1).toString(), true));
    } else {
      score.add(itemScore((quizbrain.questionIndex + 1).toString(), false));
    }

    quizbrain.nextQuestion();

    if (quizbrain.isFinishedFunc()) {
      print("El cuestionario ha terminado");
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.warning, color: Colors.orange),
                Text("Alerta"),
              ],
            ),
            content: Text(
              "Has llegado al final del formulario\n"
              "Correctas: ${quizbrain.correctAnswer()}\n"
              "Incorrectas: ${quizbrain.incorrectAnswer()}",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  quizbrain.restartQuizz();
                  Navigator.pop(context);
                  score.clear();
                  setState(() {});
                },
                child: Text("Ok"),
              ),
            ],
          );
        },
      );
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xff262626),
        appBar: AppBar(
          title: Text("Heroe App"),
          centerTitle: true,
          backgroundColor: Color(0xff262626),
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "¿Como se llama el heroe?",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),

              SizedBox(height: 16),

              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      quizbrain.getQuestionText(),
                      width: double.infinity,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16),

              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: MaterialButton(
                          color: const Color.fromARGB(255, 197, 23, 183),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          onPressed: () {
                            checkAnswer(quizbrain.getQuestionOption(1));
                          },
                          child: Text(
                            quizbrain.getQuestionOption(1),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16), // Espacio entre botones
                      Expanded(
                        child: MaterialButton(
                          color: const Color.fromARGB(255, 88, 180, 135),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          onPressed: () {
                            checkAnswer(quizbrain.getQuestionOption(2));
                          },
                          child: Text(
                            quizbrain.getQuestionOption(2),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: MaterialButton(
                          color: const Color.fromARGB(255, 241, 153, 21),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          onPressed: () {
                            checkAnswer(quizbrain.getQuestionOption(3));
                          },
                          child: Text(
                            quizbrain.getQuestionOption(3),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16), // Espacio entre botones
                      Expanded(
                        child: MaterialButton(
                          color: const Color.fromARGB(255, 224, 43, 19),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          onPressed: () {
                            checkAnswer(quizbrain.getQuestionOption(4));
                          },
                          child: Text(
                            quizbrain.getQuestionOption(4),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Row(mainAxisAlignment: MainAxisAlignment.center, children: score),
            ],
          ),
        ),
      ),
    );
  }
}
