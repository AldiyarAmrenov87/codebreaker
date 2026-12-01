module Codebreaker
	class Configurator
		attr_reader :attempts, :code_generator, :console
		
		def initialize( input:, output:, number_length:, max_digit:, attempts:)
			@attempts = attempts
      @console = Console.new(input: input, output: output)
      @code_generator = CodeGenerator.new(number_length: number_length, max_digit: max_digit)
      @secret_coder = SecretCoder.new(number_length: number_length, max_digit: max_digit)
      @guesser = Guesser.new(number_length: number_length, max_digit: max_digit)
		end

    def secret_code
      @secret_coder.secret_code(@code_generator.generate)
    end

    def guess
      raw = @console.gets
      raise Codebreaker::InputInterruptedError if raw.nil?
      
      @guesser.guess(raw)
    end
	end
end