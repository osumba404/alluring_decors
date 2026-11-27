(function () {
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
        return;
    }

    function boot() {
        document.documentElement.classList.add("motion");

        function mark(list) {
            for (var i = 0; i < list.length; i++) {
                var el = list[i];
                if (!el || el.nodeType !== 1 || el.classList.contains("reveal")) {
                    continue;
                }
                el.classList.add("reveal");
                el.style.setProperty("--d", (i * 90) + "ms");
            }
        }

        var groups = document.querySelectorAll(
            ".services-grid, .projects-grid, .portfolio-grid, .values-row, .contact-grid, .footer-inner, .story-list, .stats-grid, .faq-container"
        );
        groups.forEach(function (group) {
            mark(group.children);
        });

        mark(document.querySelectorAll(".domain-feature"));
        mark(document.querySelectorAll(".services-preview > h3, .projects-preview > h3, .project-section > h2"));

        var hero = document.querySelector(".hero-content");
        if (hero) {
            hero.classList.add("hero-enter");
        }

        var observer = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
                if (!entry.isIntersecting) {
                    return;
                }
                entry.target.classList.add("is-in");
                observer.unobserve(entry.target);
            });
        }, { threshold: 0.16, rootMargin: "0px 0px -6% 0px" });

        document.querySelectorAll(".reveal").forEach(function (el) {
            observer.observe(el);
        });
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", boot);
    } else {
        boot();
    }
})();
