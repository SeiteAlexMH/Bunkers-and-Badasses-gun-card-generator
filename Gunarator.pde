PImage blankSheet;
PFont FantasyFont;
PShape Incendiary, Shock, Explosive, Corrosive, Cryo, Radiation;
int collumns = 2; //between 1 and 2 collumns
int rows = 4; //between 1 and 4 rows
int lateralDisplacement = 693;
int verticalDisplacement = 496;
int Width = collumns*lateralDisplacement;
int Length = rows*verticalDisplacement;
// inner corner coordinates 157,114
String [] GunOverride = {"Epic","Y"};
int iterations =1;
int Max =1;
int [][] PistolTable = {{1,0,2,0,3,0,2,4},{1,0,1,1,3,1,1,6},{1,0,2,0,2,1,2,6},{1,0,1,1,1,2,2,8},{2,0,2,1,2,2,2,8}};
int [][] RifleTable = {{1,0,3,0,3,1,1,6},{2,0,3,0,2,1,1,8},{1,1,2,1,2,2,1,8},{1,0,2,1,3,1,2,6},{1,1,2,1,2,3,1,10}};
int [][] ShotgunTable = {{1,0,2,0,1,1,1,8},{1,0,2,0,2,1,2,8},{1,1,2,1,2,2,1,8},{1,0,1,1,2,1,2,10},{1,1,2,1,2,2,1,12}};
int [][] SMGTable = {{2,0,3,0,5,0,1,4},{2,0,4,0,5,1,2,4},{2,0,3,1,5,1,1,6},{2,0,2,1,4,1,2,6},{2,2,3,2,5,2,1,10}};
int [][] SniperTable = {{0,0,1,0,1,1,1,10},{0,0,1,0,1,1,1,12},{1,0,1,1,1,2,1,10},{1,0,1,1,1,2,2,10},{1,0,1,1,2,2,1,12}};
int [][] RocketTable = {{1,0,1,0,1,1,1,12},{1,0,1,0,1,1,2,10},{1,0,1,0,1,2,1,12},{1,0,1,0,2,1,2,12},{1,1,1,1,2,1,1,20}};

String [] RedTexts = {"POP POP!","I never Freeze","Toasty!","Was he SLow?","We hate you, please die.","Tell them they're next","PAN SHOT!","Envision Wyverns","I'm melting!","The same thing that happens\n to everything else.","360 quickscope","Any Questions?",
                      "Blood and Thunder","SI VIS PACEM, PARA BELLUM","You're breathtaking!","Pass turn.","I am Vengeance!","Roll the dice","One among the fence","Don't be sorry. Be better.","THE PICKLES!","Do a kickflip!",
                      "Extinction is the Rule","Never Fight a Knight with a Perm","Bye bye, little Butt Stalion!","Time 2 Hack","HATE Magic... so much","OFF WITH THEIR HEAD!","This is my BOOMSTICK!","Super easy, barely an inconvenience",
                      "Hold on to your butts.","The Wise Man's Fear","I don't want this isolation.","TUFF with two Fs","Unlikely Maths","Gravity's Rainbow","Let's do this one last time...","BIP!","The Heaviest Matter in the Universe",
                      "GREEN FLAME","More like Bore Ragnarok!","That's Levitation, Holmes!","Let's boo-boo.","Mmm Whatcha Say...","Here Comes the FunCooker","Overwhelming strength is boring","Stop talking, I will win.\nIt's what heroes do.",
                      "Richer and cleverer\nthan everyone else","METAL WILL DESTROY ALL EVIL!","Life is a conundrum of esoterica."};

