import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["template", "container"]

  add(event) {
    event.preventDefault()
    const html = this.templateTarget.innerHTML.replace(/NEW_RECORD/g, Date.now().toString())
    this.containerTarget.insertAdjacentHTML("beforeend", html)
  }

  remove(event) {
    event.preventDefault()
    const row = event.target.closest("[data-nested-fields-target='row']")
    if (!row) return

    const destroyFlag = row.querySelector("[data-nested-fields-target='destroyFlag']")
    if (destroyFlag && destroyFlag.value !== "") {
      destroyFlag.value = "1"
      row.style.display = "none"
    } else if (destroyFlag) {
      destroyFlag.value = "1"
      row.style.display = "none"
    } else {
      row.remove()
    }
  }
}
