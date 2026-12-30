param location string = resourceGroup().location
var uniqueId = uniqueString(resourceGroup().id)

module apiService 'modules/compute/appservice.bicep' = {
  name: 'apiServiceDeployment'
  params: {
   webAppName: 'api-${uniqueId}' 
   appServicePlanName: 'plan-api-${uniqueId}'
   location: location
   }
  }






 

