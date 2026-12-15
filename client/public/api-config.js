(function () {
    const API_BASE_URL = window.location.origin;

    window.API_BASE_URL = API_BASE_URL;
    window.API_URL = API_BASE_URL;

    window.apiFetch = function (path, options = {}) {
        return fetch(API_BASE_URL + path, options);
    };

    console.log('DevSynx API:', API_BASE_URL);
})();
