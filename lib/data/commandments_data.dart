import '../models/commandment.dart';
import '../models/quiz_question.dart';

const List<Commandment> commandmentsData = [
  Commandment(
    id: 1,
    romanNumeral: 'I',
    shortText: 'Amar a Deus sobre todas as coisas.',
    fullText:
        'Eu sou o Senhor teu Deus, que te tirei da terra do Egito, da casa da servidão. Não terás outros deuses diante de mim.',
    reflection:
        'Este mandamento nos convida a colocar Deus no centro de nossas vidas. Significa confiar nEle plenamente, amá-Lo acima de bens materiais, poder ou outras pessoas, e viver de acordo com Sua vontade.',
  ),
  Commandment(
    id: 2,
    romanNumeral: 'II',
    shortText: 'Não tomar seu santo nome em vão.',
    fullText:
        'Não tomarás o nome do Senhor teu Deus em vão; porque o Senhor não terá por inocente o que tomar o seu nome em vão.',
    reflection:
        'Respeitar o nome de Deus é respeitar a Sua própria pessoa e santidade. Devemos usar Seu nome apenas para louvar, bendizer e glorificar, evitando blasfêmias, juramentos falsos ou uso desrespeitoso.',
  ),
  Commandment(
    id: 3,
    romanNumeral: 'III',
    shortText: 'Guardar domingos e festas de guarda.',
    fullText:
        'Lembra-te do dia do sábado, para o santificar. Seis dias trabalharás, e farás toda a tua obra. Mas o sétimo dia é o sábado do Senhor teu Deus.',
    reflection:
        'O Domingo é o Dia do Senhor, dia da Ressurreição. É um tempo sagrado para o descanso, para a família e, principalmente, para a participação na Eucaristia, renovando nossa aliança com Deus.',
  ),
  Commandment(
    id: 4,
    romanNumeral: 'IV',
    shortText: 'Honrar pai e mãe.',
    fullText:
        'Honra a teu pai e a tua mãe, para que se prolonguem os teus dias na terra que o Senhor teu Deus te dá.',
    reflection:
        'A família é a base da sociedade. Honrar os pais significa amá-los, respeitá-los, obedecê-los (enquanto sob sua autoridade) e cuidar deles na velhice. Também se estende ao respeito às autoridades legítimas.',
  ),
  Commandment(
    id: 5,
    romanNumeral: 'V',
    shortText: 'Não matar.',
    fullText: 'Não matarás.',
    reflection:
        'A vida humana é sagrada desde a concepção até a morte natural. Este mandamento proíbe o homicídio, aborto, eutanásia, suicídio e também o ódio, a vingança e a violência física ou moral contra o próximo.',
  ),
  Commandment(
    id: 6,
    romanNumeral: 'VI',
    shortText: 'Não pecar contra a castidade.',
    fullText: 'Não adulterarás.',
    reflection:
        'Somos chamados a viver a pureza de coração e corpo. A castidade integra nossa sexualidade ao amor verdadeiro, respeitando a dignidade do outro e o plano de Deus para o matrimônio e a família.',
  ),
  Commandment(
    id: 7,
    romanNumeral: 'VII',
    shortText: 'Não furtar.',
    fullText: 'Não furtarás.',
    reflection:
        'Este mandamento defende o direito à propriedade e a justiça. Proíbe roubo, fraude, corrupção e injustiça nos negócios. Nos chama também a partilhar com os necessitados e a administrar bem os bens da criação.',
  ),
  Commandment(
    id: 8,
    romanNumeral: 'VIII',
    shortText: 'Não levantar falso testemunho.',
    fullText: 'Não dirás falso testemunho contra o teu próximo.',
    reflection:
        'A verdade é fundamental para a convivência. Devemos evitar a mentira, a calúnia, a difamação e o julgamento temerário. Somos chamados a ser testemunhas da verdade de Cristo em nossas palavras e ações.',
  ),
  Commandment(
    id: 9,
    romanNumeral: 'IX',
    shortText: 'Não desejar a mulher do próximo.',
    fullText:
        'Não cobiçarás a casa do teu próximo, não cobiçarás a mulher do teu próximo...',
    reflection:
        'Este mandamento trata da pureza de intenções e pensamentos. Combate a cobiça carnal e o desrespeito ao matrimônio alheio. Nos convida a purificar o coração e a olhar o outro com respeito e amor fraterno.',
  ),
  Commandment(
    id: 10,
    romanNumeral: 'X',
    shortText: 'Não cobiçar as coisas alheias.',
    fullText:
        '...nem o seu servo, nem a sua serva, nem o seu boi, nem o seu jumento, nem coisa alguma do teu próximo.',
    reflection:
        'A inveja e a ganância destroem a paz interior e a harmonia social. Devemos nos alegrar com o bem do próximo e confiar na providência divina, desapegando-nos do desejo desordenado de possuir.',
  ),
];

