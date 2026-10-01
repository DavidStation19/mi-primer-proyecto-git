
/* BEGIN EXTERNAL SOURCE */

        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        "on-surface-variant": "#40484b",
                        "surface-bright": "#f9f9fa",
                        "secondary": "#00687b",
                        "primary": "#003441",
                        "error": "#ba1a1a",
                        "outline-variant": "#c0c8cb",
                        "surface-variant": "#e1e2e4",
                        "surface": "#f9f9fa",
                        "surface-container": "#edeeef",
                        "on-primary": "#ffffff",
                        "surface-container-high": "#e7e8e9",
                        "surface-container-lowest": "#ffffff",
                        "primary-container": "#0f4c5c",
                        "surface-container-low": "#f3f4f5",
                        "on-surface": "#191c1d",
                        "outline": "#70787c"
                    },
                    fontFamily: { "body-md": ["Inter"], "number-xl": ["Inter"], "headline-md": ["Inter"], "label-md": ["Inter"] },
                    fontSize: {
                        "body-md": ["16px", { lineHeight: "24px", fontWeight: "400" }],
                        "number-xl": ["40px", { lineHeight: "48px", fontWeight: "700" }],
                        "headline-md": ["24px", { lineHeight: "32px", fontWeight: "600" }],
                        "label-md": ["14px", { lineHeight: "20px", letterSpacing: "0.05em", fontWeight: "500" }]
                    },
                    boxShadow: { "soft": "0 10px 40px -10px rgba(0,0,0,0.05)" }
                }
            }
        }
    
/* END EXTERNAL SOURCE */

/* BEGIN EXTERNAL SOURCE */

        function toggleDropdown(id) {
            var dd = document.getElementById(id);
            var content = dd.querySelector('.filter-dropdown-content');
            var allDropdowns = document.querySelectorAll('.filter-dropdown-content');
            allDropdowns.forEach(function(d) {
                if (d !== content) d.classList.remove('show');
            });
            content.classList.toggle('show');
        }
        function selectFilter(hiddenFieldId, value, element) {
            var hf = document.getElementById(hiddenFieldId);
            if (hf) hf.value = value;
            var parent = element.closest('.filter-dropdown-content');
            parent.querySelectorAll('.filter-dropdown-item').forEach(function(item) { item.classList.remove('selected'); });
            element.classList.add('selected');
            parent.classList.remove('show');
            __doPostBack('', '');
        }
        document.addEventListener('click', function(e) {
            if (!e.target.closest('.filter-dropdown')) {
                document.querySelectorAll('.filter-dropdown-content').forEach(function(d) { d.classList.remove('show'); });
            }
        });
    
/* END EXTERNAL SOURCE */

/* BEGIN EXTERNAL SOURCE */

        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "on-surface-variant": "#40484b",
                        "surface-bright": "#f9f9fa",
                        "secondary": "#00687b",
                        "primary": "#003441",
                        "on-primary-fixed": "#001f28",
                        "error": "#ba1a1a",
                        "surface-container-highest": "#e1e2e4",
                        "outline-variant": "#c0c8cb",
                        "surface-variant": "#e1e2e4",
                        "surface": "#f9f9fa",
                        "surface-container": "#edeeef",
                        "on-primary": "#ffffff",
                        "error-container": "#ffdad6",
                        "on-secondary": "#ffffff",
                        "on-primary-container": "#87bbce",
                        "inverse-on-surface": "#f0f1f2",
                        "background": "#f9f9fa",
                        "surface-container-high": "#e7e8e9",
                        "surface-container-lowest": "#ffffff",
                        "primary-container": "#0f4c5c",
                        "surface-container-low": "#f3f4f5",
                        "on-surface": "#191c1d",
                        "outline": "#70787c",
                        "surface-tint": "#306576"
                    },
                    "borderRadius": {
                        "DEFAULT": "0.25rem",
                        "lg": "0.5rem",
                        "xl": "0.75rem",
                        "2xl": "1.5rem",
                        "full": "9999px"
    
/* BEGIN EXTERNAL SOURCE */

        function toggleDropdown(id) {
            var dd = document.getElementById(id);
            var content = dd.querySelector('.filter-dropdown-content');
            var allDropdowns = document.querySelectorAll('.filter-dropdown-content');
            allDropdowns.forEach(function(d) {
                if (d !== content) d.classList.remove('show');
            });
            content.classList.toggle('show');
        }
        function selectFilter(hiddenFieldId, value, element) {
            var hf = document.getElementById(hiddenFieldId);
            if (hf) hf.value = value;
            var parent = element.closest('.filter-dropdown-content');
            parent.querySelectorAll('.filter-dropdown-item').forEach(function(item) { item.classList.remove('selected'); });
            element.classList.add('selected');
            parent.classList.remove('show');
            __doPostBack('', '');
        }
        document.addEventListener('click', function(e) {
            if (!e.target.closest('.filter-dropdown')) {
                document.querySelectorAll('.filter-dropdown-content').forEach(function(d) { d.classList.remove('show'); });
            }
        });
    
/* END EXTERNAL SOURCE */
                },
                    "fontFamily": {
                        "body-md": ["Inter"],
                        "display-lg": ["Inter"],
            "headline-md": ["Inter"],
                        "label-md": ["Inter"],
                        "body-lg": ["Inter"],
                        "headline-lg": ["Inter"]
                    },
                    "fontSize": {
                        "body-md": ["16px", { "lineHeight": "24px", "fontWeight": "400" }],
                        "display-lg": ["48px", { "lineHeight": "56px", "letterSpacing": "-0.02em", "fontWeight": "700" }],
                        "number-xl": ["40px", { "lineHeight": "48px", "fontWeight": "700" }],
                        "headline-md": ["24px", { "lineHeight": "32px", "fontWeight": "600" }],
                        "label-md": ["14px", { "lineHeight": "20px", "letterSpacing": "0.05em", "fontWeight": "500" }],
                        "body-lg": ["18px", { "lineHeight": "28px", "fontWeight": "400" }],
                        "headline-lg": ["32px", { "lineHeight": "40px", "letterSpacing": "-0.01em", "fontWeight": "600" }]
                    },
                    "boxShadow": {
                        'soft': '0 10px 40px -10px rgba(0,0,0,0.05)',
                        'glow': '0 0 15px rgba(0,104,123,0.15)'
                    }
                }
            }
        }
    
/* END EXTERNAL SOURCE */

/* BEGIN EXTERNAL SOURCE */

        document.addEventListener('DOMContentLoaded', function () {
            var toggleBtn = document.getElementById('sidebarToggle');
            var sidebar = document.getElementById('inventarioSidebar');
            if (toggleBtn && sidebar) {
                toggleBtn.addEventListener('click', function () {
                    if (sidebar.style.width === '280px') {
                        sidebar.style.width = '88px';
                    } else {
                        sidebar.style.width = '280px';
                    }
                });
            }
        });
    
/* END EXTERNAL SOURCE */
