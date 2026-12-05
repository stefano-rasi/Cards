require 'lib/view/html'
require 'lib/view/view'

require_relative 'icons'

class SidebarView
    include View

    draw do
        HTML.div 'sidebar-view', ('expanded' if @app.sidebar_expand) do
            HTML.div 'binders' do
                @app.binders.each do |binder|
                    HTML.div 'binder', ('selected' if binder['id'] == @app.binder_id) do
                        HTML.span 'name', text: binder['name']

                        HTML.span 'disable-button', title: 'disable' do
                            html Icons[:close]

                            on(:click) do |event|
                                Native(event).stopPropagation

                                @app.disable_binder(binder)
                            end
                        end

                        on(:click) { @app.binder(binder['id']) }

                        on(:dblclick) { @app.rename_binder(binder) }
                    end
                end

                HTML.div 'binder new-binder', text: '+ binder' do
                    on(:click) { @app.new_binder }
                end
            end
        end
    end

    def initialize(app)
        @app = app
    end
end
