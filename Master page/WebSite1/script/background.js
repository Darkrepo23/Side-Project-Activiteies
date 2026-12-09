/*
 * Animated page background for the Personal Information Management System.
 * Uses anime.js for the looping orbs / sparkles and a short entrance reveal.
 * The CSS aurora keeps moving even if JavaScript is unavailable.
 */
(function () {
    "use strict";

    var COLORS = ["#426fe5", "#8b5cf6", "#06b6d4", "#f472b6", "#34d399", "#f59e0b"];
    var layer = document.getElementById("bgAnimation");
    var reduceMotion = false;

    if (window.matchMedia) {
        reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    }

    if (!layer) {
        return;
    }

    // Decorative sparkles are generated here so the markup stays clean.
    function createSparkles() {
        var isSmallScreen = window.innerWidth < 700;
        var count = isSmallScreen ? 10 : 20;
        var i, spark, size, color;

        for (i = 0; i < count; i++) {
            spark = document.createElement("span");
            spark.className = "bg-spark";
            spark.setAttribute("aria-hidden", "true");

            size = Math.round(3 + Math.random() * 5);
            color = COLORS[Math.floor(Math.random() * COLORS.length)];

            spark.style.width = size + "px";
            spark.style.height = size + "px";
            spark.style.left = (Math.random() * 100) + "%";
            spark.style.top = (Math.random() * 100) + "%";
            spark.style.backgroundColor = color;
            spark.style.boxShadow = "0 0 " + (size * 2) + "px " + color;

            layer.appendChild(spark);
        }
    }

    function animateSparkles() {
        var sparks = layer.getElementsByClassName("bg-spark");
        var i;

        for (i = 0; i < sparks.length; i++) {
            anime({
                targets: sparks[i],
                translateX: function () { return anime.random(-70, 70); },
                translateY: function () { return anime.random(-70, 70); },
                scale: function () { return 0.6 + Math.random() * 0.9; },
                opacity: [
                    { value: 0.1, duration: 0 },
                    { value: 0.65, duration: 1800 },
                    { value: 0.15, duration: 2200 }
                ],
                duration: function () { return anime.random(4500, 9000); },
                delay: function () { return anime.random(0, 2500); },
                direction: "alternate",
                loop: true,
                easing: "easeInOutSine"
            });
        }
    }

    function animateOrbs() {
        anime({
            targets: ".bg-orb",
            translateX: function () { return anime.random(-90, 90); },
            translateY: function () { return anime.random(-70, 70); },
            scale: function () { return 0.85 + Math.random() * 0.5; },
            duration: function () { return anime.random(7000, 13000); },
            delay: function () { return anime.random(0, 1500); },
            direction: "alternate",
            loop: true,
            easing: "easeInOutSine"
        });
    }

    function revealPage() {
        anime({
            targets: [".page-header", ".card"],
            opacity: [0, 1],
            translateY: [26, 0],
            duration: 900,
            delay: anime.stagger(130, { start: 120 }),
            easing: "easeOutCubic"
        });
    }

    if (!window.anime) {
        return;
    }

    if (reduceMotion) {
        return;
    }

    createSparkles();
    animateOrbs();
    animateSparkles();

    // Play the entrance only once per browser session so postbacks are not
    // interrupted by the whole page fading in again.
    var firstView = true;

    try {
        firstView = !window.sessionStorage || !sessionStorage.getItem("piIntroPlayed");
        if (window.sessionStorage) {
            sessionStorage.setItem("piIntroPlayed", "1");
        }
    } catch (e) {
        firstView = true;
    }

    if (firstView) {
        revealPage();
    }
})();
