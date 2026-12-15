(function () {
    var localHost = window.location.hostname === 'localhost' ||
        window.location.hostname === '127.0.0.1';

    window.API_BASE = window.location.protocol === 'file:' ||
        (localHost && window.location.port && window.location.port !== '5000')
        ? 'http://localhost:5000'
        : '';

    window.apiUrl = function (path) {
        var normalizedPath = path.startsWith('/') ? path : '/' + path;
        return window.API_BASE + normalizedPath;
    };

    window.apiFetch = function (path, options) {
        return fetch(window.apiUrl(path), options);
    };
})();