const List<Commandment> churchCommandments = [
  Commandment(
    id: 101,
    romanNumeral: 'I',
    shortText: 'Participar da missa inteira nos domingos e festas.',
    fullText:
        'Participar da missa inteira nos domingos e outras festas de guarda.',
    reflection:
        'A Eucaristia é o centro da vida cristã. Participar da Missa aos domingos e dias santos é um compromisso de amor com Deus e com a comunidade.',
  ),
  Commandment(
    id: 102,
    romanNumeral: 'II',
    shortText: 'Confessar-se ao menos uma vez por ano.',
    fullText: 'Confessar-se ao menos uma vez por ano.',
    reflection:
        'O sacramento da Reconciliação nos devolve a graça de Deus perdida pelo pecado. É um encontro com a misericórdia do Pai.',
  ),
  Commandment(
    id: 103,
    romanNumeral: 'III',
    shortText: 'Comungar ao menos pela Páscoa.',
    fullText: 'Comungar ao menos pela Páscoa da Ressurreição.',
    reflection:
        'Receber o Corpo e Sangue de Cristo é essencial para nossa vida espiritual, especialmente no tempo pascal, centro do ano litúrgico.',
  ),
  Commandment(
    id: 104,
    romanNumeral: 'IV',
    shortText: 'Jejuar e abster-se de carne quando mandado.',
    fullText: 'Jejuar e abster-se de carne, quando manda a Santa Mãe Igreja.',
    reflection:
        'A penitência nos ajuda a dominar nossos instintos e a nos unirmos à Paixão de Cristo. O jejum e a abstinência são formas de oração com o corpo.',
  ),
  Commandment(
    id: 105,
    romanNumeral: 'V',
    shortText: 'Atender às necessidades materiais da Igreja.',
    fullText: 'Atender às necessidades materiais da Igreja (Dízimo).',
    reflection:
        'Somos responsáveis por manter o culto, as obras de apostolado e de caridade da Igreja, bem como o sustento dos seus ministros.',
  ),
];

const List<QuizQuestion> churchQuizQuestions = [
  QuizQuestion(
    question: 'Quantas vezes a Igreja manda confessar-se, no mínimo?',
    correctAnswer: 'Uma vez por ano',
    wrongAnswers: ['Toda semana', 'A cada 2 anos'],
  ),
  QuizQuestion(
    question: 'Em qual época é obrigatório comungar?',
    correctAnswer: 'Pela Páscoa da Ressurreição',
    wrongAnswers: ['No Natal', 'Na Quaresma'],
  ),
  QuizQuestion(
    question: 'Qual é o mandamento sobre a Missa?',
    correctAnswer: 'Participar inteira aos Domingos',
    wrongAnswers: ['Ir quando der vontade', 'Assistir pela TV'],
  ),
  QuizQuestion(
    question: 'O que devemos fazer nos dias de jejum obrigatório?',
    correctAnswer: 'Abster-se de carne',
    wrongAnswers: ['Não beber água', 'Comer apenas peixe'],
  ),
];
