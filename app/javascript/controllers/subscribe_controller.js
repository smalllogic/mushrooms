import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["panel", "message"]

  toggle() {
    this.panelTarget.classList.toggle("hidden")
  }

  async submit(event) {
    event.preventDefault()
    const form = event.target
    const formData = new FormData(form)

    try {
      const response = await fetch(form.action, {
        method: "POST",
        body: formData,
        headers: {
          "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content,
          "Accept": "application/json"
        }
      })

      const data = await response.json()

      if (response.ok) {
        this.showMessage(data.message, "bg-green-100 text-green-700 border border-green-200")
        form.reset()
        setTimeout(() => {
          this.toggle()
          this.messageTarget.classList.add("hidden")
        }, 3000)
      } else {
        const errorMsg = data.errors ? data.errors.join(", ") : "Something went wrong"
        this.showMessage(errorMsg, "bg-red-100 text-red-700 border border-red-200")
      }
    } catch (error) {
      this.showMessage("Network error. Please try again.", "bg-red-100 text-red-700 border border-red-200")
    }
  }

  showMessage(text, classes) {
    this.messageTarget.textContent = text
    this.messageTarget.className = `mt-4 p-2 text-center text-xs rounded-lg ${classes}`
    this.messageTarget.classList.remove("hidden")
  }
}
