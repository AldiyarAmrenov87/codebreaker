$LOAD_PATH.unshift(File.expand_path('../../lib', __dir__))

require 'codebreaker'
require 'rspec/expectations'
require 'stringio'
require 'cucumber/rspec/doubles'

module AppContext
  def stub_configurator
    @stub_configurator ||= Codebreaker::Configurator.new(number_length: 4, max_digit: 5, attempts: 10, input: StringIO.new, output: StringIO.new)
  end
  
  def cli
    @cli ||= Codebreaker::CLI.new(stub_configurator)
  end

  def fresh_output
    start_pos = @last_checked_position || 0
    stub_configurator.console.output.string[start_pos..-1] || ""
  end

  def consume_output_up_to!(text)
    current_fresh = fresh_output
    index = current_fresh.index(text)
    
    if index
      @last_checked_position = (@last_checked_position || 0) + index + text.length
    end
  end
end

World(AppContext)