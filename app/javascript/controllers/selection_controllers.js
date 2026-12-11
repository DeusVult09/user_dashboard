import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["selectAll", "checkbox"]

  connect() {
    this.setupTooltips()
    this.syncSelectAll()
  }

  toggleAll() {
    const checked = this.selectAllTarget.checked
    this.checkboxTargets.forEach((cb) => (cb.checked = checked))
    this.selectAllTarget.indeterminate = false
  }

  syncSelectAll() {
    if (!this.hasSelectAllTarget) return

    const total = this.checkboxTargets.length
    const checkedCount = this.checkboxTargets.filter((cb) => cb.checked).length

    this.selectAllTarget.checked = total > 0 && checkedCount === total
    this.selectAllTarget.indeterminate = checkedCount > 0 && checkedCount < total
  }

  setupTooltips() {
    if (!window.bootstrap) return
    this.element.querySelectorAll('[data-bs-toggle="tooltip"]').forEach((el) => {
      new bootstrap.Tooltip(el)
    })
  }
}