String [][] Prefixes = {{"One","Can only fire once per day, deals 10X DMG"},
                        {"Normal","Looks like a common gun"},
                        {"Adorable","25% chance to distract Enemies with cuteness"},
                        {"Gaudy","Blindingly refflective, enemies have -3 on attack rolls"},
                        {"Cheerful","+1 to all Talk Checks when equiped"},
                        {"Jumbled","Accuracy and damage of a %s,\nrange and bonus of a %s"},
                        {"Classy","Only fires if pinkies are raised"},
                        {"Economic","Enemies drop 2 Gold per hits, 5 Gold per Crits"},
                        {"Certain","Grants +2 bonus during Badass Attempts"},
                        {"Humdrum","Enemies hit experience Ennui"},
                        {"Lively","Has a talky A.I., Can open any door once per day"},
                        {"Bitter","Enemies get -1 to rolls per enemies kill by this gun"},
                        {"Sleepy","Enemies hit are slowed"},
                        {"Deafening","Screams when fired, deal 1 DMG to all adjacent to you"},
                        {"Selfish","Deals 1d6 DMG to wielder if switching to other gun"},
                        {"Obtainable","Must pass Interact (17) check to pickup, deals 2X DMG"},
                        {"Abrasive","Adds +1 Crit to melee Attacks"},
                        {"Smelly","Enemies take 1d6 Radiation DMG"},
                        {"Tart","Enemies hit taste sour, -1 on their next Attack roll"},
                        {"Worried","Crits have 50% chance to make BR8- enemies flee"},
                        {"Swift","Grants a free Melee Attack per turn"},
                        {"Two","A pair of guns, both must be used, does 3X DMG"},
                        {"Toothsome","Gets a bite attack for 1d6 DMG to Adjacent target"},
                        {"Light","Fires light rays, +1d6 Incendiary DMG"},
                        {"Boundless","Creates a loot pile when it hits an enemy"},
                        {"Incandescent","Shines brighter when firing"},
                        {"Elfin","Gives +1 movement while firing"},
                        {"Splendid","Deals 2X DMG to Badass enemies"},
                        {"Small","You can equip a fourth gun while this is equipped"},
                        {"Pumped","Lifts enemies hit a foot off the ground"},
                        {"Horrible","Enemies killed by this gun explode"},
                        {"Fresh","First attack of an encounter deals 2X DMG"},
                        {"Zesty","Gain 1 Badass token per enemies killed with this gun"},
                        {"Utter","Secret Password for 3x DMG for 2 turns,\n1 guess per encounter"},
                        {"Far-Flung","Doubles thrown item range while equipped"},
                        {"Superb","Grants +1 to Mods on this gun"},
                        {"Knotty","Enemies hit shoes get tied, -1 movement"},
                        {"Wrathful","Deals 2X DMG to enemies who hurt you"},
                        {"Panoramic","Fires in an 180 arc, assign Hits/Crits\nto any target in range"},
                        {"Critical","Hits become Crits, Crits become misses"},
                        {"Practical","Swapping this gun for another grants 1 Badass token"},
                        {"Strong","Grants +1 to all Interact Checks while equipped"},
                        {"Relevant","Delivers cryptic information on a topic up to 3X a day"},
                        {"Tense","30% chance to taze enemy, dealing 1d6 Shocking DMG"},
                        {"Stupendous","Doubles the hits of this gun, but\ndeals you 2d4 DMG per Attack"},
                        {"Suitable","Can disguise you in any kind of suit once per day"},
                        {"Unwieldy","Twice the size, twice the damage, but\ntakes two turns to reload"},
                        {"Woozy","10% chance enemies hit by this gun passes out"},
                        {"Grotesque","Looks cursed, a counter increases when it kills"},
                        {"Puny","Appearance of a miniature gun"},
                        {"Tawdry","When reloaded, becomes a grenade, deals 3d8 DMG"},
                        {"Nutty","Instantly kills enemies with nut allergy"},
                        {"Adhesive","Enemies hit become sticky"},
                        {"Exciting","50% chance Explosive rounds"},
                        {"Mixed","For each Hit/Crit, gather the next die for Damage:\nd6, d8, d10, d12, d20"},
                        {"Aback","Enemies hit in the front are spun backwards"},
                        {"Labored","+3 DMG Mod if standing still"},
                        {"Questionable","Deals 2X DMG to enemies with existantial doubts"},
                        {"Aberrant","Gained the stats of a %s"},
                        {"Resolute","Cannot be fired on the first turn, deals 2X DMG"},
                        {"Far","Doubles the range of this gun"},
                        {"Mad","Enemies hit have a 50 % chance of being taunted"},
                        {"Grey","Deals 2X DMG, Enemies hit drop 1 les loot pile,\nonly drop common items"},
                        {"Damp","Creates puddles of water under enemies hit"},
                        {"Actually","Can reroll ACC once per turn for this gun"},
                        {"Jazzy","10% chance non-Boss drop weapons to Jazz Hand"},
                        {"Frightening","Enemies within 2 square must take cover"},
                        {"Shaky","Gun shakes Uncontrollably, Enemies hit also shake"},
                        {"Scintilating","50% chance to hit either chest or groin"},
                        {"Handsomely","Add damage equal to your Talk Mod"},
                        {"Hysterical","Enemies hit burst out laughing, causing -1 to ATK rolls"},
                        {"Impolite","Randomly burps a loot pile when fired"},
                        {"Unable","Enemies hit cannot take Mayhem actions"},
                        {"Towering","You appear twice your size when equipped"},
                        {"Parallel","Rounds plit into 2 lines, can hit enemies\nin adjacent squares"},
                        {"Mundane","Grants +1 to Sneak Checks when equipped"},
                        {"Breezy","Targeted enemies pushed back 1 square"},
                        {"Disgusted","Deals +1d6 Corrosive DMG, enemies killed die badly"},
                        {"Imaginary","Appears invisible, makes fake gun noises when fired"},
                        {"Knowing","Knows all. Can ask the gun 1 question a day"},
                        {"Joyous","Plays upbeat music while being fired"},
                        {"Clever","Grants +1 to Insight Checks while equipped"},
                        {"Abhorrent","Enemies cannot stay within 1 SQ of you while equipped"},
                        {"Open","Once per turn, reload this gun without adding Mayhem"},
                        {"Several","Splits into 2 guns that are dual wielded"},
                        {"Honorable","All rounds hit enemies in the front"},
                        {"Synonymous","Grants Guild bonuses twice"},
                        {"Madly","Enemies hit have 50% chance to get confused"},
                        {"Obnoxious","Guaranteed Insight Check once per day, but\nthe gun drones on and on"},
                        {"Holistic","Damage is dealt to Shield, Armor, and Health"},
                        {"Few","Max 1 Hit, Deals an additional 3 DMG per unused hit"},
                        {"Legal","Enemies hit contractually drop 1 more loot pile\nupon death"},
                        {"Abiding","Grants +1 to all Search Checks while equipped"},
                        {"Unfair","Extra Attacks with this gun does not create Mayhem"},
                        {"Tender","Heals 10% DMG dealt to an adjacent ally"},
                        {"Same","Enemies hit all take same Damage for each attacks"},
                        {"Overconfident","If ACC roll is 10 or less, all Hits are Crits"},
                        {"Eatable","Eat gun when reloading to gain 2d4 health"},
                        {"Thirsty","Heal 10% of damage dealt"},
                        {"Imminent","This gun deals increasing damage each turn,\nstarts at 1 DMG per hit, increases by 1 per turn"}};

