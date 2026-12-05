@block @block_user_favorites @javascript
Feature: Manage favourite pages in the user favourites block
  In order to quickly return to pages I use often
  As a user
  I need to add, rename and delete favourites

  Background:
    Given the following "users" exist:
      | username | firstname | lastname | email                |
      | student1 | Sam       | Student  | student1@example.com |
    And the following "blocks" exist:
      | blockname      | contextlevel | reference | pagetypepattern | defaultregion |
      | user_favorites | System       | 1         | my-index        | content       |
    And I log in as "student1"

  Scenario: A user adds the current page as a favourite
    When I click on "Favourite this page" "text" in the "User favourites" "block"
    And I set the field with xpath "//input[@id='favorite-url']" to "My start page"
    And I click on "Save" "button" in the "Set title of the favourite" "dialogue"
    Then I should see "My start page" in the "User favourites" "block"
    And I should see "Delete favourite" in the "User favourites" "block"
    And I reload the page
    And I should see "My start page" in the "User favourites" "block"

  Scenario: A user renames a favourite
    Given I click on "Favourite this page" "text" in the "User favourites" "block"
    And I set the field with xpath "//input[@id='favorite-url']" to "My start page"
    And I click on "Save" "button" in the "Set title of the favourite" "dialogue"
    And I should see "My start page" in the "User favourites" "block"
    When I click on ".favorite-edit" "css_element" in the "User favourites" "block"
    And I set the field with xpath "//input[@id='favorite-url']" to "Renamed page"
    And I click on "Save" "button" in the "Set title of the favourite" "dialogue"
    Then I should see "Renamed page" in the "User favourites" "block"
    And I should not see "My start page" in the "User favourites" "block"

  Scenario: A user deletes a favourite
    Given I click on "Favourite this page" "text" in the "User favourites" "block"
    And I set the field with xpath "//input[@id='favorite-url']" to "My start page"
    And I click on "Save" "button" in the "Set title of the favourite" "dialogue"
    And I should see "My start page" in the "User favourites" "block"
    When I click on ".favorite-remove" "css_element" in the "User favourites" "block"
    Then I should not see "My start page" in the "User favourites" "block"
    And I should see "Favourite this page" in the "User favourites" "block"
