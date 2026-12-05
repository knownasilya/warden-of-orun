"The Warden of Orun" by Ilya

The story headline is "An interactive story in two voices".
The story genre is "Science Fiction".
The release number is 1.
The story creation year is 2026.
The story description is "Two stories. A youngest son on a dying colony. A bonded outlander on a world of brass and stone. They meet when a famine ship comes to beg for grain."

Release along with an interpreter.

Volume 1 - Mechanics

Chapter 1 - Chapters and voices

The chapter-number is a number that varies.
The chapter-name is a text that varies. The chapter-name is "Prologue: The Dream".
The voice is a text that varies. The voice is "".

When play begins:
	now the left hand status line is "[chapter-name]";
	now the right hand status line is "[voice]";
	say "Everyone agrees that the Maker has gone silent.[paragraph break]The old stories say the Maker once spoke to people. On most worlds the prayers are still said, out of habit. Nobody expects an answer.[paragraph break]You are asleep, and you are dreaming.[paragraph break](Type HINT at any time if you are stuck.)[paragraph break]".

To mark chapter (N - a number) called (T - a text) voiced by (V - a text):
	now the chapter-number is N;
	now the chapter-name is "[V]: [T]";
	now the voice is V;
	say "[paragraph break]          *          *          *[paragraph break][bold type][V]: [T][roman type][paragraph break]".

To become (P - a person) in (R - a room):
	let old-self be the player;
	move P to R, without printing a room description;
	now the player is P;
	if old-self is not P, now old-self is nowhere;
	try looking.

Chapter 2 - New actions

Understand the command "say" as something new.
Understand the command "speak" as something new.
Understand the command "shout" as something new.

Talking to is an action applying to one visible thing.
Understand "talk to/with [something]" or "talk [something]" or "speak to/with [something]" or "greet [something]" or "chat to/with [something]" or "ask [something]" or "question [something]" or "say hello/hi to [something]" or "address [something]" or "approach [something]" or "hail [something]" or "comfort [something]" or "console [something]" or "call to [something]" or "whisper to [something]" or "shout to/at [something]" as talking to.
Report talking to: say "You get no answer."

Instead of asking someone about something: try talking to the noun.
Instead of telling someone about something: try talking to the noun.
Instead of answering someone that something: try talking to the noun.
Instead of showing something to someone: try talking to the second noun.
Instead of giving something to someone: try talking to the second noun.

Quizzing it about is an action applying to one visible thing and one topic.
Understand "ask [something] about [text]" or "tell [something] about [text]" or "talk to/with [something] about [text]" or "speak to/with [something] about [text]" as quizzing it about.
Instead of quizzing something about: try talking to the noun.

Speaking is an action applying to nothing.
Understand "speak" or "talk" or "shout" or "call" or "say something" or "call out" or "say hello" or "say hi" or "greet them" or "hello" as speaking.
Report speaking: say "You have nothing to say just now."

Uttering is an action applying to one topic.
Understand "say [text]" or "speak [text]" or "shout [text]" or "tell them [text]" as uttering.
Instead of uttering in the Field of Grain: end the dream.
Instead of uttering when the location is the Court: say "The Hierarch asked how you knew. You could SAY I KNOW. You could SAY THE MAKER SHOWED ME."
Instead of uttering when the chapter-number is 2 and engine-run is true: say "Lord Vehn asked how you know. You could SAY I KNOW. You could SAY THE MAKER SHOWED ME."
Instead of uttering when the chapter-number is 7: say "They wait for a plain answer. (YES or NO.)"
Instead of uttering when the chapter-number is 10 and final-scene is false: say "They wait for one word from you. You can FORGIVE them. You can BOND them."
Report uttering: say "You say it quietly. Nobody answers. (To speak to someone, TALK TO them.)"

Clearing the hall is an action applying to nothing.
Understand "dismiss all/everyone/both/them" or "dismiss everybody" or "clear hall" or "clear the hall" or "dismiss interpreter and guards" or "dismiss the interpreter and the guards" or "dismiss guards and interpreter" or "dismiss the guards and the interpreter" or "send everyone away" or "send them away" or "everyone out" or "leave us" or "tell them to leave" or "tell everyone to leave" or "clear room" or "clear the room" or "dismiss them all" or "be alone" as clearing the hall.
Report clearing the hall: say "That is not yours to do."

Looking up is an action applying to nothing.
Understand "look up" or "meet his eyes" or "meet eyes" or "look him in the eye" or "raise eyes/head" or "raise my eyes/head" or "lift eyes/head" or "lift my eyes/head" as looking up.
Report looking up: say "You look up. Nothing there needs you."

Praying is an action applying to nothing.
Understand "pray" or "pray to maker" or "pray to the maker" or "say a prayer" or "say prayers" or "say the prayers" or "say my prayers" or "say the old words" or "give thanks" or "worship" or "meditate" as praying.
Report praying: say "You say the old words. Nothing answers. You did not expect it to."

Praying for is an action applying to one visible thing.
Understand "pray for [something]" as praying for.
Report praying for: say "You say a few of the old words for [the noun]. Nothing answers."

Kneeling is an action applying to nothing.
Understand "kneel" or "kneel down" or "bow" or "bow down" or "get down" or "get on knees" or "get on my knees" or "go down on my knees" or "genuflect" or "bow my head" or "lower my eyes" or "lower eyes" as kneeling.
Report kneeling: say "You kneel for a moment. Nobody here asks it of you. You get up again."

Kneeling before is an action applying to one visible thing.
Understand "kneel before/to [something]" or "bow before/to [something]" as kneeling before.
Instead of kneeling before something: try kneeling.

Claiming is an action applying to nothing.
Understand "say i know" or "i know" or "say i know it" or "answer i know" or "i am sure" or "say i am sure" or "trust me" or "say trust me" or "boast" or "brag" or "take credit" or "take the credit" or "say it was me" or "say i saw it" as claiming.
Report claiming: say "Nobody asked you."

Crediting is an action applying to nothing.
Understand "say the maker showed me" or "the maker showed me" or "say maker showed me" or "maker showed me" or "say the maker" or "credit the maker" or "say the maker told me" or "the maker told me" or "maker told me" or "thank the maker" or "thank maker" or "give credit to the maker" or "give the maker credit" or "say it was the maker" or "be humble" or "say the dream came from the maker" as crediting.
Report crediting: say "Nobody asked you."

Comparing it to is an action applying to two visible things.
Understand "compare [something] to/with/and [something]" as comparing it to.
Report comparing it to: say "They have nothing to say to each other."

Reckoning is an action applying to nothing.
Understand "reckon" or "reckon sky" or "reckon the sky" or "reckon stars" or "reckon the stars" or "count stars" or "count the stars" or "calculate" or "chart stars" or "chart the stars" or "chart sky" or "chart the sky" or "track stars" or "track the stars" or "observe stars" or "observe the stars" or "map stars" or "map the stars" or "keep count" or "keep the count" as reckoning.
Report reckoning: say "You have nothing here to reckon with."

Scratching is an action applying to one visible thing.
Understand "scratch [something]" or "scratch on [something]" or "mark [something]" or "write on [something]" or "scratch [something] with stone/rock" or "mark [something] with stone/rock" or "cut [something] with stone/rock" as scratching.
Report scratching: say "That would do no good."

Dismissing is an action applying to one visible thing.
Understand "dismiss [something]" or "send [something] away" or "send away [something]" or "send [something] out" or "send off [something]" or "send [something] off" or "wave [something] away/out" or "tell [something] to leave/go" or "order [something] out" as dismissing.
Report dismissing: say "That is not yours to send away."

Forgiving is an action applying to nothing.
Understand "forgive" or "forgive them/him/cole/brothers/all/everyone/kit/rob/hal/wes" or "forgive the/my brothers" as forgiving.
Understand "pardon" or "pardon them/him/cole/brothers/all/everyone/kit/rob/hal/wes" or "pardon the/my brothers" or "spare them/him/cole/brothers/all/everyone/kit/rob/hal/wes" or "spare the/my brothers" or "free them/him/cole/brothers/all/everyone/kit/rob/hal/wes" or "release them/him/cole/brothers/all/everyone/kit/rob/hal/wes" or "set them free" or "let them go" or "show mercy" or "mercy" or "embrace them" or "tell them to get up" or "say get up" as forgiving.
Report forgiving: say "You are not ready for that word yet."

Bonding is an action applying to nothing.
Understand "bond" or "bond them/him/cole/brothers/all/everyone/kit/rob/hal/wes" or "bond the/my brothers" or "chain them" or "chains" or "punish them" or "punish" or "enslave them/him/cole/brothers/all/everyone/kit/rob/hal/wes" or "imprison them/him/cole/brothers/all/everyone/kit/rob/hal/wes" or "bind them/him/cole/brothers/all/everyone/kit/rob/hal/wes" or "arrest them/him/cole/brothers/all/everyone/kit/rob/hal/wes" or "take revenge" or "revenge" as bonding.
Report bonding: say "You have no power to do that."

Understand "say yes" or "agree" or "volunteer" or "i will go" or "i will stay" or "stay" or "accept" or "i will do it" or "i will" or "offer myself" or "go myself" as saying yes.
Understand "say no" or "refuse" or "decline" or "i will not" or "no way" as saying no.

Understand "crank [something]" or "work [something]" or "wind [something]" or "spin [something]" or "rotate [something]" or "operate [something]" or "run [something]" or "start [something]" as turning.
Understand "lift [something]" or "raise [something]" or "grab [something]" or "accept [something]" or "receive [something]" or "collect [something]" or "help [something] up" as taking.
Understand "check [something]" or "inspect [something]" or "study [something]" or "observe [something]" or "view [something]" or "consult [something]" or "scan [something]" or "look up at [something]" as examining.
Understand "listen at/through [something]" or "put ear to/against [something]" or "press ear to/against [something]" as listening to.
Understand "eavesdrop" or "listen in" or "listen closely" as listening.
Understand "rise" as exiting.

Understand "look [something]" as examining.
Understand "look around" as looking.
Understand "go to [direction]" or "walk to [direction]" as going.

Using is an action applying to one visible thing.
Understand "use [something]" as using.
Report using: say "You will have to say how. Try a plainer word, such as TURN, READ or TAKE."

