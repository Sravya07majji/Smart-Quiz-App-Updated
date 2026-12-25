import '../models/question_model.dart';

const List<String> quizCategories = [
  'Technology',
  'Science',
  'Mathematics',
  'General Knowledge',
  'History',
  'Sports',
];

const List<Question> technologyQuestions = [
  Question(
    question: 'What does CPU stand for?',
    options: [
      'Central Processing Unit',
      'Computer Personal Unit',
      'Central Program Utility',
      'Control Processing User',
    ],
    correctAnswer: 1,
    explanation: 'CPU stands for Central Processing Unit. It processes instructions and performs calculations.',
    category: 'Technology',
  ),
  Question(
    question: 'Which language is used for Flutter?',
    options: ['Java', 'Dart', 'Python', 'C++'],
    correctAnswer: 2,
    explanation:
        'Flutter uses Dart programming language to build applications.',
    category: 'Technology',
  ),
  Question(
    question: 'What does HTML stand for?',
    options: [
      'High Text Machine Language',
      'Hyper Text Markup Language',
      'Hyper Transfer Main Language',
      'Home Tool Markup Language',
    ],
    correctAnswer: 2,
    explanation:
        'HTML stands for Hyper Text Markup Language. It structures web pages.',
    category: 'Technology',
  ),
  Question(
    question: 'Which device is used to input text?',
    options: ['Monitor', 'Printer', 'Keyboard', 'Speaker'],
    correctAnswer: 3,
    explanation:
        'A keyboard is an input device used to enter text and commands.',
    category: 'Technology',
  ),
  Question(
    question: 'Which company developed Android?',
    options: ['Microsoft', 'Google', 'Apple', 'IBM'],
    correctAnswer: 2,
    explanation:
        'Google leads Android development after acquiring Android Inc.',
    category: 'Technology',
  ),
  Question(
    question: 'What does RAM stand for?',
    options: [
      'Random Access Memory',
      'Read Access Machine',
      'Run All Memory',
      'Rapid Action Memory',
    ],
    correctAnswer: 1,
    explanation: 'RAM stands for Random Access Memory. It temporarily stores data being used.',
    category: 'Technology',
  ),
  Question(
    question: 'Which one is an operating system?',
    options: ['Google Chrome', 'Windows', 'HTML', 'Python'],
    correctAnswer: 2,
    explanation: 'Windows is an operating system that manages computer hardware and software.',
    category: 'Technology',
  ),
  Question(
    question: 'Which symbol is used for comments in Dart?',
    options: ['//', '**', '##', '%%'],
    correctAnswer: 1,
    explanation:
        'The double slash (//) is used for single-line comments in Dart.',
    category: 'Technology',
  ),
  Question(
    question: 'What is the full form of URL?',
    options: [
      'Uniform Resource Locator',
      'Universal Reading Link',
      'User Resource Location',
      'Uniform Reference Link',
    ],
    correctAnswer: 1,
    explanation: 'URL stands for Uniform Resource Locator. It identifies a resource on the internet.',
    category: 'Technology',
  ),
  Question(
    question: 'Which one is a web browser?',
    options: ['Flutter', 'Dart', 'Google Chrome', 'Firebase'],
    correctAnswer: 3,
    explanation: 'Google Chrome is a web browser used to access websites.',
    category: 'Technology',
  ),
];

