module Codebreaker
  class Error < StandardError
    attr_reader :code

    def initialize(code, message = nil)
      @code = code
      super(message || "Error in #{category}: #{code}")
    end

    def category
      raise NotImplementedError
    end
  end

  class InputInterruptedError < Error
    def initialize(code = :interrupted)
      super(code, 'Input stream interrupted')
    end

    def category
      :input
    end
  end

  class ValidationError < Error
    def category
      self.class.name.split('::').last
          .delete_prefix('Invalid')
          .gsub(/([A-Z]+)([A-Z][a-z])/, '\1_\2')
          .gsub(/([a-z\d])([A-Z])/, '\1_\2')
          .downcase
          .to_sym
    end
  end

  class InvalidGuess < ValidationError; end
  class InvalidSecretCode < ValidationError; end
end
