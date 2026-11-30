/* Shared helpers for the Shaggy & Justus Rock overlays. Loaded after pets/pets.js. */
(function () {
  var PAW = '<svg viewBox="0 0 100 100" fill="#ffffff"><ellipse cx="50" cy="66" rx="24" ry="20"/><circle cx="24" cy="42" r="11"/><circle cx="41" cy="26" r="11"/><circle cx="59" cy="26" r="11"/><circle cx="76" cy="42" r="11"/></svg>';

  // Fill a .paws container with drifting paw prints.
  window.makePaws = function (el, n) {
    for (var i = 0; i < (n || 14); i++) {
      var p = document.createElement('div');
      p.className = 'paw'; p.innerHTML = PAW;
      p.style.left = (Math.random() * 1880) + 'px';
      p.style.setProperty('--d', (11 + Math.random() * 14) + 's');
      p.style.setProperty('--delay', (-Math.random() * 20) + 's');
      p.style.transform += ' scale(' + (0.6 + Math.random()) + ')';
      el.appendChild(p);
    }
  };

  // Render pet cards into a .pets container. Photos that fail to load are hidden, so
  // missing files never show a broken-image icon on stream.
  window.renderPets = function (el, opts) {
    opts = opts || {};
    var pets = (window.PETS || []).slice(0, opts.max || 6);
    if (!pets.length) { el.classList.add('hidden'); return; }
    pets.forEach(function (pet, i) {
      var card = document.createElement('div');
      card.className = 'pet';
      card.style.setProperty('--delay', (0.15 * i) + 's');
      if (opts.size) card.style.setProperty('--size', opts.size + 'px');
      var img = document.createElement('img');
      img.className = 'photo'; img.alt = pet.name || '';
      img.src = 'pets/' + pet.file;
      img.onerror = function () { card.classList.add('hidden'); };
      card.appendChild(img);
      if (opts.names !== false && pet.name) {
        var n = document.createElement('div'); n.className = 'pname'; n.textContent = pet.name; card.appendChild(n);
      }
      el.appendChild(card);
    });
  };

  // ?min=5 on the browser-source URL sets the countdown length in minutes.
  window.param = function (k, d) {
    var m = new RegExp('[?&]' + k + '=([^&]*)').exec(location.search);
    return m ? decodeURIComponent(m[1]) : d;
  };
})();