const List<Question> scienceQuestions = [
  Question(
    question: 'Which planet is known as the Red Planet?',
    options: ['Earth', 'Mars', 'Venus', 'Jupiter'],
    correctAnswer: 2,
    explanation: 'Mars is called the Red Planet because iron minerals on its surface give it a reddish appearance.',
    category: 'Science',
  ),
  Question(
    question: 'What is the chemical formula of water?',
    options: ['CO2', 'O2', 'H2O', 'NaCl'],
    correctAnswer: 3,
    explanation: 'Water contains two hydrogen atoms and one oxygen atom, giving it the formula H2O.',
    category: 'Science',
  ),
  Question(
    question: 'Which gas do plants absorb?',
    options: ['Oxygen', 'Carbon dioxide', 'Nitrogen', 'Hydrogen'],
    correctAnswer: 2,
    explanation: 'Plants absorb carbon dioxide from the atmosphere during photosynthesis.',
    category: 'Science',
  ),
  Question(
    question: 'What is the center of an atom called?',
    options: ['Electron', 'Proton', 'Nucleus', 'Neutron'],
    correctAnswer: 3,
    explanation: 'The nucleus is the central part of an atom and contains protons and neutrons.',
    category: 'Science',
  ),
  Question(
    question: 'Which organ pumps blood in the human body?',
    options: ['Brain', 'Heart', 'Lungs', 'Kidney'],
    correctAnswer: 2,
    explanation: 'The heart pumps blood throughout the human body.',
    category: 'Science',
  ),
  Question(
    question: 'What is the closest star to Earth?',
    options: ['Sirius', 'Sun', 'Polaris', 'Vega'],
    correctAnswer: 2,
    explanation: 'The Sun is the closest star to Earth.',
    category: 'Science',
  ),
  Question(
    question: 'What force pulls objects towards Earth?',
    options: ['Friction', 'Magnetism', 'Gravity', 'Electricity'],
    correctAnswer: 3,
    explanation: 'Gravity is the force that attracts objects towards Earth.',
    category: 'Science',
  ),
  Question(
    question: 'What is the boiling point of water at sea level?',
    options: ['50°C', '75°C', '100°C', '150°C'],
    correctAnswer: 3,
    explanation: 'Water boils at 100°C at standard atmospheric pressure.',
    category: 'Science',
  ),
  Question(
    question: 'Which vitamin is produced with sunlight exposure?',
    options: ['Vitamin A', 'Vitamin B', 'Vitamin C', 'Vitamin D'],
    correctAnswer: 4,
    explanation: 'Sunlight helps the skin produce Vitamin D.',
    category: 'Science',
  ),
  Question(
    question: 'Which part of the plant absorbs water?',
    options: ['Flower', 'Leaves', 'Roots', 'Stem'],
    correctAnswer: 3,
    explanation: 'Roots absorb water and minerals from the soil.',
    category: 'Science',
  ),
];
const List<Question> mathematicsQuestions = [
  Question(
    question: 'What is 12 × 8?',
    options: ['86', '96', '108', '88'],
    correctAnswer: 2,
    explanation: '12 multiplied by 8 equals 96.',
    category: 'Mathematics',
  ),
  Question(
    question: 'What is the square root of 144?',
    options: ['10', '11', '12', '14'],
    correctAnswer: 3,
    explanation: '12 × 12 = 144.',
    category: 'Mathematics',
  ),
  Question(
    question: 'What is 25% of 200?',
    options: ['25', '40', '50', '75'],
    correctAnswer: 3,
    explanation: '25% of 200 is 50.',
    category: 'Mathematics',
  ),
  Question(
    question: 'How many sides does a hexagon have?',
    options: ['5', '6', '7', '8'],
    correctAnswer: 2,
    explanation: 'A hexagon is a polygon with six sides.',
    category: 'Mathematics',
  ),
  Question(
    question: 'What is the value of 15 + 27?',
    options: ['32', '40', '42', '45'],
    correctAnswer: 3,
    explanation: '15 + 27 = 42.',
    category: 'Mathematics',
  ),
];

const List<Question> generalKnowledgeQuestions = [
  Question(
    question: 'What is the capital of India?',
    options: ['Mumbai', 'New Delhi', 'Chennai', 'Hyderabad'],
    correctAnswer: 2,
    explanation: 'New Delhi is the capital of India.',
    category: 'General Knowledge',
  ),
  Question(
    question: 'Which is the largest ocean?',
    options: ['Atlantic', 'Indian', 'Arctic', 'Pacific'],
    correctAnswer: 4,
    explanation: 'The Pacific Ocean is the largest ocean on Earth.',
    category: 'General Knowledge',
  ),
  Question(
    question: 'What is the national animal of India?',
    options: ['Lion', 'Tiger', 'Elephant', 'Leopard'],
    correctAnswer: 2,
    explanation: 'The Bengal tiger is the national animal of India.',
    category: 'General Knowledge',
  ),
  Question(
    question: 'Which country is known as the Land of the Rising Sun?',
    options: ['China', 'Japan', 'Thailand', 'Nepal'],
    correctAnswer: 2,
    explanation: 'Japan is popularly known as the Land of the Rising Sun.',
    category: 'General Knowledge',
  ),
  Question(
    question: 'How many colours are there in a rainbow?',
    options: ['5', '6', '7', '8'],
    correctAnswer: 3,
    explanation:
        'A rainbow is traditionally described as having seven colours.',
    category: 'General Knowledge',
  ),
];

