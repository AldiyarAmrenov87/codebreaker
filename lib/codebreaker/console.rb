module Codebreaker
  class Console
    attr_reader :input, :output
    
    def initialize(input:, output:)
      @input = input
      @output = output
    end

    def puts(text) = @output.puts(text)
    def gets = @input.gets
  end
end