Hinting is an action out of world.
Understand "hint" or "hints" or "help" or "clue" or "clues" or "stuck" or "help me" or "what now" or "what next" as hinting.

Abouting is an action out of world.
Understand "about" or "credits" as abouting.
Carry out abouting: say "[italic type]The Warden of Orun[roman type] is a short interactive story, made from Ilya's outline for a book of the same name. It takes about twenty minutes. You cannot get stuck for good, and you can type HINT at any time."

Volume 2 - The people

Kit is a man. The description of Kit is "Twenty-six, and the youngest. You wear a grey pressure coat with patches on both elbows. It is the standard salvage suit on Haverhill."

The outlander is a man. The outlander is in the Field of Grain. The player is the outlander.
The description of the outlander is "[outlander-look]".
Understand "ashet" as the outlander when the chapter-number is at least 2.

To say outlander-look:
	if the location is the Field of Grain:
		say "In the dream you have no body to look at.";
	otherwise if the location is the Hold:
		say "Thin, bruised, and chained by one ankle. You are a long way from anywhere you know.";
	otherwise if the location is the Market and stripped is false:
		say "Thin and bruised, in the suit you were taken in. Your name is stitched over the pocket.";
	otherwise if the location is the Market:
		say "A tunic that is not yours, and a chain that is.";
	otherwise if the location is the Star-House:
		say "A bonded outlander in the plain tunic of Lord Vehn's house. They call you Ashet. You carry yourself as if the tunic were a robe.";
	otherwise if the location is the Salt Pit:
		say "White to the elbows, and thinner than you have ever been. Nobody here cares what you were.";
	otherwise if the location is the Court:
		say "A salt digger in front of a court. You have never looked worse. You find that it does not matter.";
	otherwise if the chapter-number is 10:
		say "A Warden's robe, a veil in your hand, and a name you had put away.";
	otherwise:
		say "The Warden of the Stores of Orun. You wear the robe of the office. Under it you are still the outlander they named Ashet."

Volume 3 - Prologue

The Field of Grain is a room. "Grain stands as high as your chest on every side. It moves, though you feel no wind. The sun above it is pale.[paragraph break]Four figures come through the stalks. They wear grey coats. They stop in front of you and kneel, with their faces in shadow.[paragraph break]You want to say something to them."

The grey figures are plural-named scenery in the Field of Grain. Understand "four" or "figure" or "coat" or "coats" or "face" or "faces" or "strangers" or "shadow" or "men" or "man" or "people" or "person" or "visitors" or "knees" or "cuffs" as the grey figures. The description is "Four of them, on their knees in the grain. Their grey coats are worn at the cuffs, the kind made for hard work. You try to see a face. The shadow stays where it is."

The standing grain is scenery in the Field of Grain. Understand "stalks" or "stalk" or "field" or "fields" or "wheat" or "crop" or "crops" or "corn" or "heads" or "plants" as the standing grain. The description is "Heavy heads on tall stalks, as far as you can see. It is more grain than you have ever seen in one place."

The pale sun is scenery in the Field of Grain. Understand "sky" or "light" or "star" as the pale sun. The description is "It is pale, and somehow thin. You do not like to look at it for long."

The dream-turns is a number that varies.
The hold-turns is a number that varies.

To end the dream:
	say "You open your mouth to speak.[paragraph break]The sun goes dark.[paragraph break]It does not set. It goes out, like a lamp. The grain goes with it, and the grey coats, and the four kneeling figures.[paragraph break]You wake on cold iron.";
	move the player to the Hold.

Instead of speaking in the Field of Grain: end the dream.
Instead of talking to something in the Field of Grain: end the dream.
Instead of claiming in the Field of Grain: end the dream.
Instead of crediting in the Field of Grain: end the dream.
Instead of praying in the Field of Grain: end the dream.
Instead of going nowhere in the Field of Grain: say "The grain closes in front of you. The figures stay where they are. They kneel, and they wait."

Every turn when the location is the Field of Grain:
	increment the dream-turns;
	if the dream-turns is at least 4:
		say "You cannot hold the words in any longer.";
		end the dream.

The Hold is a room. "The hold of a ship. It is an old ship: you can hear its age in the way the hull ticks. The only light comes through a grating far overhead.[paragraph break]You are chained by one ankle to a ring in the deck. Other captives lie all around you, chained the same way. They are of a dozen different peoples. One of them hums, low, in a language you have never heard.[paragraph break]You do not know where you are. You do not know where the ship is going."

The ankle chain is scenery in the Hold. Understand "ring" or "iron" or "chains" or "shackle" or "shackles" or "manacle" or "fetter" or "links" or "link" or "leg" or "foot" as the ankle chain. The description is "Old iron, mended many times by hand. It holds."
Instead of taking or pulling or attacking the ankle chain: say "You pull until your ankle bleeds. The chain holds."

The other captives are plural-named scenery in the Hold. Understand "captive" or "peoples" or "people" or "hummer" or "prisoners" or "prisoner" or "others" or "slaves" or "aliens" or "alien" or "creatures" or "humming" or "hum" or "song" or "voice" or "language" or "singer" or "fur" or "scales" as the other captives. The description is "Some have fur. Some have scales. Some you have no words for. All of them are as frightened as you are."
Instead of talking to the other captives: say "You try. Nobody here shares a word with you. The one who hums keeps humming."

The grating is scenery in the Hold. Understand "light" or "hatch" or "grate" or "window" or "ceiling" or "opening" or "bars" as the grating. The description is "It is far out of reach. The light that comes through it is the wrong colour."

The old hull is scenery in the Hold. Understand "hold" or "ship" or "deck" or "floor" or "wall" or "walls" or "plates" or "ladder" as the old hull. The description is "Iron plates, older than anyone aboard. The hull ticks as if it counts something."

Instead of listening when the location is the Hold: say "The hull ticks. One captive hums the same few notes, low, again and again. You do not know the song."
Instead of going nowhere in the Hold: say "The chain lets you go one step. Then it stops you."

Instead of praying in the Hold:
	say "You say the old words under your breath. You learned them at a kitchen table, and you have said them every night of your life. Tonight you add some of your own.[paragraph break]Nothing answers. But you remember the dream: the grain, the kneeling figures, the sun. It felt like being told something.[paragraph break]It felt like being chosen. You like that more than you should.";
	start chapter one.

Every turn when the location is the Hold:
	increment the hold-turns;
	if the hold-turns is at least 7:
		say "You are still trying to think what to do when the ship shudders and goes quiet.";
		start chapter one.

To start chapter one:
	say "[line break]The grating slams back. Light pours in. Hands pull you up the ladder by your chain.";
	mark chapter 1 called "The Dimming" voiced by "Kit";
	become Kit in the Kitchen.

Volume 4 - Kit - The Dimming

The Kitchen is a room. The printed name is "The Ashworth Kitchen". "Your father's kitchen, on Haverhill. It is cold, because the heat is rationed now.[paragraph break]Through the window you can see the sunfarm towers. Half of their lamps are out. The sun has dimmed, and the steward systems that run the towers do not know what to do about it. Beyond the towers, the [italic type]Mary Ellen[roman type] sits on her pad. She is a salvage ship, and the only thing your family owns.[paragraph break]Owen's flight jacket hangs on its hook by the door. It has hung there for twenty years."

Walter is a man in the Kitchen. "Your father sits at the kitchen table with his hands folded." The printed name of Walter is "your father". Understand "father" or "dad" or "daddy" or "papa" or "pa" or "pop" or "parent" or "captain" or "ashworth" or "man" or "hands" as Walter. The description is "Walter Ashworth, captain of the [italic type]Mary Ellen[roman type]. He is old now, and grief has worn him thin. He still says the Maker's prayers every night. He no longer expects an answer."

The flight jacket is scenery in the Kitchen. Understand "owen's" or "hook" or "coat" or "boy's" as the flight jacket. The description is "[if final-scene is true]Your jacket. It would not fit you now. He kept it on a hook for twenty years, and then he carried it across the lanes.[otherwise]It is a boy's jacket. Owen was your full brother, and he died in a survey accident when you were six. You remember him only in pieces. He was proud. He was sure of everything. He told his dreams at breakfast, every morning, as if they were news.[paragraph break]Your half-brothers hated that. You remember that piece very well.[end if]".
Instead of taking the flight jacket when final-scene is false: say "You have never touched it. Nobody has, except your father."

The kitchen window is scenery in the Kitchen. Understand "six" or "towers" or "tower" or "sunfarm" or "sunfarms" or "farm" or "lamps" or "lights" or "sun" or "ship" or "mary" or "ellen" or "pad" or "outside" or "view" or "glass" or "arrays" or "array" or "colony" or "haverhill" as the kitchen window. The description is "Tower six went dark this morning. That makes four. The solar arrays feed the hydroponic towers, and the towers feed the colony. When the sun gives less, everything gives less."

Does the player mean doing something with the kitchen window: it is likely.

The kitchen table is scenery in the Kitchen. Understand "tabletop" or "chair" or "chairs" or "seat" or "room" as the kitchen table. The description is "You learned your letters at this table, and your prayers."

The navigation slate is a thing. Understand "owen's" or "nav" or "old" or "fix" or "log" or "tablet" or "device" or "pilot's" or "position" or "coordinates" as the navigation slate. The description is "[slate-look]".

To say slate-look:
	if the chapter-number is 3:
		say "A pilot's navigation slate, scratched, and twenty years out of date. A slate logs every position its pilot visits. You wake it up.[paragraph break]Owen's last fix is still there. It is a dead rock off the mouth of the Haverhill lane, four hours from home. No survey was ever logged there.";
	otherwise:
		say "Owen's navigation slate. Its last fix is a dead rock four hours from home."

The walter-talk is a number that varies.

