import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.form = this.element.closest("form")
    this.submitHandler = this.normalize.bind(this)
    if (this.form) {
      this.form.addEventListener("submit", this.submitHandler)
    }
  }

  disconnect() {
    if (this.form) {
      this.form.removeEventListener("submit", this.submitHandler)
    }
  }

  format() {
    const digits = this.element.value.replace(/\D/g, "")
    if (digits === "") {
      this.element.value = ""
      return
    }

    const padded = digits.padStart(3, "0")
    const integerPart = parseInt(padded.slice(0, -2), 10).toString()
    const decimalPart = padded.slice(-2)
    const formattedInteger = integerPart.replace(/\B(?=(\d{3})+(?!\d))/g, ".")

    this.element.value = `${formattedInteger},${decimalPart}`
  }

  normalize() {
    this.element.value = this.element.value.replace(/\./g, "").replace(",", ".")
  }
}