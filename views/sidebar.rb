require 'lib/view/html'
require 'lib/view/view'

require_relative 'icons'

class SidebarView
    include View

    draw do
        HTML.div 'sidebar-view', ('expanded' if @app.sidebar_expand) do
            HTML.div 'binders' do
                @app.binders.each do |binder|
                    if @editing == binder['id']
                        name_input(binder['name']) { |name| @app.rename_binder(binder, name) }
                    else
                        HTML.div 'binder', ('selected' if binder['id'] == @app.binder_id) do
                            HTML.span 'name', text: binder['name']

                            HTML.span 'actions' do
                                button(:pencil, 'rename') { edit(binder['id']) }

                                button(:trash, 'disable') { @app.disable_binder(binder) }
                            end

                            on(:click) { @app.binder(binder['id']) }
                        end
                    end
                end

                if @editing == :new
                    name_input('') { |name| @app.new_binder(name) }
                else
                    HTML.div 'binder new-binder', text: '+ binder' do
                        on(:click) { edit(:new) }
                    end
                end
            end
        end
    end

    def initialize(app)
        @app = app
    end

    def button(icon, title, &block)
        HTML.span 'button', "#{icon}-button", title: title do
            html Icons[icon]

            on(:click) do |event|
                Native(event).stopPropagation

                block.call
            end
        end
    end

    def name_input(value, &save)
        HTML.div 'binder editing' do
            @input = HTML.input value: value, spellcheck: false

            on(:keydown) do |event|
                case Native(event).key
                when 'Enter'
                    finish(value, &save)
                when 'Escape'
                    finish(value)
                end
            end

            on(:focusout) { finish(value, &save) }
        end
    end

    def edit(id)
        @editing = id

        draw

        @input.focus
        @input.select
    end

    def finish(value, &save)
        return if !@editing

        @editing = nil

        name = @input.value.strip

        if save && !name.empty? && name != value
            save.call(name)
        else
            draw
        end
    end
end