Instead of talking to Walter when the chapter-number is 1:
	increment the walter-talk;
	if the walter-talk is 1:
		say "'The stewards shut down tower six this morning,' your father says. 'The sun gives less every week. The machines were built for a sun that does not change.'[paragraph break]He rubs his eyes.[paragraph break]'The council voted last night. Orun has grain.'[paragraph break]'Orun,' you say. Everyone on Haverhill laughs about Orun. Brass and candles and clockwork.[paragraph break]'They kept their open fields,' he says. 'Your brothers have offered the [italic type]Mary Ellen[roman type] for the trip. All but Cole. Cole argued against Orun, hard. When I asked him why, he went quiet.'";
	otherwise if the walter-talk is 2:
		say "'You are going with them,' your father says. 'I want you there.'[paragraph break]He does not say why. He takes something out of his coat and holds it across the table. It is a pilot's navigation slate, an old one.[paragraph break]'This was Owen's. The jacket I keep. This is the only other thing of his I have. Take it with you.'";
		now the navigation slate is in the Kitchen;
	otherwise:
		say "He is still holding the slate out. He is waiting for you to take it."

Rule for writing a paragraph about the navigation slate when the chapter-number is 1: say "Your father holds Owen's slate out to you."

After taking the navigation slate when the chapter-number is 1:
	say "The slate is lighter than you expected. Owen held this.[paragraph break]Your father bows his head, as he does every night. 'Maker, keep the ones who go out,' he says, 'and bring them home.'[paragraph break]You say the answer with him. Neither of you expects one back.";
	start chapter two.

Volume 5 - Ashet - The Brass Engines

To start chapter two:
	mark chapter 2 called "The Brass Engines" voiced by "Ashet";
	say "The ship comes down at last. They bring you up out of the hold in a line, by your chains, into a heat you have never felt.[paragraph break]";
	now the market-turns is 0;
	now Lord Vehn is in the Market;
	become the outlander in the Market.

Chapter 1 - The Market

The Market is a room. The printed name is "The Bond Market of Orun". "[market-look]".

To say market-look:
	if stripped is false:
		say "A square of hot stone, under a sky the colour of old brass. The sun here is small and the wrong colour. A row of stone blocks runs down the middle of the square. You stand on one of them, chained by the ankle, in the suit you were taken in.[paragraph break]Buyers walk slowly along the row. At the foot of your block a clerk sits with a ledger, beside a merchant's scale. Everyone in the square is talking. Nobody is talking to you.";
	otherwise:
		say "The square of hot stone, under the brass sky. You stand on your block in a tunic that is not yours. Your suit is in a basket by the clerk's scale.[paragraph break]Buyers walk slowly along the row. Everyone in the square is talking. Nobody is talking to you."

Stripped is a truth state that varies.
Name-asked is a truth state that varies.
Sold is a truth state that varies.
The market-turns is a number that varies.

The auction block is scenery in the Market. Understand "block" or "blocks" or "stone" or "row" or "platform" or "square" or "ring" or "chain" as the auction block. The description is "A block of stone, worn hollow on top by the feet of everyone who has stood here before you. A ring is set in it for the chain."

The brass sky is scenery in the Market. Understand "sky" or "sun" or "brass" or "heat" or "star" or "stars" as the brass sky. The description is "At home you knew the sky by heart. You could name every light in it before you could read.[paragraph break]You look up for one star that you know. The small, wrong sun is too bright to show you any. When night comes, you will not know a single one of them."

The buyers are plural-named scenery in the Market. Understand "buyer" or "crowd" or "stewards" or "steward" or "nobles" or "people" or "men" or "women" as the buyers. The description is "They walk along the blocks and stop to look at teeth and hands. They talk about you while they look at you, in a language you do not have. One of them laughs at something. It is about you. You do not know what it is."

The market clerk is a man in the Market. The market clerk is scenery. Understand "clerk" or "scribe" or "ledger" or "book" as the market clerk. The description is "A Tahlen clerk with ink on his fingers. He writes down every sale in the ledger on his knees. He has not looked at your face once."

The merchant's scale is scenery in the Market. Understand "scale" or "scales" or "pan" or "pans" or "weight" or "weights" or "sack" or "sacks" or "seed" or "grain" as the merchant's scale. The description is "A merchant's scale of brass. Sacks of seed grain wait beside one pan. A heap of little brass weights waits beside the other, to make the two sides agree."

The other lots are plural-named scenery in the Market. Understand "lots" or "lot" or "captives" or "captive" or "prisoners" or "others" or "hummer" or "slaves" as the other lots. The description is "The ones from the hold stand on the blocks along the row. The one who hummed in the dark is not humming now."

The survey suit is a wearable thing. The outlander wears the survey suit. The printed name of the survey suit is "torn suit". Understand "suit" or "clothes" or "clothing" or "overalls" or "flight" or "pressure" or "knee" as the survey suit. The description of the survey suit is "The suit you were taken in. It is torn at one knee, and stiff with the dirt of the hold. Your name is stitched over the pocket, in thread that someone at home chose for you."
The name tape is part of the survey suit. Understand "name" or "my name" or "stitching" or "thread" or "pocket" or "tape" or "label" as the name tape. The description of the name tape is "You do not need to read it. You know what it says. It is the last place in the world where your name is written down."

The plain tunic is a wearable thing. Understand "tunic" or "rough" as the plain tunic. The description is "Rough cloth, cut for someone broader. It still smells of the last person who wore it. You do not want to think about where that person is."

The basket is scenery. Understand "clothes basket" as the basket. The description is "Your suit lies in it, rolled up with the clothes of the others from the hold. The pocket with your name is turned in, face down."

Instead of taking off or dropping the survey suit: say "Not for them. Not for anyone here."
Instead of taking or touching or pulling the name tape: say "You put your hand over it. It is the only thing about you that they cannot read."
Instead of taking off or dropping the plain tunic: say "It is all you have now."
Instead of taking the merchant's scale: say "The clerk slaps your hand away without looking up."
Instead of taking the basket: say "The chain stops you a long arm's length short of it."
Instead of going nowhere in the Market: say "The chain is fixed to a ring in the block. You can step to the edge of the stone, and no further."
Instead of attacking or pulling the auction block: say "You pull at the chain. A buyer says something, and the people near him laugh."
Instead of talking to the market clerk when name-asked is false: say "The clerk does not look up."
Instead of talking to the buyers when name-asked is false: say "You speak. They look at each other and laugh. To them it is only noise."

Every turn when the location is the Market and sold is false:
	increment the market-turns;
	if the market-turns is 3:
		strip the outlander;
	otherwise if the market-turns is 4 and vehn-noticed is false:
		have Vehn notice the outlander;
	otherwise if the market-turns is 5:
		ask the name;
	otherwise if the market-turns is at least 8:
		say "[line break]They wait. You give them nothing.";
		sell the outlander.

To strip the outlander:
	now stripped is true;
	say "[line break]A steward of the market climbs up onto your block with a knife. You think it is for you. It is for the suit.[paragraph break]He cuts it up the back and peels it off you, the way you would peel a fruit. He throws it in a basket by the scale. Your name goes with it, stitched over the pocket, face down.[paragraph break]He pulls a rough tunic over your head and climbs down. It took less time than a breath.";
	now the survey suit is nowhere;
	now the outlander wears the plain tunic;
	now the basket is in the Market.

To ask the name:
	now name-asked is true;
	say "[line break]The clerk looks up from his ledger at last. He says something to the steward, and the steward turns to you and speaks slowly, in bad trade talk, as you would speak to a child.[paragraph break]'Name. World.'[paragraph break]Your name is right there. So is your world. You could SAY your name. You could SAY NOTHING."

Keeping silent is an action applying to nothing.
Understand "say nothing" or "nothing" or "keep silent" or "stay silent" or "be silent" or "silence" or "keep quiet" or "stay quiet" or "be quiet" or "say no name" or "refuse to answer" or "do not answer" or "dont answer" as keeping silent.
Report keeping silent: say "You keep your own counsel."

Instead of keeping silent when name-asked is true and sold is false:
	say "You say nothing.[paragraph break]The steward asks again, louder, as if you were deaf. You look at the brass sky over his head and say nothing again. It is the first thing on this world that is yours to decide.";
	sell the outlander.

Instead of waiting when name-asked is true and sold is false: try keeping silent.
Instead of saying no when name-asked is true and sold is false: try keeping silent.
Instead of uttering when name-asked is true and sold is false: almost say the name.
Instead of speaking when name-asked is true and sold is false: almost say the name.
Instead of talking to something when name-asked is true and sold is false: almost say the name.
Instead of saying yes when name-asked is true and sold is false: almost say the name.
Instead of claiming when name-asked is true and sold is false: almost say the name.
Instead of crediting when name-asked is true and sold is false: almost say the name.

To almost say the name:
	say "You open your mouth. Your name is there, and the name of your world, and for one moment you almost give them both.[paragraph break]Then you think of who would hear it. You think of the people who put you on that ship, and how far they would go to keep it quiet. Nobody is coming for you. Here, your name would only be one more thing for this clerk to write down and sell.[paragraph break]You close your mouth.";
	sell the outlander.

To sell the outlander:
	now sold is true;
	say "[paragraph break]The steward shrugs. The clerk makes a mark in the ledger, in the place where a name should go.[paragraph break]The bidding is short. The old Tahlen with the stick lifts one hand, and holds it up until the others stop. [if vehn-answered is true]He does not bid on anyone else. He has found what he came for. [end if]His house steward pays. The clerk puts two sacks of seed grain on one pan of the scale. On the other pan he drops little brass weights, one by one, until the two sides agree.[paragraph break]Two sacks of seed. That is what you weigh on Orun.[paragraph break]The house steward looks at the ledger, at the mark where your name is not. He picks the smallest weight off the pan and turns it in his fingers.[paragraph break]'Ashet,' he says, and he writes it down.[paragraph break]The old man does not care what the ledger says. 'Outlander,' he says, the way you would say 'you', and he turns for home. You follow the tap of his stick across the square, because the chain gives you no choice.[paragraph break]Later you learn the word. An ashet is the little weight that a merchant drops on the light side of a scale to make it come level. Alone, it is worth nothing. Nobody looks at it twice.[paragraph break]'Ashet,' the steward says at the gate of the house. You do not turn your head.[paragraph break]'Ashet,' he says at supper. You do not turn your head.[paragraph break]The next morning he says it once more, and you turn your head. You did not decide to. It is the last thing they take from you, and you hand it over yourself.[paragraph break]          *          *          *[paragraph break]The old man is Lord Vehn, a noble of the Tahlen. He has kept a star-house for sixty years, and now his eyes are going white. He cannot see the sky any more. He bought you because you looked at it.[paragraph break]His old sky-reader, Maradh, teaches you to reckon the sky by hand. You learn this new sky one star at a time, the way a child learns. It takes years.[paragraph break]Lord Vehn is not kind, at first. He works you from dusk until the sky goes grey. The first time you give him a wrong figure, he has you beaten for it, and he does not come to watch.[paragraph break]But every clear night he sits under the open dome and asks you what the sky is doing, and he listens to the answer. In the second year he stops having you beaten. In the third year he starts to ask what you think. Those nights are the first thing on Orun that you let yourself love.[paragraph break]Once, in the third year, he asks you your real name. You do not give it. He nods, as if that were an answer, and he does not ask again.[paragraph break]";
	become the outlander in the Star-House;
	say "Last night you dreamed of a storm. A wall of dust came out of the east, three nights from now. Nobody on Orun expects a storm.[paragraph break]A dream is only a dream until you check it."

