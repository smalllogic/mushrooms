import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="navbar"
export default class extends Controller {
  static targets = ["mobileMenu"]

  toggle() {
    this.mobileMenuTarget.classList.toggle("hidden")
  }
}
