require 'slim'
require 'asciidoctor'

require_relative '../card'

class JournalCard
    include Card

    name 'journal'

    def initialize(text, attributes)
        @html = Asciidoctor.convert(text)
    end
    
    def to_html
        template = Slim::Template.new('templates/card/journal.slim')

        template.render(self)
    end
end