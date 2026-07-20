require 'test_helper'

class DrinkTest < ActiveSupport::TestCase
  # unhappy path
  test 'Should not save a drink without a name, size, sugar_content or drink_type' do
    drink = Drink.new
    assert_not drink.save, 'saved the drink without required fields'
  end

  test 'Should not save a drink if size or sugar_content is not a number' do
    drink = Drink.new(name: 'cola', size: 'one hundred', sugar_content: 'a lot', drink_type: 'soft drink')
    assert_not drink.save, 'saved the drink with a non-numeric size and sugar_content value'
  end

  test 'Should not save a drink if size is less than 0' do
    drink = Drink.new(name: 'cola', size: -0.1, sugar_content: 100, drink_type: 'soft drink')
    assert_not drink.save, 'saved the drink with an invalid size value'
  end

  # happy path
  test 'Should save drink if required fields are valid' do
    drink = Drink.new(name: 'cola', size: 100, sugar_content: 120, drink_type: 'soft drink')
    assert drink.save, 'drink not saved'
  end
end