Chapter 2 - The Star-House

The Star-House is a room. "A round room under a dome of wooden slats. Nothing in it thinks. The Tahlen do not trust machines that think, so they reckon the sky by hand.[paragraph break]A brass reckoning engine fills the middle of the floor, all wheels and dials, with a crank on one side. A clockwork orrery turns slowly above it. Star tables lie open on a slanted desk."

Maradh is a person in the Star-House. "[if the location is the Court]Old Maradh stands beside you and says nothing.[otherwise]Maradh, the old sky-reader, watches you from a stool by the door.[end if]". Understand "teacher" or "elder" or "stool" as Maradh. Understand "reader" or "sky-reader" as Maradh when the location is the Star-House. The description is "The oldest sky-reader in Lord Vehn's house, and your teacher. Maradh has read the heavens by hand for a lifetime. On Orun, that is honoured above almost anything."

The reckoning engine is scenery in the Star-House. Understand "brass" or "wheels" or "wheel" or "dials" or "dial" or "gears" or "machine" or "device" or "calculator" as the reckoning engine. The description is "A calculator made of brass wheels. It needs no power but your arm. You set the dials from the star tables, you turn the crank, and it reckons where the stars will stand."
The crank is part of the reckoning engine. Understand "handle" or "lever" or "wooden" as the crank. The description is "A wooden handle, worn smooth by many hands."
The orrery is scenery in the Star-House. Understand "clockwork" or "model" or "planets" or "wire" or "spheres" as the orrery. The description is "A model of the heavens in brass and wire. It has turned for longer than Lord Vehn has been alive. It ticks like a patient animal."
The star tables are plural-named scenery in the Star-House. Understand "table" or "desk" or "ink" or "book" or "books" or "figures" or "numbers" or "charts" or "chart" or "pages" or "page" or "stations" as the star tables.
The slatted dome is scenery in the Star-House. Understand "slats" or "sky" or "roof" or "ceiling" or "stars" or "heavens" or "night" as the slatted dome. The description is "At night the slats fold back, and the whole sky comes in."

Lord Vehn is a man. "[if the location is the Market]An old Tahlen with a stick stands at the foot of your block. A steward at his elbow looks at your teeth and hands for him, and tells him what he sees.[otherwise]Lord Vehn leans on his stick and waits for your answer.[end if]". The printed name of Lord Vehn is "[if sold is false]old Tahlen[otherwise]Lord Vehn[end if]". Understand "noble" or "master" or "stick" or "man" or "old" or "tahlen" or "lord" or "vehn" or "eyes" as Lord Vehn. The description is "[vehn-look]".

To say vehn-look:
	if sold is false:
		say "Very old, and dressed more plainly than the buyers around him. He leans on a stick with a brass cap. A film of white lies over both of his eyes. His steward tells him what each lot looks like, and he listens the way a man listens to a price.";
	otherwise:
		say "Lord Vehn has kept this star-house for sixty years. Now a film of white covers both of his eyes, and he can tell day from night and not much more. So he keeps you, to look at the sky for him.[paragraph break]He has no need to be kind to a bonded outlander. These days he is kind anyway. He has never once called you Ashet."

Vehn-noticed is a truth state that varies.
Vehn-answered is a truth state that varies.

To have Vehn notice the outlander:
	now vehn-noticed is true;
	say "[line break]Below you, the old Tahlen with the stick has stopped. His steward says something to him and points up. The old man tips his head back and turns his white eyes to the piece of sky where you are looking.[paragraph break]'What are you looking at?' he asks, in slow trade talk.[paragraph break]It is the first thing anyone on Orun has said to you. It is not kindness. It is the voice of a man who checks a tool before he pays for it."

After examining the brass sky when vehn-noticed is false and sold is false: have Vehn notice the outlander.

Instead of talking to Lord Vehn when the location is the Market and name-asked is false:
	if vehn-noticed is false:
		say "He has not noticed you. Nobody here has.";
	otherwise if vehn-answered is true:
		say "He has heard what he needs. He waits for the clerk.";
	otherwise:
		now vehn-answered is true;
		say "'Stars,' you say. Your voice is rough from the hold. 'I can't find any.'[paragraph break]'Not by day,' he says flatly. 'Can you count?'[paragraph break]You nod. Then you remember that he cannot see a nod. 'Yes.'[paragraph break]He turns his head to his steward. 'That one,' he says, and he does not walk on."
Instead of uttering when the location is the Market and vehn-noticed is true and name-asked is false: try talking to Lord Vehn.
Instead of speaking when the location is the Market and vehn-noticed is true and name-asked is false: try talking to Lord Vehn.

Tables-read is a truth state that varies.
Engine-run is a truth state that varies.

Instead of examining the star tables:
	if the chapter-number is not 2:
		say "Rows of figures, inked by hand.";
	otherwise:
		say "You find the eastern stars, and you copy out their stations for the next ten nights. The ink is brown with age. Someone wrote these figures long before you were born. They are still right.";
		now tables-read is true.

Instead of talking to Maradh when the chapter-number is 2:
	if engine-run is true:
		say "Maradh looks from you to Lord Vehn and says nothing. The reading is yours to answer for.";
	otherwise:
		say "'The engine has no opinions,' Maradh says. 'That is why we trust it. Read the star tables. Then turn the crank. Then tell me what you think you know.'"

Instead of pushing or pulling the crank: try turning the crank.
Instead of turning the reckoning engine: try turning the crank.
Instead of switching on the reckoning engine: try turning the crank.
Instead of using the reckoning engine: try turning the crank.
Instead of using the crank: try turning the crank.

Instead of turning the crank:
	if engine-run is true:
		say "The reading is done. The engine will not change its mind.";
	otherwise if tables-read is false:
		say "The wheels turn and the dials spin. Without figures from the star tables, they mean nothing.";
	otherwise:
		say "You set the dials from the tables and turn the crank. The wheels take a long time. Nothing on Orun is fast.[paragraph break]The engine stops. On the third night, the eastern stars dim by a fifth. That means dust in the high air. That means a storm.[paragraph break]The numbers agree with the dream.[paragraph break]Lord Vehn comes in on his stick before you have let go of the crank. Maradh must have sent for him.[paragraph break]'Well, outlander?'[paragraph break]'A storm,' you say. 'Out of the east, on the third night.'[paragraph break]'No one else has seen a storm.' He looks at you closely. 'How do you know?'[paragraph break]You could SAY I KNOW. You could SAY THE MAKER SHOWED ME.";
		now engine-run is true;
		now Lord Vehn is in the Star-House.

Instead of talking to Lord Vehn when the chapter-number is 2: say "He asked you a question. You could SAY I KNOW. You could SAY THE MAKER SHOWED ME."

Instead of crediting when the chapter-number is 2 and engine-run is true:
	say "The words are there. [italic type]The Maker showed me.[roman type] But they make you sound small, and you are tired of being small.[paragraph break]You swallow them."

Instead of claiming when the chapter-number is 2 and engine-run is true:
	say "'I know,' you say. 'I am not wrong about these things.'[paragraph break]The storm comes on the third night. Lord Vehn is delighted. He gives you the run of the star-house. He seats you near him at table, almost like a son.[paragraph break]He has a son already. His heir, Ilvesh, watches this and says nothing.[paragraph break]At a feast you tell another dream, out loud, in front of the whole house. In it, Ilvesh fails at the one thing Ilvesh most wants to do well. It comes true. Ilvesh becomes your enemy. You enjoy that.[paragraph break]Then you dream that the sun goes dark. You say so before the court of the Hierarch. The court sky-readers disagree, and you mock them, one by one.[paragraph break]Lord Vehn dies that winter.[paragraph break]At the end he sends for you, and not for Ilvesh. He asks what the sky is doing. You tell him: clear and cold, and every star where it should be.[paragraph break]'Good,' he says. 'Then I can go.'[paragraph break]He asks you one more time for your name. It is all he has ever asked of you. You feel it rise to your mouth. Then your pride answers for you, as it always does now, and you keep it.[paragraph break]He dies with his question still open. Ilvesh is lord by morning.[paragraph break]Ilvesh sells you to the salt pits.";
	start chapter three.

Volume 6 - Kit - The Wrong Coordinates

To start chapter three:
	mark chapter 3 called "The Wrong Coordinates" voiced by "Kit";
	become Kit in the Bridge.

The Bridge is a room. The printed name is "Bridge of the Mary Ellen". "The [italic type]Mary Ellen[roman type] is eleven days into the lane to Orun. The stars outside are smeared by the lane-drive.[paragraph break]The ship's console glows beside the helm. The old accident report is still in its records. The galley is aft, to the south."

The Ship Galley is south of the Bridge. The printed name of the Ship Galley is "Galley of the Mary Ellen". "A narrow galley with a table bolted to the deck. Cole is in his bunk with the door shut. Wes is asleep. The bridge is forward, to the north."

Hal is a man in the Bridge. "Hal has the helm." Understand "brother" or "half-brother" or "helmsman" as Hal. The description is "One of your half-brothers. Hal would do almost anything to avoid a hard conversation."
Rob is a man in the Ship Galley. "[if the chapter-number is 3]Rob sits at the table with a bottle and a cup.[otherwise if the chapter-number is 5]Rob sits by the door with a jug of something local.[otherwise]Rob sits against the wall. He is sober, which is worse.[end if]". Understand "bottle" or "cup" or "jug" or "drink" as Rob. Understand "brother" or "half-brother" or "eldest" as Rob when the chapter-number is 3. The description is "Your eldest half-brother. He drinks to forget something. He has done that for as long as you can remember."