const List<Question> historyQuestions = [
  Question(
    question: 'Who was the first Prime Minister of India?',
    options: [
      'Mahatma Gandhi',
      'Jawaharlal Nehru',
      'Sardar Patel',
      'Rajendra Prasad',
    ],
    correctAnswer: 2,
    explanation:
        'Jawaharlal Nehru became independent India’s first Prime Minister.',
    category: 'History',
  ),
  Question(
    question: 'In which year did India gain independence?',
    options: ['1942', '1945', '1947', '1950'],
    correctAnswer: 3,
    explanation: 'India became independent on 15 August 1947.',
    category: 'History',
  ),
  Question(
    question: 'Who is known as the Father of the Nation in India?',
    options: [
      'Subhas Chandra Bose',
      'Bhagat Singh',
      'Mahatma Gandhi',
      'Bal Gangadhar Tilak',
    ],
    correctAnswer: 3,
    explanation:
        'Mahatma Gandhi is popularly known as the Father of the Nation.',
    category: 'History',
  ),
  Question(
    question: 'Who built the Taj Mahal?',
    options: ['Akbar', 'Shah Jahan', 'Babur', 'Aurangzeb'],
    correctAnswer: 2,
    explanation: 'Mughal emperor Shah Jahan commissioned the Taj Mahal.',
    category: 'History',
  ),
  Question(
    question: 'Who was the first President of India?',
    options: [
      'Dr. Rajendra Prasad',
      'Dr. S. Radhakrishnan',
      'Jawaharlal Nehru',
      'Zakir Husain',
    ],
    correctAnswer: 1,
    explanation: 'Dr. Rajendra Prasad was India’s first President.',
    category: 'History',
  ),
];

const List<Question> sportsQuestions = [
  Question(
    question: 'How many players are there in a cricket team on the field?',
    options: ['9', '10', '11', '12'],
    correctAnswer: 3,
    explanation: 'A cricket team has eleven players on the field.',
    category: 'Sports',
  ),
  Question(
    question: 'Which sport is associated with Wimbledon?',
    options: ['Football', 'Tennis', 'Cricket', 'Hockey'],
    correctAnswer: 2,
    explanation: 'Wimbledon is one of the major tennis championships.',
    category: 'Sports',
  ),
  Question(
    question: 'How many rings are there in the Olympic symbol?',
    options: ['4', '5', '6', '7'],
    correctAnswer: 2,
    explanation: 'The Olympic symbol contains five interlocking rings.',
    category: 'Sports',
  ),
  Question(
    question: 'Which country won the first Cricket World Cup in 1975?',
    options: ['India', 'Australia', 'West Indies', 'England'],
    correctAnswer: 3,
    explanation: 'West Indies won the first Cricket World Cup in 1975.',
    category: 'Sports',
  ),
  Question(
    question: 'Which sport uses the term "checkmate"?',
    options: ['Badminton', 'Chess', 'Boxing', 'Football'],
    correctAnswer: 2,
    explanation: 'Checkmate is the winning position in chess.',
    category: 'Sports',
  ),
];
List<Question> getQuestions(String category) {
  switch (category) {
    case 'Technology':
      return List<Question>.from(technologyQuestions);

    case 'Science':
      return List<Question>.from(scienceQuestions);

    case 'Mathematics':
      return List<Question>.from(mathematicsQuestions);

    case 'General Knowledge':
      return List<Question>.from(generalKnowledgeQuestions);

    case 'History':
      return List<Question>.from(historyQuestions);

    case 'Sports':
      return List<Question>.from(sportsQuestions);

    default:
      return [];
  }
}
