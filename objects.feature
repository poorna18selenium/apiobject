Feature: Objects API

  Scenario: Verify an item can be created
    Given a "Apple MacBook Pro 16" item is prepared with cpu "Intel Core i9" and price "1849.99"
    When the request to add the item is made
    Then a "Apple MacBook Pro 16" is created
    When we get the object by id
    Then the returned item name should be "Apple MacBook Pro 16"
    When the created object is deleted
    Then getting the object should return not found

  Scenario: List multiple items
    Given a "Test Item A" item is prepared with cpu "x" and price "1.00"
    When the request to add the item is made
    Then a "Test Item A" is created
    Given a "Test Item B" item is prepared with cpu "y" and price "2.00"
    When the request to add the item is made
    Then a "Test Item B" is created
    When we list all objects
    Then the response should contain at least 2 items

  Scenario: Creating an item with invalid payload should return error
    Given an invalid item payload is prepared
    When the request to add the invalid item is made
    Then a client error response is returned

  Scenario: Updating a non-existent object should return not found
    Given an update payload is prepared with name "Non Existent" cpu "none" and price "0.00"
    When we attempt to update a non-existent object with id "00000000-0000-0000-0000-000000000000"
    Then the response status should be not found
