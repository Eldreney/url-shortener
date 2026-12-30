param location string = resourceGroup().location
param appServicePlanName string
param webAppName string

resource appServicePlan 'Microsoft.Web/serverfarms@2025-03-01' = {
    kind: 'linux'
    location: location
    name: appServicePlanName
    properties: {
        reserved: true
    }
    sku: {D
        name: 'F1'
    }
  
} 


resource webApp 'Microsoft.Web/sites@2025-03-01' = {
    name: webAppName
    location: location
    properties: {
        serverFarmId: appServicePlan.id
        httpsOnly: true
        siteConfig: {
            linuxFxVersion: 'DOTNETCORE|9.0'
        }
    }
}



resource webAppConfig 'Microsoft.Web/sites/config@2025-03-01' = {
  parent: webApp
  name: 'web'
  properties: {
  scmType: 'GitHub'
  }
}



output appserviceId string = webApp.id
