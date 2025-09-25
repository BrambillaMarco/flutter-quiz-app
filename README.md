# ❓ Flutter **Quiz App**

Questa è una semplice applicazione **Flutter** sviluppata come esercizio pratico.  
L’app propone un **quiz a risposta multipla**, permette di **selezionare risposte** e mostra un **riepilogo finale** con il punteggio ottenuto.  

---

## **Funzionalità**
- Schermata iniziale con pulsante **"Start Quiz"**.  
- Visualizzazione di **domande a risposta multipla**.  
- Navigazione automatica tra le domande.  
- Schermata dei risultati con **punteggio e riepilogo delle risposte**.  
- Possibilità di **ricominciare il quiz**.  

---

## **Struttura del progetto**
lib/

├── data/

│   └── questions.dart

├── models/

│   └── quiz_question.dart

├── screens/

│   ├── questions_screen.dart

│   ├── results_screen.dart

│   └── start_screen.dart

├── widgets/

│   ├── questions_summary/

│   │   ├── question_identifier.dart

│   │   ├── questions_summary.dart

│   │   └── summary_item.dart

│   └── answer_button.dart

├── main.dart

└── quiz.dart


---

## **Come eseguire il progetto**
1. **Clona il repository**:  
   ```bash
   git clone https://github.com/BrambillaMarco/flutter-quiz-app.git
   cd flutter-quiz-app
   
2. Assicurati di avere Flutter installato e configurato:
Guida ufficiale Flutter: https://docs.flutter.dev/get-started/codelab

3. Avvia l’app: flutter run
   
---

## Screenshot
<img width="1080" height="2280" alt="Screenshot_1758781747" src="https://github.com/user-attachments/assets/95d406a7-95e5-45e8-b073-24e2162ccf1a" />
<img width="1080" height="2280" alt="Screenshot_1758782654" src="https://github.com/user-attachments/assets/7c9b5176-1054-408b-b7a5-ff21d8d068a6" />
<img width="1080" height="2280" alt="Screenshot_1758782631" src="https://github.com/user-attachments/assets/14055283-f6de-4c38-9a1a-40523e81d3f9" />

---

## Cosa ho imparato
-Gestire lo stato con StatefulWidget e setState.

-Suddividere la UI in widget riutilizzabili.

-Implementare un flusso di navigazione semplice tra schermate.

-Lavorare con liste di dati (domande/risposte).

