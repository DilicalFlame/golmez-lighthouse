import '../generated/protocol.dart';

TopicCard _t(String text) => TopicCard(
  text: text,
  size: TopicSize.home,
  affected: ['Us'],
  done: 'A stranger could follow the plan and be finished.',
);

/// Decks a host can own. Three topics of each can be read before that.
final paidDecks = <String, ({String name, List<TopicCard> cards})>{
  'love': (
    name: 'Love and family',
    cards: [
      _t('How do you tell your parents about someone they will not expect?'),
      _t('Who should move for whose job?'),
      _t('What does each side of an arranged meeting want to ask?'),
      _t('How do two families plan one wedding without a fight?'),
      _t('How do we split money fairly when one of us earns more?'),
      _t('What do we do when our parents need us in another city?'),
      _t('How do we stay close in different time zones?'),
      _t('Should partners share their phone passwords?'),
      _t('How do you say no to a relative who means well?'),
      _t('How do we decide whether to have children?'),
      _t('How do you end something kindly?'),
      _t('How do brothers and sisters share the care of a parent?'),
      _t('What do we owe the friends who came before the relationship?'),
      _t('How do we celebrate two different festivals in one home?'),
      _t('How do you apologise when both were wrong?'),
      _t('What if my family likes my ex more than my partner?'),
      _t('How do we live with in-laws and still have a room of our own?'),
      _t('How do you ask for help without sounding weak?'),
      _t('How do we talk about money before marriage?'),
      _t('How do you bring back a cousin who stopped calling?'),
    ],
  ),
  'work': (
    name: 'Interviews',
    cards: [
      _t('You find a mistake your manager made. What do you do?'),
      _t('How would you cut the queue at a railway counter by half?'),
      _t(
        'Two teammates will not talk to each other. How do you finish the project?',
      ),
      _t(
        'How many cups of chai does your city drink in a day, and how would you find out?',
      ),
      _t('A customer is angry and wrong. What do you say?'),
      _t('You have one week and half the people. What do you drop?'),
      _t('How would you sell umbrellas in a dry year?'),
      _t('How would you explain the internet to a grandparent?'),
      _t('Your best idea is refused. What is your next step?'),
      _t('How would you make a small shop as easy as an app?'),
      _t('How do you tell a friend that their work is not good enough?'),
      _t('A launch is tomorrow and one test fails. Do you launch?'),
      _t('How would you plan a college festival on no budget?'),
      _t('You get two offers on the same day. How do you choose?'),
      _t('How would you find out why students leave a course?'),
      _t('How would you design a lift for a hundred floors?'),
      _t('Someone takes credit for your work. What do you do?'),
      _t('How do you learn a new skill in ten days?'),
      _t('How would you bring back customers who left?'),
      _t('What would you do in your first week in a new team?'),
    ],
  ),
};
