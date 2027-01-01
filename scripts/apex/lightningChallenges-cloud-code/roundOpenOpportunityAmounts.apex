public static Integer roundOpenOpportunityAmounts() {
	// Write your code here to round every open Opportunity Amount up to the next 10,000
	List<Opportunity> opps = [SELECT Id, Amount 
							   FROM Opportunity 
							   WHERE IsClosed = false 
							   AND Amount != null]; 
	for(Opportunity opp : opps){ 
		Long newAmount = (opp.Amount / 10000).round(System.RoundingMode.CEILING);
		opp.Amount = newAmount*10000; 
	}			

	update opps; 											
	return opps.size();
}