String [][] MakerTable = {{"Pistol","Alas!","Dahlia","Hyperius","Malefactor","Feriore","Stoker","Torgue","Blackpowder"},
                          {"SMG","Dahlia","Hyperius","Malefactor","Feriore","Torgue","Dahlia","Hyperius","Malefactor"},
                          {"Shotgun","Hyperius","Malefactor","Skuldugger","Stoker","Alas!","Dahlia","Blackpowder","Feriore"},
                          {"Combat Rifle","Skuldugger","Dahlia","Blackpowder","Torgue","Stoker","Skuldugger","Dahlia","Blackpowder"},
                          {"Sniper","Dahlia","Hyperius","Blackpowder","Malefactor","Stoker","Dahlia","Hyperius","Blackpowder"},
                          {"Rocket","Skuldugger","Malefactor","Feriore","Torgue","Stoker","Skuldugger","Malefactor","Feriore"}};
                          
String [][] NameTable = {{"Magnum","Repeater","Apparatus","Aegis","Aimshot","Fighter","Hand Cannon","Longarm"},
                         {"Falcon","Pro-Target","Gospel","Ace","Spitter","Fox","Confidence","Trance"},
                         {"Face Time","Enoch","Skatergun","Troublemaker","Brute","Defender","Longrider","Sportsman"},
                         {"Spinigun","Carbine","Scarab","Torpedo","Renegade","Rat-A-Tat","Grenadier","Cannon"},
                         {"Strike","Contract","Chinook","Jericho","Pooshka","Terror","Policy","Muckamuck"},
                         {"Zooka!","Panorama","Spread","Boom","Glory","GeeZee","Prowler","Dispatch"}};

String [][][] RarityTable = {{{"Common","N"},{"Common","Y"},{"Common","Y"},{"Uncommon","N"},{"Uncommon","Y"},{"Rare","N"}},
                             {{"Common","N"},{"Common","Y"},{"Uncommon","N"},{"Uncommon","Y"},{"Rare","Y"},{"Epic","N"}},
                             {{"Uncommon","Y"},{"Rare","N"},{"Rare","Y"},{"Epic","N"},{"Epic","Y"},{"Legendary","Y"}},
                             {{"Rare","Y"},{"Rare","Y"},{"Epic","Y"},{"Epic","Y"},{"Legendary","Y"},{"Legendary","Y"}}};
Gun testGun;

class Gun {
  int typeRoll,makerRoll,hit1,crit1,hit2,crit2,hit3,crit3,range,levelRange;
  String name,maker,type,rarity,modifiers,modifiers2,prefix,redText,isElemental,damageDice;
  PShape element;
  boolean isJumbled,isAberrant = false;
  
