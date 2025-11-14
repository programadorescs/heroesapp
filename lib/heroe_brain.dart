import 'package:quizapp/models/heroes_model.dart';

class HeroeBrain {
  bool isFinished = false;
  int questionIndex = 0;
  int cantCorrecta = 0;
  int cantIncorrecta = 0;

  List<HeroresModel> questionList = [
    HeroresModel(
      urlHeroe:
          "https://www.shutterstock.com/image-vector/superman-art-design-vector-super-260nw-2392947697.jpg",
      a1: "Super man",
      a2: "Batman",
      a3: "Lolo",
      a4: "N/A",
      respuesta: "Super man",
    ),
    HeroresModel(
      urlHeroe:
          "https://pm1.aminoapps.com/6347/7b04c3a69d3681bdc9d992b70512d0e743213bcd_hq.jpg",
      a1: "Mujer maravilla",
      a2: "Iron man",
      a3: "Capitan america",
      a4: "N/A",
      respuesta: "Iron man",
    ),
    HeroresModel(
      urlHeroe:
          "https://pm1.aminoapps.com/6380/f3f3860577ffbf9e0cf45ed978b76e48da68c8a8_hq.jpg",
      a1: "Spider man",
      a2: "Batman",
      a3: "Megaman",
      a4: "N/A",
      respuesta: "Spider man",
    ),
    HeroresModel(
      urlHeroe:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSmHRddBtQrqB4uNFzQ0PPp1bVdodSQePfqMBglst9qFShICNhamTqCyUdHETchURCYY-U&usqp=CAU",
      a1: "Ultrabot",
      a2: "Robin",
      a3: "Linterna verde",
      a4: "N/A",
      respuesta: "N/A",
    ),
    HeroresModel(
      urlHeroe:
          "https://i.pinimg.com/474x/46/6e/50/466e50a78b75e1527953fcf66bf2ff29.jpg",
      a1: "Super man",
      a2: "Batman",
      a3: "Flash",
      a4: "N/A",
      respuesta: "Flash",
    ),
  ];

  String getQuestionText() {
    return questionList[questionIndex].urlHeroe;
  }

  String getQuestionOption(int option) {
    switch (option) {
      case 1:
        return questionList[questionIndex].a1;
      case 2:
        return questionList[questionIndex].a2;
      case 3:
        return questionList[questionIndex].a3;
      case 4:
        return questionList[questionIndex].a4;
      default:
        return "Error";
    }
  }

  bool getQuestionAnswer(String rpta) {
    if (questionList[questionIndex].respuesta == rpta) {
      cantCorrecta++;
      return true;
    } else {
      cantIncorrecta++;
      return false;
    }
  }

  void nextQuestion() {
    if (questionIndex < questionList.length - 1) {
      questionIndex++;
    } else {
      isFinished = true;
      print("Se acabaron las preguntas");
    }
  }

  bool isFinishedFunc() {
    return isFinished;
  }

  void restartQuizz() {
    questionIndex = 0;
    isFinished = false;
    cantCorrecta = 0;
    cantIncorrecta = 0;
  }

  int correctAnswer() {
    return cantCorrecta;
  }

  int incorrectAnswer() {
    return cantIncorrecta;
  }
}