The console is scenery in the Bridge. Understand "helm" or "records" or "computer" or "screen" or "controls" or "panel" or "display" or "terminal" as the console. The description is "The navigation computer. It needs an exact star-fix for every jump. Since the sun dimmed, the fixes have been harder to get. You could read the accident report on it."
The accident report is scenery in the Bridge. Understand "file" or "document" or "wreck" or "loss" or "signatures" as the accident report. The description is "[italic type]Loss of survey skiff, with one hand.[roman type] The report is twenty years old, and all four of your half-brothers signed it. It says that Owen's skiff broke up in the Carrow survey field. Carrow is nine days out from Haverhill."

The smeared stars are plural-named scenery in the Bridge. Understand "star" or "lane" or "lane-drive" or "outside" or "window" or "viewport" or "space" as the smeared stars. The description is "The lane-drive pulls every star into a streak. Nobody can take a fix by eye in here."

The galley table is scenery in the Ship Galley. Understand "bench" as the galley table. The description is "Steel, bolted down, and scratched by twenty years of meals."
The bunk door is scenery in the Ship Galley. Understand "bunks" or "cabin" or "cole" or "cole's" or "wes" as the bunk door. The description is "Shut. Cole wants no company tonight. Wes sleeps behind the next one."
Instead of opening or attacking the bunk door: say "You knock. Nobody answers."

Understand "galley" as south when the location is the Bridge.
Understand "bridge" as north when the location is the Ship Galley.

Slate-read is a truth state that varies.
Report-read is a truth state that varies.
Mismatch-known is a truth state that varies.
Hal-asked is a truth state that varies.
Rob-asked is a truth state that varies.

To check the mismatch:
	if slate-read is true and report-read is true and mismatch-known is false:
		now mismatch-known is true;
		say "[line break]They do not match.[paragraph break]The slate says Owen was four hours from home. The report says nine days. And a slate does not guess. It logs where its pilot has been.[paragraph break]Your brothers signed that report."

After examining the navigation slate when the chapter-number is 3:
	now slate-read is true;
	check the mismatch.

After examining the accident report when the chapter-number is 3:
	now report-read is true;
	check the mismatch.

Instead of comparing the navigation slate to something when the chapter-number is 3 and the location is the Bridge:
	if mismatch-known is true:
		say "You have looked twice. They still do not match.";
	otherwise:
		say "You hold the slate up next to the console. The slate's last fix is a dead rock off the mouth of the Haverhill lane, four hours from home. The report puts the wreck in the Carrow survey field, nine days out.";
		now slate-read is true;
		now report-read is true;
		check the mismatch.
Instead of comparing something to the navigation slate when the chapter-number is 3 and the location is the Bridge: try comparing the navigation slate to the noun.

To check the brothers:
	if hal-asked is true and rob-asked is true:
		say "[line break]Nobody on the [italic type]Mary Ellen[roman type] will talk about it. You put the slate in your pocket and keep it there. Ten days later, the ship comes out of the lane at Orun.";
		start chapter four.

Instead of talking to Hal when the chapter-number is 3:
	if mismatch-known is false:
		say "'Eleven days in,' Hal says. 'The lane is holding. Go and bother someone else.'";
	otherwise:
		say "You show Hal the slate. 'His last fix is nowhere near Carrow.'[paragraph break]Hal looks at it for one second. 'Old slates drift,' he says. 'Did you check the coolant on number two? Go and check it.'[paragraph break]He does not look at you again.";
		now hal-asked is true;
		check the brothers.

Instead of talking to Rob when the chapter-number is 3:
	if mismatch-known is false:
		say "'Sit down or go away,' Rob says, not unkindly. He has a bottle and a cup, and he is using both.";
	otherwise:
		say "You put the slate on the table in front of Rob. 'Owen was four hours from home, Rob. Not nine days.'[paragraph break]Rob looks at the slate for a long time. Then he fills his cup and drinks it, and fills it again.[paragraph break]He does not answer. He does not say you are wrong.";
		now rob-asked is true;
		check the brothers.

Volume 7 - Ashet - The Silence

To start chapter four:
	mark chapter 4 called "The Silence" voiced by "Ashet";
	become the outlander in the Salt Pit.

The Salt Pit is a room. "The salt pits. White walls, white floor, white dust in your lungs. You cut salt from the first bell to the last, and at night you lie down where you stopped.[paragraph break]The dreams ended on the day the gate shut behind you. That was six salt-seasons ago. Everyone says the Maker has gone silent. Now the Maker is silent to you too.[paragraph break]An old digger lies against the wall near you and breathes badly. A sharp stone lies by your hand. Overhead, the pit is open to the night sky."

The old digger is a person in the Salt Pit. The old digger is scenery. Understand "sick" or "worker" or "miner" or "breath" or "hand" as the old digger. The description is "An outlander like you, though not of your people. The digger is old, and worn down to very little. Each breath sounds like work."
The sharp stone is scenery in the Salt Pit. Understand "rock" or "flake" or "edge" or "tool" or "shard" as the sharp stone. The description is "A flake of hard rock with one good edge. It will mark salt."
The salt wall is scenery in the Salt Pit. Understand "walls" or "floor" or "ground" or "pit" or "dust" or "white" or "scratches" or "marks" or "rows" as the salt wall. The description is "[if reckoned is true]Rows of scratches, one row for each night. They are the stations of the stars, kept by hand.[otherwise]Bare salt. It would take a mark, if you had something to say.[end if]".
The night sky is scenery in the Salt Pit. Understand "stars" or "star" or "heavens" or "constellations" or "dark" as the night sky. The description is "The stars are where they should be. You still know every one of them. You could RECKON them on the wall with the stone, as Maradh taught you. Nobody here would ask you to."

Self-prayed is a truth state that varies.
Others-prayed is a truth state that varies.
Reckoned is a truth state that varies.

Instead of taking the sharp stone: say "You close your hand on it. It is the only tool here that is yours."
Instead of talking to the old digger: say "The digger has no breath to spare for talk. A hand finds your sleeve and holds on."
Instead of going nowhere in the Salt Pit: say "The gate is shut. Nobody comes back from the salt."

To pray for the others:
	if others-prayed is true:
		say "You pray for them again. It is easier the second time.";
	otherwise:
		say "This time you leave yourself out of it.[paragraph break]You pray for the old digger's breath. You pray for the ones who cut the night shift. You pray for the gate guard, who coughs. You pray for Lord Vehn, wherever the dead of this world go. He asked you for your name twice, and twice you kept it from him.[paragraph break]None of it is about you. No answer comes.[paragraph break]The digger's grip on your sleeve eases. You both sleep.";
		now others-prayed is true;
		check the pit.

Instead of praying when the location is the Salt Pit:
	if self-prayed is false:
		say "You ask why. You ask what the dreams were for, if they were only going to end here. You ask whether you were ever chosen at all.[paragraph break]Nothing answers.[paragraph break]Afterwards you notice something. Every word of that prayer was about you.";
		now self-prayed is true;
	otherwise:
		pray for the others.

Instead of praying for something when the location is the Salt Pit:
	if the noun is the outlander:
		try praying;
	otherwise:
		pray for the others.

To reckon the sky:
	if reckoned is true:
		say "Tonight's row is already cut. The count is true.";
	otherwise:
		say "You take the stone and scratch tonight's stations into the salt wall, under the rows from other nights. Nobody asked you to keep the count. It is the one honest thing you have left.[paragraph break]You see now that the sky was never yours. Only the counting was.";
		now reckoned is true;
		check the pit.

Instead of reckoning when the location is the Salt Pit: reckon the sky.
Instead of scratching something when the location is the Salt Pit: reckon the sky.
Instead of attacking or cutting the salt wall: reckon the sky.
Instead of using the sharp stone: reckon the sky.

To check the pit:
	if reckoned is true and others-prayed is true:
		say "[line break]That night the dream comes back.[paragraph break]A sun flares white. Then the same sun goes dark. Then there is grain, and people kneel in it.[paragraph break]You wake, and you check the dream against the scratches on the wall. The numbers agree. You do not shout it across the pit. You say [italic type]thank you[roman type] to the dark, and you go back to cutting salt.[paragraph break]Some time later the sun flares. Then it dims, exactly as you told the court it would. The court sky-readers are disgraced. And old Maradh remembers an outlander with a loud mouth and a true reading.[paragraph break]Maradh comes to the pit gate with the seal of the Hierarch.";
		now Maradh is in the Court;
		move the player to the Court;
		say "'Outlander,' the interpreter says. 'You told this court that the sun would go dark. This court laughed. Now the sun has done it. The Hierarch asks: how did you know?'[paragraph break]You could SAY I KNOW. You could SAY THE MAKER SHOWED ME."

The Court is a room. The printed name is "The Court of the Hierarch". "The Hierarch of Orun sits on a high seat, behind a veil, and speaks through an interpreter. Great officials always do. The court sky-readers stand along one wall with their eyes on the floor.[paragraph break]You are still white with salt."

The Hierarch is a person in the Court. The Hierarch is scenery. Understand "ruler" or "veil" or "seat" or "throne" as the Hierarch. The description is "You keep your eyes down, as the law asks. You see the edge of a veil and no more."
The court sky-readers are plural-named scenery in the Court. Understand "readers" or "reader" or "astronomers" or "officials" as the court sky-readers. The description is "You mocked them once, one by one, in this room. They were wrong about the sun. You were wrong about nearly everything else."
The court interpreter is a person in the Court. The court interpreter is scenery. Understand "translator" as the court interpreter. The description is "The interpreter carries the Hierarch's words down and yours up."

Instead of talking to something when the location is the Court: say "The Hierarch asked how you knew. You could SAY I KNOW. You could SAY THE MAKER SHOWED ME."
Instead of kneeling when the location is the Court: say "You are already on your knees."

Instead of claiming when the location is the Court:
	say "[italic type]I know.[roman type] The words come up as easily as they ever did.[paragraph break]They are the words that put you in the pit. You close your mouth on them."

