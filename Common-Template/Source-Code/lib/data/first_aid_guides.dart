import 'package:material_ui/material_ui.dart';

import '../models/first_aid_guide.dart';

const firstAidGuides = <FirstAidGuide>[
  FirstAidGuide(
    id: 'bleeding',
    title: 'Cuts & bleeding',
    subtitle: 'Control bleeding and protect the wound',
    summary:
        'Most small cuts can be managed with pressure and a clean dressing. '
        'Severe bleeding needs emergency help immediately.',
    icon: Icons.water_drop_outlined,
    color: Color(0xFFD84343),
    steps: [
      'Make sure the scene is safe. If available, put on gloves or use a clean barrier.',
      'Press a clean cloth or dressing firmly on the wound. Keep steady pressure; do not keep lifting it to check.',
      'If blood comes through, leave the first dressing in place and add another on top. Keep pressing.',
      'When bleeding is controlled, secure a clean dressing. Arrange medical care for deep, dirty, or gaping wounds.',
    ],
    doNot: [
      'Do not remove an embedded object. Press around it and get urgent medical help.',
      'Do not remove a blood-soaked first dressing; add another layer.',
      'Do not delay emergency help to clean a wound with life-threatening bleeding.',
    ],
    warnings: [
      'Call 112 for heavy or spurting bleeding, a large/deep wound, amputation, or signs of shock (pale, cold, clammy, confused, or faint).',
      'A life-threatening limb bleed may need a commercial tourniquet. Use one only if available and you know how, or follow the emergency operator’s instructions.',
      'Seek medical advice for a wound that may need stitches, an animal/human bite, or if tetanus vaccination may be overdue.',
    ],
  ),
  FirstAidGuide(
    id: 'burns',
    title: 'Burns',
    subtitle: 'Cool the burn as soon as possible',
    summary:
        'Prompt cooling with cool running water limits further skin damage. '
        'Serious, chemical, and electrical burns need urgent care.',
    icon: Icons.local_fire_department_outlined,
    color: Color(0xFFE78338),
    steps: [
      'Move away from the heat source if it is safe. Stop, drop, and roll if clothing is on fire.',
      'Cool the burn under cool or lukewarm running water for 20 minutes. Remove nearby jewellery and loose clothing unless stuck.',
      'After cooling, loosely cover with a sterile non-fluffy dressing or clean cling film laid over the burn.',
      'Keep the person warm and seek medical care for a significant burn. For a chemical burn, protect yourself and rinse continuously while arranging urgent help.',
    ],
    doNot: [
      'Do not use ice, iced water, butter, toothpaste, oil, creams, or home remedies.',
      'Do not pull off anything stuck to the burn or break blisters.',
      'Do not wrap cling film tightly around a limb or face.',
    ],
    warnings: [
      'Call 112 for a large or deep burn, breathing difficulty, a burn to the face/neck/hands/genitals/major joint, or any electrical or serious chemical burn.',
      'Get urgent medical help for burns in babies/young children, older adults, or anyone who seems unwell.',
    ],
  ),
  FirstAidGuide(
    id: 'fractures',
    title: 'Fractures',
    subtitle: 'Support the injury and keep it still',
    summary:
        'A fracture can be hard to distinguish from a serious sprain. Treat a suspected broken bone carefully and get medical assessment.',
    icon: Icons.accessibility_new,
    color: Color(0xFF5976C8),
    steps: [
      'Keep the person and the injured area still. Support the limb in the position found with hands, clothing, or soft padding.',
      'For swelling, apply a wrapped cold pack near the injury for up to 20 minutes at a time; do not put ice directly on skin.',
      'If there is an open wound, cover it with a sterile dressing without pressing on protruding bone.',
      'Arrange urgent medical care. If movement may worsen a serious injury, or the person is very unwell, call 112 and wait for help.',
    ],
    doNot: [
      'Do not straighten, push, or try to put a bone back into place.',
      'Do not move the person unnecessarily if you suspect a spine, head, hip, or major injury.',
      'Do not give food or drink if an operation may be needed.',
    ],
    warnings: [
      'Call 112 for a suspected spine/hip fracture, severe deformity, major trauma, heavy bleeding, collapse, or a limb that is numb, blue, or cold.',
      'An open fracture or any suspected fracture needs prompt professional assessment.',
    ],
  ),
  FirstAidGuide(
    id: 'sprains',
    title: 'Sprains & strains',
    subtitle: 'Protect the area and reduce swelling',
    summary:
        'Early protection and gentle cooling can help. A severe injury may be a fracture and should be assessed.',
    icon: Icons.directions_run,
    color: Color(0xFF42A889),
    steps: [
      'Stop the activity and protect the injured area. Rest it and avoid putting weight on it if painful.',
      'Apply a cold pack wrapped in cloth for up to 20 minutes at a time. Repeat as needed, leaving time between applications.',
      'A comfortable elastic support may help. Loosen it if there is tingling, numbness, increased pain, or colour change.',
      'Elevate the area when practical. Seek medical advice if pain, swelling, or function does not improve.',
    ],
    doNot: [
      'Do not apply ice directly to skin.',
      'For the first couple of days, avoid heat, alcohol, running, and massage.',
      'Do not force movement or weight-bearing through severe pain.',
    ],
    warnings: [
      'Get urgent assessment if the person cannot use or bear weight on the limb, there is major swelling/deformity, or you suspect a fracture.',
      'Call 112 for a severe injury, loss of feeling/circulation, or other emergency symptoms.',
    ],
  ),
  FirstAidGuide(
    id: 'nosebleed',
    title: 'Nosebleeds',
    subtitle: 'Lean forward and pinch the soft part',
    summary:
        'Most nosebleeds stop with firm, continuous pressure. Keep the person leaning forward.',
    icon: Icons.face_3_outlined,
    color: Color(0xFF8A65C7),
    steps: [
      'Sit the person upright and lean them forward. Ask them to breathe through their mouth.',
      'Pinch the soft part of the nose, just above the nostrils, firmly for 10–15 minutes without releasing to check.',
      'If bleeding continues, repeat pressure for another 10–15 minutes. A cold pack over the nose may be used for comfort.',
      'After it stops, avoid blowing or picking the nose and strenuous activity for the rest of the day.',
    ],
    doNot: [
      'Do not tilt the head back or lie flat; blood can run into the throat.',
      'Do not pack tissues or cotton deeply into the nostril.',
      'Do not release pressure repeatedly to see if bleeding has stopped.',
    ],
    warnings: [
      'Seek urgent medical help if bleeding continues after 20 minutes of firm pressure, is very heavy, follows a serious head/face injury, or the person feels faint.',
      'Get medical advice if nosebleeds are frequent or the person takes blood-thinning medicine.',
    ],
  ),
  FirstAidGuide(
    id: 'choking',
    title: 'Choking',
    subtitle: 'Act quickly if they cannot cough or speak',
    summary:
        'A strong cough is best. Severe choking is life-threatening: call 112 on speaker and act immediately.',
    icon: Icons.air,
    color: Color(0xFFDF5C48),
    steps: [
      'If they can cough or speak, encourage them to keep coughing and watch closely.',
      'For an adult or child over 1 year with severe choking, call 112 on speaker. Give up to 5 firm back blows between the shoulder blades.',
      'If still choking, give up to 5 abdominal thrusts. Alternate 5 back blows and 5 thrusts until the blockage clears or help takes over.',
      'For pregnancy or if you cannot reach around the abdomen, use chest thrusts instead. For an infant under 1 year, use 5 back blows and 5 chest thrusts—never abdominal thrusts.',
      'If they become unresponsive, lower them safely, call 112 if not already done, and begin CPR. Remove an object only if you can see and easily reach it.',
    ],
    doNot: [
      'Do not give food or drink or use a blind finger sweep.',
      'Do not give back blows to someone with an effective cough.',
      'Do not use abdominal thrusts on an infant under 1 year.',
    ],
    warnings: [
      'Call 112 immediately for severe choking or if the person becomes unresponsive.',
      'After abdominal/chest thrusts, arrange medical assessment even if the blockage clears.',
    ],
  ),
  FirstAidGuide(
    id: 'fainting',
    title: 'Fainting',
    subtitle: 'Help them lie down and check breathing',
    summary:
        'A brief faint often improves when lying flat, but a person who does not quickly recover may have a serious condition.',
    icon: Icons.airline_seat_flat,
    color: Color(0xFF4F9BCE),
    steps: [
      'Help them lie flat on their back and raise their legs if there is no injury or breathing discomfort.',
      'Loosen tight clothing and give them fresh air. Check for a response and whether they are breathing normally.',
      'If they are unresponsive but breathing normally, place them on their side in the recovery position and keep checking breathing.',
      'If they are not breathing normally, call 112 and start CPR. If they wake, let them rest and help them sit up gradually.',
    ],
    doNot: [
      'Do not slap, shake, or throw water on them.',
      'Do not give food, drink, or medicine while they are unconscious or drowsy.',
      'Do not leave them alone or let them stand suddenly.',
    ],
    warnings: [
      'Call 112 if they do not wake within 1 minute, are not fully recovered, have chest pain, trouble breathing, a seizure, serious injury, or faint during exercise.',
      'A first or repeated faint should be medically assessed.',
    ],
  ),
  FirstAidGuide(
    id: 'animal-bites',
    title: 'Animal bites',
    subtitle: 'Wash thoroughly and get medical advice',
    summary:
        'Animal bites can cause infection and may expose someone to rabies. Prompt wound washing and medical assessment are important.',
    icon: Icons.pets_outlined,
    color: Color(0xFFAF784B),
    steps: [
      'Move away from the animal and make sure the scene is safe. Use gloves or a clean barrier if available.',
      'For a bleeding wound, apply firm pressure with a clean cloth. Once controlled, wash and flush the wound with soap and running water for 15 minutes.',
      'Cover loosely with a clean dressing. Seek medical care promptly for rabies and tetanus risk assessment and wound care.',
      'If safe, note what the animal looked like and where it went. Do not try to catch it.',
    ],
    doNot: [
      'Do not apply chilli, turmeric, oil, or other irritants, and do not tightly close the wound yourself.',
      'Do not delay medical care to identify or observe the animal.',
      'Do not handle an unfamiliar or wild animal.',
    ],
    warnings: [
      'Get urgent medical advice for every bite that breaks the skin, especially from dogs, cats, monkeys, bats, or wild animals.',
      'Call 112 for severe bleeding, a deep/large wound, a bite to the face/neck, or signs of shock.',
    ],
  ),
  FirstAidGuide(
    id: 'electric-shock',
    title: 'Electric shock',
    subtitle: 'Do not touch until the power is off',
    summary:
        'Electricity can injure a rescuer and cause hidden internal injury. Make the scene safe before approaching.',
    icon: Icons.electrical_services,
    color: Color(0xFFDAA72D),
    steps: [
      'Do not touch the person while they may still be connected to electricity. Keep others away.',
      'Switch off power at the mains or unplug the source only if you can do so safely. For high-voltage lines, stay far back and call 112/the electricity provider.',
      'Once safe, check response and breathing. Call 112. If they are not breathing normally, start CPR and use an AED if available.',
      'Cover any burns with a clean, dry dressing and keep the person still and warm until help arrives.',
    ],
    doNot: [
      'Never touch a person or wire while the power is on.',
      'Do not use water or metal objects near an electrical source.',
      'Do not assume the person is safe because there are no visible burns.',
    ],
    warnings: [
      'Call 112 for high-voltage/lightning exposure, collapse, chest pain, breathing difficulty, burns, confusion, or any serious shock.',
      'Medical assessment is recommended after an electric shock because internal injury or heart-rhythm problems may not be visible.',
    ],
  ),
  FirstAidGuide(
    id: 'cpr',
    title: 'CPR & unconsciousness',
    subtitle: 'Check response, call 112, start compressions',
    summary:
        'If someone is unresponsive and not breathing normally, act immediately. An emergency operator can coach you.',
    icon: Icons.favorite_border,
    color: Color(0xFFD84343),
    steps: [
      'Check that the scene is safe. Tap their shoulders and shout. Check for normal breathing for no more than 10 seconds.',
      'Call 112 on speaker and ask someone to bring an AED. Follow the operator’s instructions.',
      'For an adult who is not breathing normally, place the heel of one hand in the centre of the chest and the other hand on top.',
      'Push hard and fast: 100–120 compressions per minute, about 5–6 cm deep, allowing the chest to rise between pushes.',
      'Continue until help takes over, an AED is ready, the person shows clear signs of life, or you cannot continue. Follow AED voice prompts.',
    ],
    doNot: [
      'Do not delay CPR to search for a pulse or to move the person unnecessarily.',
      'Do not stop compressions unless needed for safety, an AED instruction, clear recovery, or professional handover.',
      'Do not practise these steps on a person who is responsive.',
    ],
    warnings: [
      'Call 112 immediately. If the person is unresponsive but breathing normally, put them in the recovery position and keep checking breathing.',
      'These compression steps are for adults. For children, infants, drowning, or other special situations, follow the dispatcher and your CPR training.',
    ],
  ),
];
