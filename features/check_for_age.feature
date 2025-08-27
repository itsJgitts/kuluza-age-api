Feature: Age-API

  In order to ensure Ages are returned for a name
  As a tester
  I want to make sure that everything works as expected

  Scenario: Get An Age With Single Name
  
    Given I request details for "Mike"
     When I receive a response
     Then I expect response should have a status 200
     And I expect response body should contain age

  Scenario: Get Age for multiple names
  
    Given I request details for "Mike" and "Sully"
     When I receive a response
     Then I expect response should have a status 200
     And I expect response should have 2 items
     And I expect each item should have "name" and "age" fields

  Scenario: Does not get an age for unkown name
  
    Given I request details for "fdssdfvd"
     When I receive a response
     Then I expect response should have a status 200
     And I expect response body should contain "age":null


  Scenario: Get an age with a country code

    Given I request details for "Mike" with country ID "US" 
     When I receive a response
     Then I expect response should have a status 200
     And I expect response body should contain age
     And I expect response body should contain "country_id":"US"

  
  Scenario: Get an age with a full name
    Given I request details for "Mike Wazowski"
     When I receive a response
     Then I expect response should have a status 200
     And I expect response body should contain age

    Scenario: Error for get an age without a name
     Given I request details without a name
     When I receive a response
     Then I expect response should have a status 422
     And I expect response body should contain "error":"Missing 'name' parameter"

  Scenario: Get an age for a short name
     Given I request details for "L"
     When I receive a response
     Then I expect response should have a status 200
     And I expect response body should contain age


  Scenario: Get an age for a name with a hyphen
    
    Given I request details for "Anna-Loise"
     When I receive a response
     Then I expect response should have a status 200
     And I expect response body should contain age

  Scenario: Get an age for a name with an apostrophe
    
    Given I request details for "Shaquille O'neal"
     When I receive a response
     Then I expect response should have a status 200
     And I expect response body should contain age

  Scenario: Dont get an age for a name with an invalid country id
  
    Given I request details for "Mike" with country ID "ZZ" 
     When I receive a response
     Then I expect response should have a status 200
     And I expect response body should contain "age":null
     And I expect response body should contain "country_id":"ZZ"

  Scenario: Error for invalid api key
  
    Given I request details for "Mike" with an invalid API key
     When I receive a response
     Then I expect response should have a status 401
