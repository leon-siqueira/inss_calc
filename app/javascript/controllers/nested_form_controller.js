import { Controller } from "@hotwired/stimulus"

// This controller handles adding and removing nested forms
// for documents, addresses, and contacts as per requirement 2.2
export default class extends Controller {
  static targets = [
    "documents", "addresses", "contacts",
    "documentTemplate", "addressTemplate", "contactTemplate",
    "addDocumentButton", "addAddressButton", "addContactButton",
    "item"
  ]

  addAssociation(event) {
    event.preventDefault()

    // Figure out which association to add based on which button was clicked
    let template, container

    switch (event.currentTarget) {
      case this.addDocumentButtonTarget:
      template = this.documentTemplateTarget
      container = this.documentsTarget
      break
      case this.addAddressButtonTarget:
      template = this.addressTemplateTarget
      container = this.addressesTarget
      break
      case this.addContactButtonTarget:
      template = this.contactTemplateTarget
      container = this.contactsTarget
      break
      default:
      // console.error("Unknown button clicked")
      // TODO: Handle unknown button clicks gracefully
      return
    }

    // Create new form fields from the template
    const content = template.innerHTML.replace(/NEW_RECORD/g, new Date().getTime())

    // Insert the new form at the end of the container
    container.insertAdjacentHTML("beforeend", content)
  }

  removeAssociation(event) {
    event.preventDefault()

    // Find the nested-fields container to remove
    const item = event.target.closest(".nested-fields")

    // Check if there's a hidden _destroy field (for existing records)
    const destroyField = item.querySelector("input[name*='_destroy']")

    if (destroyField) {
      // Mark for destruction instead of removing (for existing records)
      destroyField.value = 1
      item.style.display = "none"
    } else {
      // Just remove from the DOM (for new records)
      item.remove()
    }
  }
}