  Gun(int TypeOverride, String[] RarityOverride, int PlayerLevel){
    name = "Gun Name";
    
    typeRoll = int(random(Prefixes.length));
//    typeRoll = 58;
    if(typeRoll == 5){isJumbled = true;}
    if(typeRoll == 58){isAberrant = true;}
    name = Prefixes[typeRoll][0]+" ";
    prefix = Prefixes[typeRoll][1];
    
    typeRoll = int(random(6));
    if(TypeOverride != 6){
      typeRoll = TypeOverride;
    }
    makerRoll = int(random(8));
    type = MakerTable[typeRoll][0];
    maker = MakerTable[typeRoll][makerRoll+1];
    name += NameTable[typeRoll][makerRoll];
    
    typeRoll = int(random(4));
    makerRoll = int(random(6));
    rarity = RarityTable[typeRoll][makerRoll][0];
    isElemental = RarityTable[typeRoll][makerRoll][1];
    
    if(RarityOverride!=null){
      rarity = RarityOverride[0];
      isElemental = RarityOverride[1];
    }
    
    if(rarity == "Legendary"){
      redText = RedTexts[int(random(50))];
    }
    
    if(rarity == "Epic"){
      typeRoll = int(random(2));
      redText="";
      if(typeRoll == 1){
        redText = RedTexts[int(random(50))];
      }
    }
    
    modifiers = " ";
    switch(maker){
      case "Alas!":
        isElemental = "N";
        switch(rarity){
          case "Common":
            modifiers = "+1 DMG Mod";
            break;
          case "Uncommon":
            modifiers = "+2 DMG Mod";
            break;
          case "Rare":
            modifiers = "+3 DMG Mod";
            break;
          case "Epic":
            modifiers = "+3 DMG Mod";
            break;
          case "Legendary":
            modifiers = "+4 DMG Mod";
            break;
        }
        break;
      case "Skuldugger":
        switch(rarity){
          case "Common":
            modifiers = "+2 DMG Mod, Overheat: 1d4";
            break;
          case "Uncommon":
            modifiers = "+3 DMG Mod, Overheat: 1d6";
            break;
          case "Rare":
            modifiers = "+4 DMG Mod, Overheat: 1d8";
            break;
          case "Epic":
            modifiers = "+5 DMG Mod, Overheat: 1d10";
            break;
          case "Legendary":
            modifiers = "+6 DMG Mod, Overheat: 1d12";
            break;
        }
        break;
      case "Dahlia":
        switch(rarity){
          case "Common":
            modifiers = "Burst: +1 hit";
            break;
          case "Uncommon":
            modifiers = "Burst: +1 hit, +1 ACC Mod";
            break;
          case "Rare":
            modifiers = "Burst: +1 hit, +2 ACC Mod";
            break;
          case "Epic":
            modifiers = "Burst: +1 hit, +3 ACC Mod";
            break;
          case "Legendary":
            modifiers = "Burst: +1 hit, +4 ACC Mod";
            break;
        }
        break;
      case "Blackpowder":
        isElemental = "N";
        switch(rarity){
          case "Common":
            modifiers = "+2 ACC Mod, +2 Crit Damage";
            break;
          case "Uncommon":
            modifiers = "+2 ACC Mod, +3 Crit Damage";
            break;
          case "Rare":
            modifiers = "+2 ACC Mod, +4 Crit Damage";
            break;
          case "Epic":
            modifiers = "+2 ACC Mod, +5 Crit Damage";
            break;
          case "Legendary":
            modifiers = "+2 ACC Mod, +6 Crit Damage";
            break;
        }
        break;
      case "Malefactor":
        isElemental = "Y";
        modifiers = "Always Elemental";
        switch(rarity){
          case "Common":
            modifiers += ", -2 DMG Mod";
            break;
          case "Uncommon":
            modifiers += ", -1 DMG Mod";
            break;
          }
        break;
      case "Hyperius":
        switch(rarity){
          case "Common":
            modifiers = "+1 ACC Mod, -2 DMG Mod";
            break;
          case "Uncommon":
            modifiers = "+2 ACC Mod, -2 DMG Mod";
            break;
          case "Rare":
            modifiers = "+3 ACC Mod, -2 DMG Mod";
            break;
          case "Epic":
            modifiers = "+4 ACC Mod, -2 DMG Mod";
            break;
          case "Legendary":
            modifiers = "+5 ACC Mod, -2 DMG Mod";
            break;
        }
        break;
      case "Feriore":
        switch(rarity){
          case "Common":
            modifiers = "Swap/Reload: 1d4 Grenade Damage, -3 ACC Mod";
            break;
          case "Uncommon":
            modifiers = "Swap/Reload: 1d6 Grenade Damage, -3 ACC Mod";
            break;
          case "Rare":
            modifiers = "Swap/Reload: 1d8 Grenade Damage, -2 ACC Mod";
            break;
          case "Epic":
            modifiers = "Swap/Reload: 1d10 Grenade Damage, -2 ACC Mod";
            break;
          case "Legendary":
            modifiers = "Swap/Reload: 1d12 Grenade Damage, -1 ACC Mod";
            break;
        }
        break;
      case "Torgue":
        switch(rarity){
          case "Common":
            modifiers = "Splash, -4 ACC Mod";
            break;
          case "Uncommon":
            modifiers = "Splash, -3 ACC Mod";
            break;
          case "Rare":
            modifiers = "Splash, -2 ACC Mod";
            break;
          case "Epic":
            modifiers = "Splash, -1 ACC Mod";
            break;
          case "Legendary":
            modifiers = "Splash";
            break;
        }
        break;
      case "Stoker":
        switch(rarity){
          case "Common":
            modifiers = "Extra Attack, -3 ACC Mod";
            break;
          case "Uncommon":
            modifiers = "Extra Attack, -2 ACC Mod";
            break;
          case "Rare":
            modifiers = "Extra Attack, -1 ACC Mod";
            break;
          case "Epic":
            modifiers = "Extra Attack";
            break;
          case "Legendary":
            modifiers = "Extra Attack, Extra Movement";
            break;
        }
        break;
    }
    
    levelRange = PlayerLevel;
    String Jumbled1 = "";
    String TypeHold = type;
    if(isJumbled || isAberrant){
      while(type == TypeHold){
        typeRoll = int(random(6));
        type = MakerTable[typeRoll][0];
      }
    }
    if(isAberrant){
      prefix = String.format(prefix,type);
    }
    if(isJumbled){
      Jumbled1 = type;
    }
    modifiers2 ="";
    switch(type){
      case "Pistol":
        hit1 = PistolTable[levelRange][0];
        crit1 = PistolTable[levelRange][1];
        hit2 = PistolTable[levelRange][2];
        crit2 = PistolTable[levelRange][3];
        hit3 = PistolTable[levelRange][4];
        crit3 = PistolTable[levelRange][5];
        damageDice = PistolTable[levelRange][6] + "d" + PistolTable[levelRange][7];
        break;
      case "SMG":
        hit1 = SMGTable[levelRange][0];
        crit1 = SMGTable[levelRange][1];
        hit2 = SMGTable[levelRange][2];
        crit2 = SMGTable[levelRange][3];
        hit3 = SMGTable[levelRange][4];
        crit3 = SMGTable[levelRange][5];
        damageDice = SMGTable[levelRange][6] + "d" + SMGTable[levelRange][7];
        break;
      case "Combat Rifle":
        hit1 = RifleTable[levelRange][0];
        crit1 = RifleTable[levelRange][1];
        hit2 = RifleTable[levelRange][2];
        crit2 = RifleTable[levelRange][3];
        hit3 = RifleTable[levelRange][4];
        crit3 = RifleTable[levelRange][5];
        damageDice = RifleTable[levelRange][6] + "d" + RifleTable[levelRange][7];
        break;
      case "Shotgun":
        modifiers2 = "If range 2-: +2 DMG Mod";
        hit1 = ShotgunTable[levelRange][0];
        crit1 = ShotgunTable[levelRange][1];
        hit2 = ShotgunTable[levelRange][2];
        crit2 = ShotgunTable[levelRange][3];
        hit3 = ShotgunTable[levelRange][4];
        crit3 = ShotgunTable[levelRange][5];
        damageDice = ShotgunTable[levelRange][6] + "d" + ShotgunTable[levelRange][7];
        break;
      case "Sniper":
        modifiers2 = "If range 3+: +3 ACC Mod";
        hit1 = SniperTable[levelRange][0];
        crit1 = SniperTable[levelRange][1];
        hit2 = SniperTable[levelRange][2];
        crit2 = SniperTable[levelRange][3];
        hit3 = SniperTable[levelRange][4];
        crit3 = SniperTable[levelRange][5];
        damageDice = SniperTable[levelRange][6] + "d" + SniperTable[levelRange][7];
        break;
      case "Rocket":
        if(maker != "Torgue"){
          modifiers2 = "Splash";
        }
        hit1 = RocketTable[levelRange][0];
        crit1 = RocketTable[levelRange][1];
        hit2 = RocketTable[levelRange][2];
        crit2 = RocketTable[levelRange][3];
        hit3 = RocketTable[levelRange][4];
        crit3 = RocketTable[levelRange][5];
        damageDice = RocketTable[levelRange][6] + "d" + RocketTable[levelRange][7];
        break;
    }
    if(isJumbled){
      while(type == Jumbled1){
        typeRoll = int(random(6));
        type = MakerTable[typeRoll][0];
      }
      prefix = String.format(prefix,Jumbled1,type);
    }
    switch(type){
      case "Pistol":
        range = 5;
        break;
      case "SMG":
        range = 5;
        break;
      case "Combat Rifle":
        range = 6;
        break;
      case "Shotgun":
        range = 4;
        modifiers2 = "If range 2-: +2 DMG Mod";
        break;
      case "Sniper":
        range = 8;
        modifiers2 = "If range 3+: +3 ACC Mod";
        break;
      case "Rocket":
        range = 4;
        if(maker != "Torgue"){
          modifiers2 = "Splash";
        }
        break;
    }
    type=TypeHold;
    
    if(isElemental == "Y"){
      if(modifiers2.length() >0){
        modifiers2+= ", ";
      }
      
      typeRoll = int(random(100));
      switch(rarity){
        case "Common":
          if(maker == "Malefactor"){
            typeRoll = int(random(85,100));
          }
          if(typeRoll >= 85 && typeRoll <= 89){
            modifiers2 += "Radiation";
            element = Radiation;
          } else if(typeRoll == 90 || typeRoll == 91){
            modifiers2 += "Corrosive";
            element = Corrosive;
          } else if(typeRoll == 92 || typeRoll == 93){
            modifiers2 += "Shock";
            element = Shock;
          } else if(typeRoll == 94 || typeRoll == 95){
            modifiers2 += "Explosive";
            if(type!="Rocket" && maker!="Torgue"){
              modifiers2+=", Splash";
            }
            element = Explosive;
          } else if(typeRoll == 96 || typeRoll == 97){
            modifiers2 += "Incendiary";
            element = Incendiary;
          } else if(typeRoll == 98 || typeRoll == 99){
            modifiers2 += "Cryo";
            element = Cryo;
          } else { isElemental = "N"; }
          break;
        case "Uncommon":
          if(maker == "Malefactor"){
            typeRoll = int(random(55,100));
          }
          if(typeRoll >= 55 && typeRoll <= 59){
            modifiers2 += "Radiation";
            element = Radiation;
          } else if(typeRoll >= 60 && typeRoll <= 64){
            modifiers2 += "Corrosive";
            element = Corrosive;
          } else if(typeRoll >= 65 && typeRoll <= 69){
            modifiers2 += "Shock";
            element = Shock;
          } else if(typeRoll >= 70 && typeRoll <= 74){
            modifiers2 += "Explosive";
            if(type!="Rocket" && maker!="Torgue"){
              modifiers2+=", Splash";
            }
            element = Explosive;
          } else if(typeRoll >= 75 && typeRoll <= 79){
            modifiers2 += "Incendiary";
            element = Incendiary;
          } else if(typeRoll >= 80 && typeRoll <= 84){
            modifiers2 += "Cryo";
            element = Cryo;
          } else if(typeRoll >= 85 && typeRoll <= 89){
            modifiers2 += "Radiation (+1d6)";
            element = Radiation;
          } else if(typeRoll == 90 || typeRoll == 91){
            modifiers2 += "Corrosive (+1d6)";
            element = Corrosive;
          } else if(typeRoll == 92 || typeRoll == 93){
            modifiers2 += "Shock (+1d6)";
            element = Shock;
          } else if(typeRoll == 94 || typeRoll == 95){
            modifiers2 += "Explosive (+1d6)";
            if(type!="Rocket" && maker!="Torgue"){
              modifiers2+=", Splash";
            }
            element = Explosive;
          } else if(typeRoll == 96 || typeRoll == 97){
            modifiers2 += "Incendiary (+1d6)";
            element = Incendiary;
          } else if(typeRoll == 98 || typeRoll == 99){
            modifiers2 += "Cryo (+1d6)";
            element = Cryo;
          } else { isElemental = "N"; }
          break;
        case "Rare":
          if(maker == "Malefactor"){
            typeRoll = int(random(15,100))+10;
          }
          if(typeRoll >= 25 && typeRoll <= 29){
            modifiers2 += "Radiation";
            element = Radiation;
          } else if(typeRoll >= 30 && typeRoll <= 34){
            modifiers2 += "Corrosive";
            element = Corrosive;
          } else if(typeRoll >= 35 && typeRoll <= 39){
            modifiers2 += "Shock";
            element = Shock;
          } else if(typeRoll >= 40 && typeRoll <= 44){
            modifiers2 += "Explosive";
            if(type!="Rocket" && maker!="Torgue"){
              modifiers2+=", Splash";
            }
            element = Explosive;
          } else if(typeRoll >= 45 && typeRoll <= 49){
            modifiers2 += "Incendiary";
            element = Incendiary;
          } else if(typeRoll >= 50 && typeRoll <= 54){
            modifiers2 += "Cryo";
            element = Cryo;
          } else if(typeRoll >= 55 && typeRoll <= 59){
            modifiers2 += "Radiation (+1d6)";
            element = Radiation;
          } else if(typeRoll >= 60 && typeRoll <= 64){
            modifiers2 += "Corrosive (+1d6)";
            element = Corrosive;
          } else if(typeRoll >= 65 && typeRoll <= 69){
            modifiers2 += "Shock (+1d6)";
            element = Shock;
          } else if(typeRoll >= 70 && typeRoll <= 74){
            modifiers2 += "Explosive (+1d6)";
            if(type!="Rocket" && maker!="Torgue"){
              modifiers2+=", Splash";
            }
            element = Explosive;
          } else if(typeRoll >= 75 && typeRoll <= 79){
            modifiers2 += "Incendiary (+1d6)";
            element = Incendiary;
          } else if(typeRoll >= 80 && typeRoll <= 84){
            modifiers2 += "Cryo (+1d6)";
            element = Cryo;
          } else if(typeRoll >= 85 && typeRoll <= 89){
            modifiers2 += "Radiation (+2d6)";
            element = Radiation;
          } else if(typeRoll == 90 || typeRoll == 91){
            modifiers2 += "Corrosive (+2d6)";
            element = Corrosive;
          } else if(typeRoll == 92 || typeRoll == 93){
            modifiers2 += "Shock (+2d6)";
            element = Shock;
          } else if(typeRoll == 94 || typeRoll == 95){
            modifiers2 += "Explosive (+2d6)";
            if(type!="Rocket" && maker!="Torgue"){
              modifiers2+=", Splash";
            }
            element = Explosive;
          } else if(typeRoll == 96 || typeRoll == 97){
            modifiers2 += "Incendiary (+2d6)";
            element = Incendiary;
          } else if(typeRoll >= 98){
            modifiers2 += "Cryo (+2d6)";
            element = Cryo;
          } else { isElemental = "N"; }
          break;
        default:
          if(maker == "Malefactor"){
            if(rarity == "Epic"){
              typeRoll +=+15;
            } else {
              typeRoll +=+20;
            }
          }
          if(typeRoll >= 10 && typeRoll <= 14){
            modifiers2 += "Radiation";
            element = Radiation;
          } else if(typeRoll >= 15 && typeRoll <= 19){
            modifiers2 += "Corrosive";
            element = Corrosive;
          } else if(typeRoll >= 20 && typeRoll <= 24){
            modifiers2 += "Shock";
            element = Shock;
          } else if(typeRoll >= 25 && typeRoll <= 29){
            modifiers2 += "Explosive";
            if(type!="Rocket" && maker!="Torgue"){
              modifiers2+=", Splash";
            }
            element = Explosive;
          } else if(typeRoll >= 30 && typeRoll <= 34){
            modifiers2 += "Incendiary";
            element = Incendiary;
          } else if(typeRoll >= 35 && typeRoll <= 39){
            modifiers2 += "Cryo";
            element = Cryo;
          } else if(typeRoll >= 40 && typeRoll <= 44){
            modifiers2 += "Radiation (+1d6)";
            element = Radiation;
          } else if(typeRoll >= 45 && typeRoll <= 49){
            modifiers2 += "Corrosive (+1d6)";
            element = Corrosive;
          } else if(typeRoll >= 50 && typeRoll <= 54){
            modifiers2 += "Shock (+1d6)";
            element = Shock;
          } else if(typeRoll >= 55 && typeRoll <= 59){
            modifiers2 += "Explosive (+1d6)";
            if(type!="Rocket" && maker!="Torgue"){
              modifiers2+=", Splash";
            }
            element = Explosive;
          } else if(typeRoll >= 60 && typeRoll <= 64){
            modifiers2 += "Incendiary (+1d6)";
            element = Incendiary;
          } else if(typeRoll >= 65 && typeRoll <= 69){
            modifiers2 += "Cryo (+1d6)";
            element = Cryo;
          } else if(typeRoll >= 70 && typeRoll <= 74){
            modifiers2 += "Radiation (+2d6)";
            element = Radiation;
          } else if(typeRoll >= 75 && typeRoll <= 79){
            modifiers2 += "Corrosive (+2d6)";
            element = Corrosive;
          } else if(typeRoll >= 80 && typeRoll <= 84){
            modifiers2 += "Shock (+2d6)";
            element = Shock;
          } else if(typeRoll >= 85 && typeRoll <= 89){
            modifiers2 += "Explosive (+2d6)";
            if(type!="Rocket" && maker!="Torgue"){
              modifiers2+=", Splash";
            }
            element = Explosive;
          } else if(typeRoll == 90 || typeRoll == 91){
            modifiers2 += "Incendiary (+2d6)";
            element = Incendiary;
          } else if(typeRoll == 92 || typeRoll == 93){
            modifiers2 += "Cryo (+2d6)";
            element = Cryo;
          } else if(typeRoll == 94 || typeRoll == 95){
            modifiers2 += "Radiation + Incendiary";
            element = Radiation;
          } else if(typeRoll == 96 || typeRoll == 97){
            modifiers2 += "Shock + Corrosive";
            element = Shock;
          } else if(typeRoll >= 98){
            modifiers2 += "Explosive + Cryo";
            if(type!="Rocket" && maker!="Torgue"){
              modifiers2+=", Splash";
            }
            element = Explosive;
          } else { isElemental = "N"; }
          break;
      }
    }
  //gun() end
  }
//class gun end
}
void settings(){
  size(Width,Length);
}

