public class CustomMetadataManager {
    
    // Query custom metadata
    public static List<SObject> getCustomMetadataRecords(String metadataType) {
        String query = 'SELECT Id, DeveloperName, MasterLabel FROM ' + metadataType;
        try {
            return Database.query(query);
        } catch (QueryException e) {
            System.debug('Error querying custom metadata: ' + e.getMessage());
            return new List<SObject>();
        }
    }
    
    // Get custom metadata by developer name
    public static SObject getMetadataByDeveloperName(String metadataType, String developerName) {
        String query = 'SELECT Id, DeveloperName, MasterLabel FROM ' + metadataType + 
                       ' WHERE DeveloperName = \'' + String.escapeSingleQuotes(developerName) + '\'';
        
        List<SObject> records = Database.query(query);
        return records.isEmpty() ? null : records[0];
    }
    
    // Create custom metadata (note: typically done through API)
    public static void logMetadataAccess(String metadataType, String developerName) {
        System.debug('Accessing metadata: ' + metadataType + '.' + developerName);
    }
}