Instead of crediting when the location is the Court:
	say "'The reading is not mine,' you say. 'The Maker showed me. I only checked the numbers.'[paragraph break]A sound goes round the court. The Tahlen think the faith of the outlanders is quaint. But the Hierarch leans forward and speaks for a long time.[paragraph break]'The Hierarch puts the stores of Orun in your hands,' the interpreter says. 'You will be Warden. If the sun is going dark, fill the vaults.'[paragraph break]So you do. You take the veil of office. You marry Ivra, an archivist, who knows where every ledger on Orun is kept. And for years you fill the stone seed-vaults with hardy grain from the open fields.";
	start chapter five.

Volume 8 - Kit - The Warden

To start chapter five:
	mark chapter 5 called "The Warden" voiced by "Kit";
	say "The [italic type]Mary Ellen[roman type] waits in orbit for nine days, among forty other famine ships. A Tahlen steward comes aboard and drills the crew in how to kneel. Every human crew gets the same lesson.[paragraph break]You expected a poor world. Orun is brass and stone, and machines turned by hand. None of it thinks. All of it works. At home, nothing works.[paragraph break]Rob is too drunk to be let in. So four of you go before the Warden of the Stores, in your grey pressure coats: Cole, Hal, Wes and you.[paragraph break]";
	now Rob is in the Lodging House;
	now the brothers are in the Hall;
	become Kit in the Hall.

The Hall is a room. The printed name is "The Hall of Petition". "[hall-look]".

To say hall-look:
	if the chapter-number is 5:
		say "A long hall of stone. At the far end, on a high seat, sits the Warden of the Stores. No other official on Orun can give you grain.[paragraph break]The Warden wears a veil of office and speaks only through an interpreter. Your speech collar can manage trade talk. It gives you nothing of the Tahlen high speech.[paragraph break]Your brothers are already on their knees. A steward looks at you and taps the floor with a staff.";
	otherwise if the chapter-number is 8:
		say "The hall of petition, at first light. You sit on the high seat, behind your veil.[paragraph break]The petitioners have been brought in. They kneel in a row below you, in grey coats, with their faces down and in shadow. You have seen this before. You saw it a long time ago, in the hold of a ship.[paragraph break][if the Tahlen interpreter is in the Hall]Your interpreter stands at your right hand. [end if][if the guards are in the Hall]Guards stand at the doors.[end if]";
	otherwise if the chapter-number is 9:
		say "The hall of petition, at first light. You kneel on the stone with your brothers, eyes down. Cole is at the end of the row, very straight.";
	otherwise if final-scene is true:
		say "The hall of petition. You sit on the high seat, as protocol demands. The stewards stand along the walls. Ivra waits by the door.[paragraph break]Your father kneels on the stone below you, with his eyes down. He holds a boy's flight jacket in both hands.";
	otherwise:
		say "The hall of petition. Your veil is in your hand.[paragraph break]Your brothers kneel in front of you: Rob, Hal, Wes and Cole. And Kit, who looks straight at your face, against every rule of the place."

The Warden is a person in the Hall. The Warden is scenery. Understand "veil" or "mesh" or "official" or "seat" or "throne" or "robe" or "hem" or "face" as the Warden.
The Tahlen interpreter is a person in the Hall. The Tahlen interpreter is scenery. Understand "translator" as the Tahlen interpreter. The description is "The interpreter turns the high speech into trade talk, and back again."
The guards are plural-named scenery in the Hall. Understand "guard" or "doors" or "door" or "soldiers" or "soldier" or "sentries" as the guards. The description is "Tahlen guards, one at each door."
The steward is scenery in the Hall. Understand "staff" or "stewards" or "attendant" as the steward. The description is "A Tahlen steward with a staff of office. The staff is for tapping the floor."

The brothers are plural-named scenery. The printed name of the brothers is "your brothers". Understand "cole" or "hal" or "wes" or "brother" or "half-brothers" or "half-brother" or "family" or "siblings" or "my" as the brothers. The description is "[brothers-look]".
Understand "kit" or "rob" as the brothers when the chapter-number is 10.

To say brothers-look:
	if the location is the Lodging House and the chapter-number is 5:
		say "Cole, Hal and Wes sit in the back, apart from each other. None of them talks.";
	otherwise if the chapter-number is 5:
		say "Cole, Hal and Wes, in a row, with their eyes down. Cole is the hardest of them, and even Cole is on his knees.";
	otherwise if the chapter-number is 7:
		say "Hal cannot sit still. Wes will not look at you. Rob is sober. Cole stands by the wall with his arms folded, and he has not said one word all night.";
	otherwise if the chapter-number is 9:
		say "They kneel beside you with their eyes down. Cole kneels like someone who waits for a blow.";
	otherwise:
		say "Your brothers. They are older than the faces you kept. Cole has not lifted his head. Kit has not lowered his."

Kit-knelt is a truth state that varies.

Instead of doing something other than looking, examining, kneeling or kneeling before when the location is the Hall and the chapter-number is 5 and kit-knelt is false:
	say "The steward taps the floor again, harder. You are meant to kneel."

Instead of examining the Warden when the player is Kit:
	if the chapter-number is 9:
		say "You look up.[paragraph break]A man in the robe of a Warden, with the veil in his hand. There is grey in his hair. And his face is one you have only kept in pieces: a boy at the kitchen table, sure of everything, with a dream to tell.[paragraph break]All the pieces fit.[paragraph break]'Owen,' you say.";
		start chapter ten;
	otherwise:
		say "You start to lift your eyes. Cole's hand closes on your arm. 'Eyes down,' he says.[paragraph break]To look an official in the face is a serious insult here. You see the hem of a robe, and the edge of a veil of woven mesh. That is all."

Instead of kneeling when the location is the Hall and the chapter-number is 5:
	now kit-knelt is true;
	say "You kneel beside Cole and put your eyes on the stone.[paragraph break]The Warden speaks, low, through the veil. The mesh flattens the voice, and your collar makes nothing of the high speech. The interpreter turns it into trade talk.[paragraph break]'The Warden asks: how many brothers are you?'[paragraph break]'Five,' Cole says. 'Four of us are here.'[paragraph break]'The Warden asks: are any missing?'[paragraph break]It is a strange question to ask a famine crew. Cole does not move.[paragraph break]'One died,' he says.[paragraph break]The Warden is silent for a long time. Then come a few short words.[paragraph break]'The Warden grants nothing today. You will wait.'[paragraph break]A steward walks you out through a side door, into the old city. Cole, Hal and Wes go back to the lodging without a word. You do not follow them.[paragraph break][italic type]Are any missing?[roman type] You have Owen's slate in your pocket, and a fix that does not match.";
	now the brothers are in the Lodging House;
	move the player to the Street.

The Street is a room. The printed name is "The Street of Scribes". "A street in the old city of Orun. Scribes sit at stalls on both sides, with ink and brass pens. One of them tells you, through your collar, that Orun writes everything down on paper: every cargo, every sale, every bond.[paragraph break]The paper archive is to the east. The bond-houses are to the west. The lodging for petitioners is to the south. The hall of petition is behind you, to the north."

Instead of going north in the Street: say "The stewards turn you back at the door. The Warden will send for you."
Instead of going nowhere in the Street: say "You do not know the old city well enough to wander. The archive is east, the bond-houses are west, and the lodging is south."

The scribes are plural-named scenery in the Street. Understand "scribe" or "stalls" or "stall" or "pens" or "pen" or "ink" or "writers" or "writer" or "clerks" or "clerk" or "people" as the scribes.

Understand "archive" as east when the location is the Street.
Understand "bond-house" or "bond-houses" or "bondhouse" or "bondhouses" as west when the location is the Street.
Understand "lodging" as south when the location is the Street.
Understand "hall" as north when the location is the Street.
Understand "street" as west when the location is the Archive.
Understand "street" as east when the location is the Bond-House.
Understand "street" as north when the location is the Lodging House. The description is "They write by hand, fast and small. Nothing here can be wiped."
Instead of talking to the scribes: say "'Paper keeps what it is given,' a scribe says through your collar. 'If it happened on a lane to Orun, it is in the archive.'"

The Archive is east of the Street. The printed name of the Archive is "The Paper Archive". "Shelves of ink ledgers go up to the ceiling. Paper cannot be wiped, and it cannot be hacked. The Tahlen like that about it.[paragraph break]One long shelf holds the ledgers of the hull-ship traders, who buy and sell bonded outlanders along the lanes. They are written in trade script, and your collar can read trade script to you. The street is back to the west."

The trader ledgers are plural-named scenery in the Archive. Understand "ledger" or "shelf" or "shelves" or "slaver" or "slavers" or "hull-ship" or "entry" or "entries" or "paper" or "papers" or "book" or "books" or "records" or "traders" or "trader" or "pages" or "archive" as the trader ledgers.

Ledger-found is a truth state that varies.
Bondsman-told is a truth state that varies.

Instead of examining or searching or opening or taking the trader ledgers:
	if ledger-found is true:
		say "You read the entry again. It has not changed. Paper keeps what it is given.";
	otherwise:
		say "You do not know what to look for. So you look for the two things you have: the fix on Owen's slate, and the week he died.[paragraph break]It takes most of the afternoon. Then your collar reads an entry aloud, in its flat voice.[paragraph break][italic type]One human boy. Taken from a survey skiff off the mouth of the Haverhill lane. Sold at Orun market.[roman type][paragraph break]The date is the week Owen died. The position is the fix on his slate.[paragraph break]There was no wreck. Someone sold him.[paragraph break]If he was bonded on Orun, the bond-houses may know of him. They are west of the street.";
		now ledger-found is true.

The Bond-House is west of the Street. "A low stone house where old bondspeople wait out their last years. Most of them are not human. One is: an old man who sits by the stove with a blanket over his knees. The street is back to the east."

The old bondsman is a man in the Bond-House. The old bondsman is scenery. Understand "man" or "human" or "elder" or "blanket" or "bondspeople" or "people" as the old bondsman. The description is "He is a human, very old, and bent by a lifetime of work for other people. His eyes are still sharp."
The stove is scenery in the Bond-House. Understand "fire" or "iron" or "oven" or "heater" as the stove. The description is "An iron stove, fed by hand."

