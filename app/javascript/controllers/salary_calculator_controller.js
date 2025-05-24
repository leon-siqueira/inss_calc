import { Controller } from "@hotwired/stimulus"

// This controller handles the debounced calculation of INSS discount
// as specified in requirement 2.4
export default class extends Controller {
  static targets = ["salary", "discount"]
  static values = {
    url: String,
    delay: { type: Number, default: 500 } // Debounce delay in milliseconds
  }

  initialize() {
    this.debounceTimer = null
  }

  // This is triggered when the salary input changes
  calculateDiscount() {
    clearTimeout(this.debounceTimer)

    // Debounce the API call as per requirement 2.4.2
    this.debounceTimer = setTimeout(() => {
      this.performCalculation()
    }, this.delayValue)
  }

  // Performs the actual API call
  async performCalculation() {
    const salary = this.salaryTarget.value

    if (!salary || isNaN(parseFloat(salary))) {
      this.resetDiscount()
      return
    }

    try {
      // Async call to calculate_discount action as per requirement 2.4.1
      const response = await fetch(this.urlValue, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'X-CSRF-Token': document.querySelector('meta[name="csrf-token"]').content
        },
        body: JSON.stringify({ salary: salary })
      })

      if (!response.ok) {
        // Handle non-200 responses
        this.handleError()
        return
      }

      const data = await response.json()
      this.updateDiscountPreview(data.discount)
    } catch (error) {
      this.handleError(error)
    }
  }

  // Updates the discount preview as per requirement 2.4.3
  updateDiscountPreview(discount) {
    // Format the discount as Brazilian currency
    const formatted = new Intl.NumberFormat('pt-BR', {
      style: 'currency',
      currency: 'BRL'
    }).format(discount)

    this.discountTarget.textContent = formatted
    this.discountTarget.classList.add('text-success')
    this.discountTarget.classList.remove('text-muted', 'text-danger')
  }

  resetDiscount() {
    this.discountTarget.textContent = 'R$ 0,00'
    this.discountTarget.classList.add('text-muted')
    this.discountTarget.classList.remove('text-success', 'text-danger')
  }

  handleError(error) {
    // console.error('Error calculating discount:', error)
    // TODO: find a way to log the error to the server
    this.discountTarget.textContent = 'Erro no cálculo'
    this.discountTarget.classList.add('text-danger')
    this.discountTarget.classList.remove('text-muted', 'text-success')
  }
}
