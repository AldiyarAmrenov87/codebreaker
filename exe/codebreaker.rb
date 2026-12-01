require 'codebreaker'

Codebreaker::CLI.new(
  Codebreaker::Configurator.new(
    number_length: 4, 
    max_digit: 5, 
    attempts: 10, 
    input: $stdin, 
    output: $stdout)
).run