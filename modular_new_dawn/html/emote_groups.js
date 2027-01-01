const EMOTE_GROUPS = {
  gestures: [
    'Attnwhistle',
    'Bow',
    'Cross Arms',
    'Faith Salute',
    'Fake Faith Salute',
    'Meditate',
    'Nod',
    'Pray',
    'Psst',
    'Shake Head',
    'Shh',
  ],
  joy: [
    'Chuckle',
    'Clap',
    'Clap once',
    'Dance',
    'Giggle',
    'Grin',
    'Hum',
    'Impressed Whistle',
    'Laugh',
    'Smile',
    'Whistle',
  ],
  affection: ['Hug', 'Kiss', 'Lick', 'Wolf Whistle'],
  sorrow: [
    'Cry',
    'Faint',
    'Frown',
    'Gasp',
    'Grimace',
    'Groan',
    'Shiver',
    'Sigh',
    'Whimper',
  ],
  anger: [
    'Facepalm',
    'Glare',
    'Grumble',
    'HALT!',
    'Knuckles',
    'Pinch',
    'Rage',
    'Scream',
    'Slap',
    'Slowclap',
    'Spit',
    'Stomp',
    'Warcry',
  ],
  body: ['Burp', 'Choke', 'Cough', 'Drool', 'Gag', 'Snore', 'Vomit', 'Yawn'],
  inhuman: [
    'Bark',
    'Bleat',
    'Cackle',
    'Caw',
    'Chitter',
    'Creak',
    'Flutter',
    'Growl',
    'Hiss',
    'Hoot',
    'Howl',
    'LizBellow',
    'LizHiss',
    'LizSqueal',
    'LizThump',
    'Meow',
    'Moo',
    'Mreow',
    'Mrrp',
    'Oink',
    'Peep',
    'PHiss',
    'Prbt',
    'Purr',
    'Roar',
    'Snort (Animal)',
    'Spark',
    'Squeak',
    'Tick',
    'Trill',
    'Whine',
    'Whine (Venard)',
    'Yip',
  ],
  trials: [
    'Contested Roll',
    'Handgames',
    'Roll Charisma',
    'Roll Constitution',
    'Roll Dice',
    'Roll Fortune',
    'Roll Intelligence',
    'Roll Perception',
    'Roll Speed',
    'Roll Stat',
    'Roll Strength',
    'Roll Willpower',
  ],
};

function group_emotes() {
  for (const section of statcontentdiv.querySelectorAll('.grid-container')) {
    let ungrouped = Array.from(section.children);
    for (const group in EMOTE_GROUPS) {
      const names = EMOTE_GROUPS[group];
      const has_name = (cell) =>
        names.includes(cell.getAttribute('data-label'));
      for (const cell of ungrouped.filter(has_name)) {
        cell.setAttribute('data-emote-group', group);
        section.appendChild(cell);
      }
      ungrouped = ungrouped.filter((cell) => !has_name(cell));
    }
    section.append(...ungrouped);
  }
}