void setup() {
  blankSheet = loadImage("Blank-Gun-Cards.png");
//  FantasyFont =createFont("fantaisieartistique.medium.ttf",64);
  FantasyFont =createFont("MorrisRoman-Black.ttf",64);
  Corrosive = loadShape("Corrosive.svg");
  Cryo = loadShape("Cryo.svg");
  Explosive = loadShape("Explosive.svg");
  Incendiary = loadShape("Incendiary.svg");
  Radiation = loadShape("Radiation.svg");
  Shock = loadShape("Shock.svg");
  textFont(FantasyFont);
  textAlign(CENTER);
//  noLoop();
}

void draw() {
  if(iterations>Max-1){
    exit();
  }
  // Needs a setup screen to ask for numbers
  printPage();
  save("output/Test"+iterations+".png");
  iterations++;
}

void printPage(){
  image(blankSheet,-157,-114);
  for(int x=0; x<collumns; x++){
    for(int y=0; y<rows; y++){
      //generate a random gun
      testGun = new Gun(6,null,4);
//      testGun = new Gun(6,null,int(random(5)));
      textSize(24);
      //Gun Rarity
      if(testGun.rarity == "Epic" || testGun.rarity == "Legendary"){
        fill(204,0,0);
        //red text
        text(testGun.redText,455+x*lateralDisplacement,333+y*verticalDisplacement);
      }
      fill(0,0,0);
      //manifacturer
      text(testGun.maker,98+x*lateralDisplacement,85+y*verticalDisplacement);
      //gun type
      text(testGun.type,585+x*lateralDisplacement,85+y*verticalDisplacement);
      textSize(23);
      //Gun Modifiers
      text(testGun.modifiers,385+x*lateralDisplacement,390+y*verticalDisplacement);
      text(testGun.modifiers2,385+x*lateralDisplacement,413+y*verticalDisplacement);
      text(testGun.prefix,385+x*lateralDisplacement,436+y*verticalDisplacement);
      textSize(30);
      switch(testGun.rarity){
        case "Uncommon":
          fill(0,204,0);
          break;
        case "Rare":
          fill(0,0,255);
          break;
        case "Epic":
          fill(194,28,255);
          break;
        case "Legendary":
          fill(255,128,0);
          break;
      }
      //Gun Name
      text(testGun.name,347+x*lateralDisplacement,51+y*verticalDisplacement);
      textSize(16);
      //gun rarirty
      text(testGun.rarity,347+x*lateralDisplacement,66+y*verticalDisplacement);
      //gun range
      fill(0,0,0);
      textSize(18);
      //Gun Range
      text(testGun.range,180+x*lateralDisplacement,363+y*verticalDisplacement);
      textSize(25);
      fill(256,256,256);
      //hit 1
      text(testGun.hit1,216+x*lateralDisplacement,178+y*verticalDisplacement);
      //crit 1
      text(testGun.crit1,249+x*lateralDisplacement,178+y*verticalDisplacement);
      //hit 2
      text(testGun.hit2,216+x*lateralDisplacement,211+y*verticalDisplacement);
      //crit 2
      text(testGun.crit2,249+x*lateralDisplacement,211+y*verticalDisplacement);
      //hit 3
      text(testGun.hit3,216+x*lateralDisplacement,244+y*verticalDisplacement);
      //crit 3
      text(testGun.crit3,249+x*lateralDisplacement,244+y*verticalDisplacement);
      //gun damage
      text(testGun.damageDice,93+x*lateralDisplacement,318+y*verticalDisplacement);
      if(testGun.isElemental == "Y"){
        shape(testGun.element,60+x*lateralDisplacement,396+y*verticalDisplacement,44,44);
      }
    }
  }
}
