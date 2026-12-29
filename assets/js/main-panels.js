// Big view for a grid screenshot: opens each of its panels one at a time.
// The link goes to the grid image (name.png); its panels are name-1.png, name-2.png and so on,
// with the same ?v at the end, so a changed panel isn't served from a cache,
// two to a row, with their alt text in data-main-panels, split by "|".
(function () {
  document.querySelectorAll('a[data-main-panels]').forEach(function (link) {
    var alts = link.dataset.mainPanels.split('|')
    var current = 0
    var touch = null
    var dialog, image, count

    function source(index) {
      return link.href.replace(/\.png(\?.*)?$/, '-' + (index + 1) + '.png$1')
    }

    function show(index) {
      current = (index + alts.length) % alts.length
      image.src = source(current)
      image.alt = alts[current]
      count.textContent = (current + 1) + ' / ' + alts.length
    }

    function button(text, label, action) {
      var element = document.createElement('button')
      element.type = 'button'
      element.textContent = text
      element.setAttribute('aria-label', label)
      element.addEventListener('click', action)
      return element
    }

    function next() { show(current + 1) }
    function previous() { show(current - 1) }

    function build() {
      dialog = document.createElement('dialog')
      dialog.className = 'main-panels'
      dialog.setAttribute('aria-label', 'Screenshots')
      dialog.tabIndex = -1
      image = document.createElement('img')
      image.width = 2388
      image.height = 1248
      image.addEventListener('click', next)
      count = document.createElement('span')
      count.setAttribute('aria-live', 'polite')
      var controls = document.createElement('p')
      controls.append(
        button('[←]', 'Previous', previous), ' ', count, ' ', button('[→]', 'Next', next), ' ',
        button('[esc]', 'Close', function () { dialog.close() })
      )
      dialog.append(image, controls)

      // Only the space around the picture and buttons is the dialog itself.
      dialog.addEventListener('click', function (event) {
        if (event.target === dialog) dialog.close()
      })
      dialog.addEventListener('keydown', function (event) {
        if (event.altKey || event.ctrlKey || event.metaKey || event.shiftKey) return
        if (event.key === 'ArrowRight') next()
        else if (event.key === 'ArrowLeft') previous()
        else if (event.key.toLowerCase() !== 'm') return // No switching modes while open: plain mode has no big view.
        event.preventDefault()
      })
      // One-finger sideways swipes. Two fingers, or a page that is already zoomed in, pan and zoom as usual.
      dialog.addEventListener('touchstart', function (event) {
        var zoomed = window.visualViewport && window.visualViewport.scale > 1.01
        touch = event.touches.length === 1 && !zoomed ? event.touches[0] : null
      }, { passive: true })
      dialog.addEventListener('touchend', function (event) {
        if (!touch) return
        var x = event.changedTouches[0].clientX - touch.clientX
        var y = event.changedTouches[0].clientY - touch.clientY
        touch = null
        if (Math.abs(x) > 40 && Math.abs(x) > Math.abs(y) * 1.5) show(current + (x < 0 ? 1 : -1))
      })
      document.body.append(dialog)
    }

    link.addEventListener('click', function (event) {
      // Leave "open in a new tab" clicks to the browser.
      if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return
      // Plain mode has just the one screenshot: the link opens it.
      if (!window.HTMLDialogElement || document.documentElement.dataset.mainMode === 'plain') return
      event.preventDefault()
      if (!dialog) {
        build()
        alts.forEach(function (_, index) { new Image().src = source(index) })
      }
      // Start with the panel that was clicked. Opened from the keyboard, start with the first.
      var box = link.querySelector('img').getBoundingClientRect()
      var rows = Math.ceil(alts.length / 2)
      var column = event.clientX < box.left + box.width / 2 ? 0 : 1
      var row = Math.min(rows - 1, Math.max(0, Math.floor((event.clientY - box.top) / box.height * rows)))
      show(event.detail === 0 ? 0 : row * 2 + column)
      dialog.showModal()
      // Focus the view itself, so no button starts with a focus ring.
      dialog.focus()
    })
  })
})()