Instead of talking to the old bondsman:
	if ledger-found is false:
		say "'Sit, if you like,' the old man says in trade talk. He seems glad of a human face.[paragraph break]You do not know yet what you would ask him.";
	otherwise if bondsman-told is true:
		say "'The salt pits,' he says again. 'I am sorry, son.'";
	otherwise:
		say "You ask him about a human boy who was sold in the market twenty years ago. A boy from Haverhill.[paragraph break]'Haverhill.' He nods slowly. 'There was one. A proud boy. He talked as if he knew what the sky would do next, and he told everyone so. The great houses do not keep a bondsman like that for long.'[paragraph break]He pulls the blanket higher.[paragraph break]'They sent him to the salt pits. Nobody comes back from the salt. He died there, years ago.'[paragraph break]You thank him. You do not remember that you walked out.[paragraph break]So Owen lived, for a while. Then he died after all, in a pit, among strangers.";
		now bondsman-told is true;
		move the player to the Street.

The Lodging House is south of the Street. The printed name of the Lodging House is "The Lodging for Petitioners". "[if the chapter-number is 5]A bare stone room that the Tahlen keep for petitioners. Cole, Hal and Wes are in the back, and they are not talking. The street is to the north.[otherwise]The lodging, late at night. One lamp burns. All five of you are here, and nobody has slept.[end if]"

The lamp is scenery in the Lodging House. Understand "light" or "oil" or "grille" or "grill" or "vent" or "brass" or "wall" as the lamp. The description is "An oil lamp. Above it, in the wall, is a small brass grille. You take it for a vent."

Instead of talking to Rob when the chapter-number is 5:
	if bondsman-told is true:
		say "You sit down across from Rob and tell him all of it. The slate. The ledger. The old man by the stove. The salt pits.[paragraph break]Rob listens with his eyes shut. When you finish, he is quiet for so long that you think he is asleep.[paragraph break]'We didn't kill him,' he says.[paragraph break]That is all he will say. He says it twice more, to the jug.";
		start chapter six;
	otherwise if ledger-found is true:
		say "You start to tell Rob about the ledger. 'Leave it, Kit,' he says, and he drinks.[paragraph break]You cannot leave it. The bond-houses are west of the street.";
	otherwise:
		say "'Go and see the city,' Rob says. 'One of us should.' He is drunk, but then he usually is."

Volume 9 - Ashet - The Petitioners

To start chapter six:
	mark chapter 6 called "The Petitioners" voiced by "Ashet";
	become the outlander in the Study.

The Study is a room. The printed name is "The Warden's Study". "Your study, above the stone seed-vaults. From the window you can see the vault doors, and the wells that keep them cool.[paragraph break]Your veil of office hangs on its stand. The day's petitions wait on the desk. A brass speaking-grille is set in the wall by the door. The great houses of Orun are full of them."

The veil of office is scenery in the Study. Understand "stand" or "mesh" or "cloth" as the veil of office. The description is "Woven mesh. It hides your face and flattens your voice. Behind the veil, and behind an interpreter, a Warden is an office and not a person. On some days you have been glad of that."
Instead of taking or wearing the veil of office:
	if the location is the Study:
		say "Not yet. The veil is for the hall.";
	otherwise if the chapter-number is 8:
		say "You already wear it. For a little longer.";
	otherwise:
		say "You have hidden behind it for long enough."
The study window is scenery in the Study. Understand "vaults" or "vault" or "wells" or "well" or "doors" or "grain" or "outside" or "view" or "glass" as the study window. The description is "Deep vaults, cooled by well water, full of hardy grain from the open fields. They need no power. You filled them for years against a dark sun, and the dark sun came."
The petitions are plural-named scenery in the Study. Understand "petition" or "desk" or "list" or "names" or "name" or "ships" or "ship" or "papers" or "paper" or "letters" or "requests" or "documents" or "pile" as the petitions.
The speaking-grille is scenery in the Study. Understand "grille" or "grill" or "grate" or "vent" or "speaking" or "speaker" or "brass" or "tube" or "tubes" or "pipe" or "wall" as the speaking-grille. The description is "A brass tube that carries sound through the walls. This one runs down to the lodging for petitioners. You could LISTEN at it."

Petitions-read is a truth state that varies.
Grille-heard is a truth state that varies.

Instead of examining or taking or searching the petitions:
	if petitions-read is true:
		say "You do not need to read the name again.";
	otherwise:
		say "Forty famine ships wait in orbit. Each has sent a petition. Each petition gives the name of a ship and of its world.[paragraph break]You read down the list with one finger. Halfway down, the finger stops.[paragraph break]It is the name of a ship. You have not let yourself say that name for more years than you have counted. You do not say it now.[paragraph break]You make that ship wait. Then you send for its crew. You sit behind your veil while they kneel, and you ask them questions that have nothing to do with grain.[paragraph break]Days later you send for them again. Through your interpreter, you offer grain enough for their whole world. Then you name the bond-price. Under Tahlen law, a debt between peoples can be paid with a life in service. One of them must stay on Orun, bonded, for good. You give them one night to choose.[paragraph break]It is night now. They are in the lodging. The grille by the door carries sound from that room.";
		now petitions-read is true.

To hear the grille:
	if petitions-read is false:
		say "The grille carries only the ordinary sounds of the house. The petitions on your desk still wait to be read.";
	otherwise if grille-heard is true:
		say "They still argue. You know what part of you wants for them, and you do not like it. You could PRAY.";
	otherwise:
		say "You put your ear to the brass. Their voices come up the tube, thin and flat.[paragraph break]One of them wants to draw lots. Another says the youngest should stay, because he has no family of his own. Then the youngest speaks. He says he will do it.[paragraph break]You find that your hand is tight on the grille.[paragraph break]Part of you wants them to suffer. You are surprised how large that part is.";
		now grille-heard is true.

Instead of listening when the location is the Study: hear the grille.
Instead of using the speaking-grille: hear the grille.
Instead of talking to the speaking-grille: say "The grille carries sound both ways. You keep silent."

Instead of praying when the location is the Study:
	if grille-heard is false:
		say "You pray, as you do every night. No answer comes. You stopped needing one at once a long time ago.";
	otherwise:
		say "You pray. This time you do not ask for a reading. You tell the Maker plainly what your pride wants, and that you do not like it.[paragraph break]No answer comes. You stay at the grille.";
		start chapter seven.

Volume 10 - Kit - Cole

To start chapter seven:
	mark chapter 7 called "Cole" voiced by "Kit";
	say "The Warden sent for you again. This time there was an offer: grain for all of Haverhill, carried in Tahlen ships.[paragraph break]And there was a price. Under Tahlen law, the interpreter said, a debt between peoples is paid with a life. One of you stays on Orun, bonded, until he dies. You have one night to choose who.[paragraph break]";
	now the brothers are in the Lodging House;
	become Kit in the Lodging House;
	say "'Lots,' Hal says. 'We draw lots. That is fair.'[paragraph break]'It should be Kit,' Wes says. He does not look at you. 'The rest of us have families of our own. Kit has none.'[paragraph break]Nobody argues. They wait for you.[paragraph break]You think of the sunfarm towers, which go dark one by one. You think of your father at the kitchen table.[paragraph break]Will you stay? (YES or NO.)"

Instead of going when the chapter-number is 7: say "Not tonight. Not until this is decided."
Instead of talking to something when the chapter-number is 7: say "They have said what they think. They wait for your answer. (YES or NO.)"

Instead of saying no when the chapter-number is 7:
	say "You open your mouth to say no.[paragraph break]Then you think of tower six. You think of your father, who says the prayers to a silence. [italic type]No[roman type] will not feed anyone."

Instead of saying yes when the chapter-number is 7:
	say "'I will stay,' you say. 'For Haverhill.'[paragraph break]'No.'[paragraph break]It is Cole. He has come away from the wall.[paragraph break]'Not him. Not the one of us who did nothing.'[paragraph break]He looks at each of them, and then at you.[paragraph break]'Owen did not die at Carrow. There was no wreck. He was our father's favourite, and he told his dreams at breakfast, and I hated him for both. A hull-ship was at the lane mouth, bound for Orun. I planned it. We sold him to that ship. Then we sank his skiff and wrote the report, and all four of us signed it.'[paragraph break]Rob has his face in his hands. Hal and Wes look at the floor.[paragraph break]'He was a boy,' Cole says. 'I have known that every day for twenty years. The debt is mine. I will stay.'[paragraph break]You think of the old man by the stove. [italic type]He died in the salt pits.[roman type] You find that you have nothing at all to say to your brother.[paragraph break]In the wall above the lamp there is a small brass grille. You took it for a vent.";
	start chapter eight.

Volume 11 - Ashet - The Confession

To start chapter eight:
	mark chapter 8 called "The Confession" voiced by "Ashet";
	now the Warden is nowhere;
	now the brothers are nowhere;
	now the petitioners are in the Hall;
	now the steward is nowhere;
	now the veil of office is in the Hall;
	become the outlander in the Hall;
	say "You heard every word.[paragraph break]Protocol says that your next words must pass through the interpreter. You find that you want nobody between you and them. You could DISMISS the interpreter, and the guards."

The petitioners are plural-named scenery. Understand "petitioner" or "crew" or "coats" or "coat" or "grey" or "figures" or "figure" or "row" or "them" or "men" or "people" or "strangers" as the petitioners. The description is "Grey coats, worn at the cuffs. One of the petitioners shakes. The hard one, at the end of the row, kneels very straight, like someone who waits for a blow. The youngest keeps his eyes on the stone."

Instead of talking to the petitioners when the chapter-number is 8: say "Not through the veil, and not through another mouth. Send the interpreter and the guards away first."
Instead of talking to the Tahlen interpreter when the chapter-number is 8: say "The interpreter waits for your words. You do not want to give them to the interpreter. You could DISMISS the interpreter."

To check the hall:
	if the Tahlen interpreter is nowhere and the guards are nowhere:
		say "[line break]The hall is empty now, except for you and the people on their knees.[paragraph break]You stand up. You put your hands to the veil.";
		start chapter nine.

