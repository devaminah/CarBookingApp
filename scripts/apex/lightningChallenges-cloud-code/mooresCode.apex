public static String toMorse(String text) {
	if(text == null){ return null; }
	text = text.deleteWhitespace(); 
 	if(!text.isAlpha()){ return ''; }
	
	Map<String, String> morseCode = new Map<String, String>{
    'A' => '.-', 'B' => '-...', 'C' => '-.-.', 'D' => '-..', 'E' => '.', 'F' => '..-.',
    'G' => '--.', 'H' => '....', 'I' => '..', 'J' => '.---', 'K' => '-.-', 'L' => '.-..',
    'M' => '--', 'N' => '-.', 'O' => '---', 'P' => '.--.', 'Q' => '--.-', 'R' => '.-.',
    'S' => '...', 'T' => '-', 'U' => '..-', 'V' => '...-', 'W' => '.--', 'X' => '-..-',
    'Y' => '-.--', 'Z' => '--..' };

	List<String> codedText = new List<String>(); 
		for(Integer i = 0; i < text.length(); i++){ 
 				String aText = text.substring(i,i+1); 
				codedText.add(morseCode.get(aText.toUpperCase()));
  		}

	return String.join(codedText, ' ');
 }
