public static List<String> accountsWithMostOpenOpportunities() {
	//review code
	// Write your code here to find the Accounts tied for the most open Opportunities
	System.debug('Finding the busiest Accounts'); 
	List<AggregateResult> results = [SELECT  Account.Name acctName, Count(Id) openOpps
																		FROM Opportunity
																		WHERE IsClosed = false AND AccountId != null 
																		GROUP BY  Account.Name
																		ORDER BY Count(Id) DESC];
	List<String> acctNames = new List<String>();
	if(results.size() > 0){ 
		Integer maxOppCount = (Integer) results[0].get('openOpps');

		for(AggregateResult ar : results) { 
			String accountName = (String) ar.get('acctName');
			Integer openOpps = (Integer) ar.get('openOpps');
			if(!acctNames.contains(accountName) && maxOppCount == openOpps ){ 
				acctNames.add(accountName);
			}
		}
		acctNames.sort();
	}
	return results.size() > 0 ? acctNames : new List<String>();
}