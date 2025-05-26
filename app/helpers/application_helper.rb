module ApplicationHelper
  # Renders a reusable Turbo modal with the specified content
  #
  # @param modal_id [String] The ID for the turbo_frame
  # @param modal_title [String] The title to display in the modal header
  # @param close_path [String] The path to redirect when closing the modal
  # @param modal_size [String] The Bootstrap modal size class (default: "modal-lg")
  # @param header_class [String] Additional classes for the modal header
  # @param &block [Block] The content to render inside the modal
  #
  # Usage example:
  # <%= render_turbo_modal "employee_form", "Novo Funcionário" do %>
  #   <%= render "form", employee: @employee %>
  # <% end %>
  def render_turbo_modal(modal_id, modal_title, close_path: root_path, modal_size: "modal-lg", header_class: "")
    turbo_frame_tag(modal_id) do
      content_tag(:div, class: "modal fade show", style: "display: block; background-color: rgba(0, 0, 0, 0.5);", tabindex: "-1", role: "dialog") do
        content_tag(:div, class: "modal-dialog #{modal_size}", role: "document") do
          content_tag(:div, class: "modal-content") do
            content_tag(:div, class: "modal-header #{header_class}") do
              content_tag(:h5, modal_title, class: "mb-0") +
              link_to(close_path, class: "btn-close", "aria-label" => "Close") do
              end
            end +
            content_tag(:div, class: "container") do
              yield if block_given?
            end
          end
        end
      end
    end
  end
end
