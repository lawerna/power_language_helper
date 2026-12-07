import { Controller } from "@hotwired/stimulus"

// Adds one more "Same as" field each time the button is clicked
export default class extends Controller {
  static targets = ["list"]

  add() {
    const field = this.listTarget.querySelector("input").cloneNode()
    field.value = ""
    const row = document.createElement("div")
    row.append(field)
    this.listTarget.append(row)
    field.focus()
  }
}
