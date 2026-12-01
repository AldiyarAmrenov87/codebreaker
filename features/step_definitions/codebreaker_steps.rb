Given('I am not yet playing') do
end

Given('The secret codes are: {string}') do |secret_codes_string|
  secret_codes_array = secret_codes_string.split(',').map { |s| s.strip }
  
  allow(stub_configurator.code_generator).to receive(:generate).and_return(*secret_codes_array)
end

Given("The match with {string} attempts left") do |string|
  allow(stub_configurator).to receive(:attempts).and_return(string.to_i)
end

Given("The guesses are: {string}") do |guesses_string|
  guesses = guesses_string.split(',').map(&:strip)
  
  guesses.each do |guess|
    stub_configurator.console.input.puts(guess)
  end
end

Given("The guesses are:") do |table|
  # Группируем строки по значению в столбце 'session'
  sessions = table.hashes.group_by { |row| row['session'] }.values

  sessions.each_with_index do |session_rows, index|
    # 1. Отправляем все догадки текущей сессии
    session_rows.each do |row|
      stub_configurator.console.input.puts(row['guess'])
    end

    # 2. После завершения сессии отвечаем на вопрос о продолжении игры
    is_last_session = (index == sessions.size - 1)
    stub_configurator.console.input.puts(is_last_session ? 'n' : 'y')
  end
end

Given('The answer to continue is {string}') do |answer|
  stub_configurator.console.input.puts(answer)
end

When('I act out the scenario') do
  stub_configurator.console.input.rewind
  cli.run
end

Then('I should see {string}') do |string|
  expect(fresh_output).to include(string)

  consume_output_up_to!(string)
end

Then('I should see:') do |expected_text|
  expect(fresh_output).to include(expected_text)

  consume_output_up_to!(expected_text)
end

Then('I should not see {string}') do |unexpected_string|
  expect(fresh_output).not_to include(unexpected_string)
end

Then(/^I should see match pattern \/(.+)\/$/) do |pattern_string|
  regex = Regexp.new(pattern_string)

  expect(fresh_output).to match(regex)
  
  match_data = fresh_output.match(regex)
  expect(match_data).not_to be_nil, "Expected text to match /#{pattern_string}/, but it didn't."
  puts "Найдена строка: #{match_data}"
  consume_output_up_to!(match_data.to_s)
end