Instead of dismissing the Tahlen interpreter when the chapter-number is 8:
	say "You raise one hand. The interpreter looks at you for a moment, then bows and goes.";
	now the Tahlen interpreter is nowhere;
	check the hall.

Instead of dismissing the guards when the chapter-number is 8:
	say "You raise one hand toward the doors. The guards look at each other. Then they go, and the doors close behind them.";
	now the guards are nowhere;
	check the hall.

Instead of clearing the hall when the chapter-number is 8:
	say "You raise one hand. The interpreter looks at you for a moment, then bows and goes. The guards look at each other. Then they go too, and the doors close behind them.";
	now the Tahlen interpreter is nowhere;
	now the guards are nowhere;
	check the hall.

Instead of dismissing the petitioners when the chapter-number is 8: say "No. You have waited too long for this."

Volume 12 - Kit - The Unveiling

To start chapter nine:
	mark chapter 9 called "The Unveiling" voiced by "Kit";
	now the petitioners are nowhere;
	now the veil of office is nowhere;
	now the Warden is in the Hall;
	now the brothers are in the Hall;
	become Kit in the Hall;
	say "The Warden raises a hand. The interpreter bows and leaves. Then the guards leave too. Hal makes a small sound. This is not how it goes.[paragraph break]You hear the Warden stand. You hear steps come down from the high seat. Then you hear mesh, as it is lifted.[paragraph break]'You told me one brother died.'[paragraph break]There is no interpreter. Your collar is silent. The words are in the accent of Haverhill, worn a little by twenty years of another language.[paragraph break][italic type]Eyes down,[roman type] the stewards taught you. You could LOOK AT THE WARDEN anyway."

Instead of looking up when the chapter-number is 9: try examining the Warden.
Instead of looking up when the chapter-number is 5 and the location is the Hall: try examining the Warden.
Instead of kneeling when the chapter-number is 9: say "You are already on your knees."
Instead of talking to something when the chapter-number is 9: say "You do not trust your voice. You could LOOK AT THE WARDEN first."
Instead of going when the chapter-number is 9: say "You cannot move."

Volume 13 - Owen - The Choice

Final-scene is a truth state that varies.
Bond-warned is a truth state that varies.

To start chapter ten:
	mark chapter 10 called "The Choice" voiced by "Owen";
	now the Warden is nowhere;
	now the printed name of the outlander is "Owen";
	now the outlander is proper-named;
	now the veil of office is in the Hall;
	become the outlander in the Hall;
	say "Your name. Nobody has said it in twenty years. Ashet was the name of a tool, and then of an office. This one is yours.[paragraph break]Kit was six years old. The others have not lifted their heads. Cole speaks to the floor.[paragraph break]'The debt is mine. Take me, and send them home with the grain.'[paragraph break]Under Tahlen law you could do more than that. You could bond all of them tonight, with one word. Your pride wants it. Your pride wants chains.[paragraph break]But the dream showed them on their knees. It never showed chains.[paragraph break]You can FORGIVE them. You can BOND them."

Instead of talking to something when the chapter-number is 10 and final-scene is false: say "They wait for one word from you. You can FORGIVE them. You can BOND them."

Instead of bonding when the chapter-number is 10 and final-scene is false:
	if bond-warned is false:
		now bond-warned is true;
		say "You get as far as the first word of the order.[paragraph break]Kit still looks at you. He was six. He kept your face for twenty years, in pieces.[paragraph break]Is this what you were shown? (Type BOND again if you mean it.)";
	otherwise:
		say "You say the word.[paragraph break]The guards come back in. Cole holds out his wrists before anyone asks him to. Kit does not look away from your face, and you find that you cannot look at his.[paragraph break]The grain ships sail for Haverhill, as you promised. You have your brothers where your pride wanted them. You go back behind the veil.[paragraph break]That night the dream comes one more time: the grain, and the kneeling figures. Then nothing comes, and the nothing does not sound like peace.";
		end the story saying "You have your chains".

Instead of forgiving when the chapter-number is 10 and final-scene is false:
	say "It costs you. You did not know how much you were owed until now, when you set it down: twenty years, a name, a father. You set it down anyway.[paragraph break]'Get up,' you say. 'All of you. There is no bond-price. I was shown you on your knees. I was never shown you in chains.'[paragraph break]Cole does not get up for a long time. Kit gets up first and crosses the floor to you. That is the end of protocol in your hall for one day.[paragraph break]          *          *          *[paragraph break]Kit goes home on a Tahlen grain ship. It is a hull-ship, older than his colony, kept alive by hand. Its hold is full. Word of you goes ahead of him by post-beacon and takes weeks to arrive. He tells your father in person anyway.[paragraph break]Then your father comes to Orun.[paragraph break]He is old. He has brought your flight jacket. And he is a petitioner in the hall of the Warden of the Stores, and the stewards have drilled him. So he kneels.";
	now final-scene is true;
	now the brothers are nowhere;
	now Walter is in the Hall;
	now Walter is scenery;
	now the flight jacket is in the Hall;
	now the steward is in the Hall;
	say "[line break]";
	try looking;
	say "Protocol says that the Warden stays on the high seat. You could STAND."

To end well:
	say "You break every rule of your office.[paragraph break]You get up from the high seat. You go down the steps, past the stewards, and you take your father by both arms and lift him to his feet.[paragraph break]He says your name. Then he says a piece of the old prayer, the one you both learned at the same kitchen table. You say the answer.[paragraph break]Ivra watches from the door. Orun is her world, and for twenty years it has been yours. Which world is home is a question for another day.[paragraph break]That night, for the first time in twenty years, you sleep and do not dream.[paragraph break]You do not know if the dreams were the Maker or your own mind. You never did. But this silence is not the silence of the salt pits.[paragraph break]You decide that it sounds like peace.";
	end the story finally saying "The End".

Instead of exiting when final-scene is true: end well.
Instead of going when final-scene is true: end well.
Instead of taking or kissing or touching or talking to Walter when final-scene is true: end well.
Instead of taking the flight jacket when final-scene is true: end well.
Instead of forgiving when final-scene is true: say "That is done. Your father is on his knees in front of you. You could STAND."
Instead of kneeling when final-scene is true: end well.

Ivra is a woman. Ivra is scenery. The description is "Ivra, archivist of Orun, and your wife. She knows who the old man is. She waits to see what you will do."

Before looking when final-scene is true and Ivra is nowhere: now Ivra is in the Hall.

Volume 14 - Hints

Carry out hinting:
	if the location is the Field of Grain:
		say "Try to SPEAK to the figures.";
	otherwise if the location is the Hold:
		say "You can do little here. You could PRAY, or WAIT.";
	otherwise if the location is the Market:
		if name-asked is false:
			if vehn-noticed is true and vehn-answered is false:
				say "Someone spoke to you. You could answer the OLD MAN: TALK TO him.";
			otherwise:
				say "You can do little here. LOOK at what is around you, or WAIT.";
		otherwise:
			say "SAY your name, or SAY NOTHING.";
	otherwise if the chapter-number is 1:
		if the walter-talk is less than 2:
			say "TALK TO your FATHER. He has more than one thing to say.";
		otherwise:
			say "TAKE the SLATE.";
	otherwise if the chapter-number is 2:
		if tables-read is false:
			say "Check the dream. First READ the star TABLES.";
		otherwise if engine-run is false:
			say "TURN the CRANK of the reckoning engine.";
		otherwise:
			say "Lord Vehn asked how you know. SAY I KNOW, or SAY THE MAKER SHOWED ME. You are proud, at this point in your life.";
	otherwise if the chapter-number is 3:
		if mismatch-known is false:
			say "EXAMINE the SLATE, and EXAMINE the REPORT on the bridge console.";
		otherwise:
			say "Ask your brothers about it. TALK TO HAL on the bridge, and TALK TO ROB in the galley, to the south.";
	otherwise if the location is the Salt Pit:
		if reckoned is false:
			say "Keep the count of the sky, though nobody asks you to. RECKON, or SCRATCH the WALL.";
		otherwise:
			say "PRAY. Then PRAY again, for someone who is not you.";
	otherwise if the location is the Court:
		say "SAY I KNOW, or SAY THE MAKER SHOWED ME. One of those answers put you in the pit.";
	otherwise if the chapter-number is 5:
		if kit-knelt is false:
			say "KNEEL.";
		otherwise if ledger-found is false:
			say "Go EAST from the street to the paper archive, and READ the LEDGERS.";
		otherwise if bondsman-told is false:
			say "Go WEST from the street to the bond-houses, and TALK TO the old MAN.";
		otherwise:
			say "Go SOUTH from the street to the lodging, and TALK TO ROB.";
	otherwise if the chapter-number is 6:
		if petitions-read is false:
			say "READ the PETITIONS on your desk.";
		otherwise if grille-heard is false:
			say "LISTEN at the grille.";
		otherwise:
			say "PRAY.";
	otherwise if the chapter-number is 7:
		say "Your brothers wait for your answer. Say YES or NO.";
	otherwise if the chapter-number is 8:
		say "DISMISS the INTERPRETER, and DISMISS the GUARDS.";
	otherwise if the chapter-number is 9:
		say "Break the rule. LOOK AT THE WARDEN.";
	otherwise if final-scene is true:
		say "STAND.";
	otherwise:
		say "FORGIVE them, or BOND them. Think of what the dream showed you."

Volume 15 - Tests - Not for release

Test path with "x figures / speak / x chain / pray / x jacket / talk to father / talk to father / take slate / x suit / x name / x me / x tunic / say nothing / x me / read tables / turn crank / say the maker showed me / say i know / x slate / x report / talk to hal / s / talk to rob / pray / reckon / pray / say i know / say the maker showed me / x warden / kneel / e / read ledgers / w / w / talk to man / s / talk to rob / x me / i / read petitions / listen / pray / no / yes / x petitioners / x veil / say hello / dismiss interpreter and guards / kneel / look up".
Test me with "test path / say sorry / bond / x veil / forgive kit / x jacket / take jacket".
Test bad with "test path / bond / bond".
Test say with "say hello to figures / say hello / forgive kit".
Test edge with "x owen / z / z / z / hint / x me / x haverhill / i / z / z / z / z / z / z / hint / x me / n / talk to father / hint / take jacket / say i know / forgive / kneel".
