$(function(){
    Fancybox.bind("[data-fancybox]", {});

    if ($(".inputbox-phone").length > 0) {
        $(".inputbox-phone").mask("+7 (999) 999-99-99");
    }

    // search
    $(".search-toggle").on("click", function(){
        $("body").toggleClass("open-search");
    });

    $(".search__btn-reset").on("click", function(){
        var $search = $(this).closest(".search");
        $search.removeClass("filled");
        $("body").removeClass("open-search");
        $search.find(".search__input").val("");
    });

    $(document).on("input focus", ".search__input", function(){
        var $search = $(this).closest(".search");

        if ($(this).val().trim() !== "") {
            $search.addClass("filled");
        } else {
            $search.removeClass("filled");
        }
    });

    (function(){
        let mq = window.matchMedia("(max-width: 836px)");
        let $search = $(".search");

        if (!$search.length) {
            return;
        }

        let $originalParent = $search.parent();
        let moved = false;

        function moveSearch(){
            let mobile = mq.matches;

            if (mobile && !moved) {
                $(".header-nav").append($search.detach());
                moved = true;
            } else if (!mobile && moved) {
                $originalParent.append($search.detach());
                moved = false;
            }
        }

        moveSearch();

        if (mq.addEventListener) {
            mq.addEventListener("change", moveSearch);
        } else {
            $(window).on("resize", moveSearch);
        }
    })();
    // end search

    if ($(".about").length > 0) {
        let swiperAbout = new Swiper(".about", {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            breakpoints: {
                837: {
                    slidesPerView: 2,
                    spaceBetween: 20,
                    navigation: {
                        enabled: false
                    }
                },
                1351: {
                    slidesPerView: 2,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".about-videos.swiper").length > 0) {
        let swiperVideos = new Swiper(".about-videos.swiper", {
            slidesPerView: 2,
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                600: {
                    slidesPerView: 3,
                    spaceBetween: 20
                },
                837: {
                    slidesPerView: 5,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 5,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".services").length > 0) {
        let swiperServices = new Swiper(".services", {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                837: {
                    slidesPerView: 3,
                    spaceBetween: 20,
                    navigation: {
                        enabled: false
                    }
                },
                1351: {
                    slidesPerView: 3,
                    spaceBetween: 30,
                    navigation: {
                        enabled: false
                    }
                }
            }
        });
    }

    if ($(".ideas").length > 0) {
        let swiperIdeas = new Swiper(".ideas", {
            slidesPerView: 1,
            spaceBetween: 20,
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            breakpoints: {
                600: {
                    slidesPerView: 'auto'
                },
                837: {
                    slidesPerView: 2,
                    spaceBetween: 20,
                    navigation: {
                        enabled: true
                    }
                },
                1351: {
                    slidesPerView: 2,
                    spaceBetween: 20,
                    navigation: {
                        enabled: false
                    }
                }
            }
        });
    }

    if ($(".company").length > 0) {
        let swiperCompany = new Swiper(".company", {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                837: {
                    slidesPerView: 3,
                    spaceBetween: 20,
                    navigation: {
                        enabled: false
                    }
                },
                1351: {
                    slidesPerView: 3,
                    spaceBetween: 30,
                    navigation: {
                        enabled: false
                    }
                }
            }
        });
    }

    if ($(".reviews.swiper").length > 0) {
        let swiperReviews = new Swiper(".reviews.swiper", {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                837: {
                    slidesPerView: 2,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 2,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".reviews-texts").length > 0) {
        let swiperReviewsText = new Swiper(".reviews-texts", {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                nextEl: ".swiper-button-next",
                prevEl: ".swiper-button-prev"
            },
            pagination: {
                el: ".swiper-pagination",
                type: "fraction"
            },
            breakpoints: {
                837: {
                    slidesPerView: 2,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 3,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".process").length > 0) {
        let swiperProcess = new Swiper(".process", {
            slidesPerView: 1,
            effect: 'fade',
            fadeEffect: {
                crossFade: true
            },
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        });
    }

    if ($(".examples.swiper").length > 0) {
        let swiperExamples = new Swiper(".examples.swiper", {
            slidesPerView: 2,
            spaceBetween: 10,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                500: {
                    slidesPerView: 3,
                    spaceBetween: 10
                },
                837: {
                    slidesPerView: 4,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 4,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".employees.swiper").length > 0) {
        let swiperEmployees = new Swiper(".employees.swiper", {
            slidesPerView: 2,
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                837: {
                    slidesPerView: 3,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 4,
                    spaceBetween: 30
                },
                1591: {
                    slidesPerView: 5,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".own-materials").length > 0) {
        let swiperOwnMaterials = new Swiper(".own-materials", {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                837: {
                    slidesPerView: 3,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 3,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".prices-items").length > 0) {
        let swiperPrices = new Swiper(".prices-items", {
            slidesPerView: 1,
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                600: {
                    slidesPerView: 2,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 4,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".variants").length > 0) {
        let swiperVariants = new Swiper(".variants", {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                837: {
                    slidesPerView: 3,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 3,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".variants-4").length > 0) {
        let swiperVariants = new Swiper(".variants-4", {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                837: {
                    slidesPerView: 4,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 4,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".catalog-slider").length > 0) {
        let swiperPrices = new Swiper(".catalog-slider", {
            slidesPerView: 2,
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                837: {
                    slidesPerView: 3,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 4,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".material-works").length > 0) {
        let swiperMaterials = new Swiper(".material-works", {
            slidesPerView: 1,
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                600: {
                    slidesPerView: 2,
                    spaceBetween: 20
                },
                837: {
                    slidesPerView: 3,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 4,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".inner-services").length > 0) {
        let swiperServices = new Swiper(".inner-services", {
            slidesPerView: 1,
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                600: {
                    slidesPerView: 2,
                    spaceBetween: 20
                },
                837: {
                    slidesPerView: 3,
                    spaceBetween: 20
                },
                1351: {
                    slidesPerView: 4,
                    spaceBetween: 30
                }
            }
        });
    }

    if ($(".inner-slider.swiper").length > 0) {
        let swiperInner = new Swiper(".inner-slider.swiper", {
            slidesPerView: 1,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        });
    }

    if ($(".inner-pictures").length > 0) {
        let swiperBeforeAfter = new Swiper(".inner-pictures", {
            slidesPerView: 1,
            navigation: {
                enabled: true,
                nextEl: '.inner-pictures-next',
                prevEl: '.inner-pictures-prev'
            },
            pagination: {
                el: '.inner-pictures-pagination',
                type: 'fraction'
            }
        });
    }

    if ($(".order-ways__list").length > 0) {
        let swiperServices = new Swiper(".order-ways__list", {
            slidesPerView: 1,
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                600: {
                    slidesPerView: 2,
                    spaceBetween: 20,
                    navigation: {
                        enabled: true
                    }
                },
                1351: {
                    slidesPerView: 2,
                    spaceBetween: 30,
                    navigation: {
                        enabled: true
                    }
                },
                1591: {
                    slidesPerView: 3,
                    spaceBetween: 30,
                    navigation: {
                        enabled: false
                    }
                }
            }
        });
    }

    function initGalleryThumbs({
    $gallery,
            thumbsSelector,
            mainSelector,
            nextSelector,
            perView = 5,
            breakpointsSpace = { 837: 6, 1351: 15, 1591: 20 },
            breakpointsPerView = { 837: 5, 1351: 5, 1591: 5 }
    }) {
        const $thumbsEl = $gallery.find(thumbsSelector)[0];
        const $mainEl = $gallery.find(mainSelector)[0];

        if (!$thumbsEl || !$mainEl)
            return;

        const thumbsCount = $thumbsEl.querySelectorAll(".swiper-slide").length;
        const mainCount = $mainEl.querySelectorAll(".swiper-slide").length;

        const goTo = (swiper, index) => {
            if (swiper.params.loop)
                swiper.slideToLoop(index);
            else
                swiper.slideTo(index);
        };

        const thumbsSwiper = new Swiper($thumbsEl, {
            direction: "horizontal",
            slidesPerView: perView,
            spaceBetween: 10,
            loop: thumbsCount > perView,
            breakpoints: {
                837: {direction: "horizontal", slidesPerView: breakpointsPerView[837], spaceBetween: breakpointsSpace[837]},
                1351: {direction: "vertical", slidesPerView: breakpointsPerView[1351], spaceBetween: breakpointsSpace[1351]},
                1591: {direction: "vertical", slidesPerView: breakpointsPerView[1591], spaceBetween: breakpointsSpace[1591]}
            },
            on: {
                init: (s) => updateLoopState(s),
                resize: (s) => updateLoopState(s)
            }
        });

        function updateLoopState(swiper){
            const view = swiper.params.slidesPerView;
            const needLoop = thumbsCount > view;

            $gallery.find(nextSelector).toggle(needLoop);

            if (swiper.params.loop === needLoop)
                return;

            swiper.params.loop = needLoop;
            swiper.loopDestroy();
            if (needLoop)
                swiper.loopCreate();
            swiper.update();
        }

        const mainSwiper = new Swiper($mainEl, {
            spaceBetween: 10,
            loop: mainCount > 1
        });

        function setActiveThumb(index){
            thumbsSwiper.slides.forEach(function(slide, i){
                const attr = slide.getAttribute("data-swiper-slide-index");
                const slideIndex = attr !== null ? Number(attr) : i;
                slide.classList.toggle("swiper-slide-thumb-active", slideIndex === index);
            });
        }

        setActiveThumb(0);

        $gallery.find(nextSelector).on("click", function(){
            mainSwiper.slideNext();
        });

        mainSwiper.on("slideChange", function(){
            const index = mainSwiper.realIndex;
            setActiveThumb(index);
            goTo(thumbsSwiper, index);
        });

        $gallery.on("click", thumbsSelector + " .swiper-slide", function(){
            const index = thumbsSwiper.params.loop
                    ? Number($(this).attr("data-swiper-slide-index"))
                    : thumbsSwiper.slides.indexOf(this);

            if (Number.isNaN(index) || index < 0)
                return;
            goTo(mainSwiper, index);
        });
    }

    // Блок «work»
    if ($(".work__gallery").length > 0) {
        initGalleryThumbs({
            $gallery: $(".work__gallery"),
            thumbsSelector: ".work-thumbs",
            mainSelector: ".work-image",
            nextSelector: ".work-thumbs-wrap .swiper-button-next"
        });
    }

    // Блок «product»
    if ($(".product__gallery").length > 0) {
        initGalleryThumbs({
            $gallery: $(".product__gallery"),
            thumbsSelector: ".product-thumbs",
            mainSelector: ".product-main",
            nextSelector: ".product-thumbs-wrap .swiper-button-next"
        });
    }

    function scopeSwiperOptions(el, options){
        let opts = Object.assign({}, options);

        if (opts.navigation) {
            let nav = Object.assign({}, opts.navigation);
            let nextEl = el.querySelector('.swiper-button-next');
            let prevEl = el.querySelector('.swiper-button-prev');

            if (nextEl || prevEl) {
                if (nextEl)
                    nav.nextEl = nextEl;
                if (prevEl)
                    nav.prevEl = prevEl;
            } else {
                nav.enabled = false;
            }

            opts.navigation = nav;
        }

        if (opts.pagination) {
            let pag = Object.assign({}, opts.pagination);

            if (typeof pag.el === 'string') {
                let pagEl = el.querySelector(pag.el);

                if (pagEl) {
                    pag.el = pagEl;
                } else {
                    pag.enabled = false;
                }
            }

            opts.pagination = pag;
        }

        return opts;
    }

    function responsiveSwiper({ selector, breakpoint = 837, options = {} }) {
        let swipers = [];
        let resizeTimer;

        function destroyAll(){
            swipers.forEach(function(swiper){
                swiper.destroy(true, true);
            });
            swipers = [];
        }

        function init(){
            let windowWidth = window.innerWidth;
            let $slider = $(selector);

            if ($slider.length === 0)
                return;

            if (windowWidth >= breakpoint) {
                destroyAll();
            } else if (swipers.length === 0) {
                $slider.each(function(){
                    swipers.push(new Swiper(this, scopeSwiperOptions(this, options)));
                });
            }
        }

        init();

        $(window).on('resize', function(){
            clearTimeout(resizeTimer);
            resizeTimer = setTimeout(init, 150);
        });

        return init;
    }

    let initMomentsSwiper = responsiveSwiper({
        selector: ".moments",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initGuaranteesSwiper = responsiveSwiper({
        selector: ".guarantees",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initDocumentsSwiper = responsiveSwiper({
        selector: ".documents",
        breakpoint: 837,
        options: {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            },
            breakpoints: {
                837: {
                    slidesPerView: 2,
                    spaceBetween: 20
                }
            }
        }
    });

    let initStonesSwiper = responsiveSwiper({
        selector: ".stones",
        breakpoint: 600,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initHistorySwiper = responsiveSwiper({
        selector: ".history__list",
        breakpoint: 600,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20
        }
    });

    let initWhySwiper = responsiveSwiper({
        selector: ".why",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initMaterials = responsiveSwiper({
        selector: ".materials",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initConstructions = responsiveSwiper({
        selector: ".constructions",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initMaterialBenefits = responsiveSwiper({
        selector: ".material-benefits",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initBenefits = responsiveSwiper({
        selector: ".benefits",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initPrices = responsiveSwiper({
        selector: ".prices",
        breakpoint: 600,
        options: {
            slidesPerView: 1,
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initSteps = responsiveSwiper({
        selector: ".steps",
        breakpoint: 837,
        options: {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initSurfaces = responsiveSwiper({
        selector: ".surfaces",
        breakpoint: 600,
        options: {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initBrands = responsiveSwiper({
        selector: ".brands",
        breakpoint: 600,
        options: {
            slidesPerView: 'auto',
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initMaterialsPluses = responsiveSwiper({
        selector: ".material-pluses",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initExtra = responsiveSwiper({
        selector: ".inner-extras.swiper",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initExtra4 = responsiveSwiper({
        selector: ".inner-extras-4.swiper",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initLinks = responsiveSwiper({
        selector: ".inner-links",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initLinks3 = responsiveSwiper({
        selector: ".inner-links-3",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });

    let initServices = responsiveSwiper({
        selector: ".services-grid",
        breakpoint: 837,
        options: {
            slidesPerView: "auto",
            spaceBetween: 20,
            navigation: {
                enabled: true,
                nextEl: '.swiper-button-next',
                prevEl: '.swiper-button-prev'
            },
            pagination: {
                el: '.swiper-pagination',
                type: 'fraction'
            }
        }
    });


    $(".idea__title").on("click", function(){
        $(this).parents(".idea__info").toggleClass("show");
    });

    $(".faq-item__question").on("click", function(){
        $(this).parents(".faq-item").toggleClass("open");
    });

    $(".footer-menu__title").on("click", function(e){
        if (isMobileMenu()) {
            e.preventDefault();
            $(this).parents(".footer-menu__item").toggleClass("open");
        }
    });

    var mobileMenuMq = window.matchMedia("(max-width: 836px)");

    function isMobileMenu(){
        return mobileMenuMq.matches;
    }

    var $header = $("header");
    var $headerPlaceholder = $("<div>", {"class": "header-placeholder"});
    var headerFixedHeight = 0;
    var headerFixed = false;
    var headerResizeTimer;

    function updateHeaderFixed(){
        if (!$header.length) {
            return;
        }

        if (isMobileMenu()) {
            if (headerFixed) {
                headerFixed = false;
                $header.removeClass("fixed").css("--header-height", "");
                $headerPlaceholder.detach();
            }
            return;
        }

        if (!headerFixed) {
            headerFixedHeight = $header.outerHeight();
        }

        var scrollTop = $(window).scrollTop();

        if (scrollTop > headerFixedHeight) {
            if (!headerFixed) {
                $headerPlaceholder.css("height", headerFixedHeight);
                $header.after($headerPlaceholder);
                $header.addClass("fixed");
                headerFixed = true;
            }

            $header.css("--header-height", $header.outerHeight() + "px");
        } else if (scrollTop < headerFixedHeight) {
            if (headerFixed) {
                headerFixed = false;
                $header.removeClass("fixed").css("--header-height", "");
                $headerPlaceholder.detach();
            }
        }
    }

    if ($header.length) {
        updateHeaderFixed();

        $(window).on("scroll", updateHeaderFixed);
        $(window).on("load", updateHeaderFixed);
        $(window).on("resize", function(){
            clearTimeout(headerResizeTimer);
            headerResizeTimer = setTimeout(updateHeaderFixed, 150);
        });
    }

    function resetMobileSubmenus(){
        $("header").removeClass("open-submenu open-thirdmenu");
        $("header").find(".has-submenu.active").removeClass("active");
        $("header").find(".submenu__list > .submenu__description-title").remove();
        $("header").find(".top-submenu > .submenu__description-title").remove();
    }

    function activateSubmenuCategory($category){
        var category = $category.data("category");
        var $block = $category.closest(".submenu__block");
        var $list = $block.find('.submenu__list[data-category="' + category + '"]');

        if (!$list.length) {
            return $();
        }

        $block.find(".submenu__category").removeClass("active");
        $block.find(".submenu__list").removeClass("active");
        $category.addClass("active");
        $list.addClass("active");

        return $list;
    }

    $(".header-toggle").on("click", function(){
        $("body").toggleClass("open-menu");
        resetMobileSubmenus();
        updateHeaderFixed();
    });

    $(".has-submenu > a").on("click", function(e){
        if (!isMobileMenu()) {
            return;
        }

        e.preventDefault();

        var $item = $(this).parent();
        var $header = $(this).closest("header");
        var $topSubmenu = $item.children(".top-submenu");
        var title = $(this).html();
        var titleHref = $(this).attr("href");

        $(".has-submenu").not($item).removeClass("active");
        $item.addClass("active");
        $header.removeClass("open-thirdmenu").addClass("open-submenu");
        $header.find(".submenu__list > .submenu__description-title").remove();
        $header.find(".top-submenu > .submenu__description-title").remove();

        if ($topSubmenu.length) {
            $topSubmenu.prepend(
                    $("<li>", {"class": "submenu__description-title"}).html(title + '<span class="submenu__description-back">Перейти в раздел</span>')
                    );
        } else {
            $item.find(".submenu__description > .submenu__description-title")
                    .html(title + '<span class="submenu__description-back">Перейти в раздел</span>')
                    .attr("href", titleHref);
        }
    });

    $(document).on("click", ".submenu__description-title", function(e){
        if (!isMobileMenu()) {
            return;
        }

        if ($(e.target).closest(".submenu__description-back").length) {
            return;
        }

        e.preventDefault();

        var $title = $(this);
        var $header = $title.closest("header");

        if ($title.parent().hasClass("submenu__list")) {
            $header.removeClass("open-thirdmenu");
            $title.remove();
            return;
        }

        resetMobileSubmenus();
    });

    $(".menu__item.has-submenu").on("mouseenter", function(){
        if (isMobileMenu()) {
            return;
        }

        var $submenu = $(this).children(".submenu");

        if (!$submenu.length) {
            return;
        }

        $(".submenu").not($submenu).removeClass("show");
        $submenu.addClass("show");
    }).on("mouseleave", function(){
        if (isMobileMenu()) {
            return;
        }

        $(this).children(".submenu").removeClass("show");
    });

    $(".submenu").on("mouseenter", function(e){
        if (isMobileMenu()) {
            return;
        }

        if (!$(e.target).closest(".submenu__wrap").length) {
            $(this).removeClass("show");
        }
    });

    $(".submenu__wrap").on("mouseleave", function(){
        if (isMobileMenu()) {
            return;
        }

        $(this).closest(".submenu").removeClass("show");
    });

    $(".submenu__category").on("mouseenter", function(){
        if (isMobileMenu()) {
            return;
        }

        activateSubmenuCategory($(this));
    }).on("click", function(e){
        if (!isMobileMenu()) {
            return;
        }

        e.preventDefault();

        var $category = $(this);
        var $block = $category.closest(".submenu__block");
        var $list;

        $block.find(".submenu__list > .submenu__description-title").remove();
        $list = activateSubmenuCategory($category);

        if (!$list.length) {
            return;
        }

        $list.prepend(
                $("<a>", {
                    "class": "submenu__description-title",
                    "href": $category.attr("href")
                }).html($category.html() + '<span class="submenu__description-back">Перейти в раздел</span>')
                );
        $category.closest("header").addClass("open-thirdmenu");
    });

    mobileMenuMq.addEventListener("change", function(e){
        if (!e.matches) {
            $("body").removeClass("open-menu");
            resetMobileSubmenus();
            $(".submenu").removeClass("show");
            closeTooltips();
        }

        updateHeaderFixed();
    });

    var tooltipViewportPad = 8;
    var tooltipGap = 6;

    function resetTooltipPosition($tooltip){
        $tooltip.find(".tooltip__text").css({
            transform: "",
            position: "",
            top: "",
            left: "",
            right: "",
            bottom: ""
        });
    }

    function closeTooltips($except){
        var $open = $(".tooltip.open");

        if ($except) {
            $open = $open.not($except);
        }

        $open.each(function(){
            resetTooltipPosition($(this));
        }).removeClass("open");
    }

    function fitTooltipToViewport($tooltip){
        var $text = $tooltip.find(".tooltip__text");
        var $icon = $tooltip.find(".tooltip__icon");
        var el = $text[0];
        var icon = $icon[0];
        var iconRect;
        var pad = tooltipViewportPad;
        var vw;
        var width;
        var height;
        var left;

        if (!el || !icon) {
            return;
        }

        $text.css({
            transform: "",
            position: "",
            top: "",
            left: "",
            right: "",
            bottom: ""
        });

        iconRect = icon.getBoundingClientRect();
        width = el.offsetWidth;
        height = el.offsetHeight;
        vw = document.documentElement.clientWidth;
        left = iconRect.right - width;

        if (left < pad) {
            left = pad;
        }

        if (left + width > vw - pad) {
            left = vw - pad - width;
        }

        if (left < pad) {
            left = pad;
        }

        $text.css({
            position: "fixed",
            top: (iconRect.top - height - tooltipGap) + "px",
            left: left + "px",
            right: "auto",
            bottom: "auto",
            transform: "none"
        });
    }

    function repositionActiveTooltips(){
        $(".tooltip.open").each(function(){
            fitTooltipToViewport($(this));
        });

        if (!isMobileMenu()) {
            $(".tooltip:hover").not(".open").each(function(){
                fitTooltipToViewport($(this));
            });
        }
    }

    $(document).on("click", ".tooltip__icon", function(e){
        if (!isMobileMenu()) {
            return;
        }

        e.preventDefault();
        e.stopPropagation();

        var $tooltip = $(this).closest(".tooltip");

        closeTooltips($tooltip);
        $tooltip.toggleClass("open");

        if ($tooltip.hasClass("open")) {
            fitTooltipToViewport($tooltip);
        } else {
            resetTooltipPosition($tooltip);
        }
    });

    $(document).on("click", function(e){
        if (!isMobileMenu()) {
            return;
        }

        if (!$(e.target).closest(".tooltip").length) {
            closeTooltips();
        }
    });

    $(document).on("mouseenter", ".tooltip", function(){
        if (isMobileMenu()) {
            return;
        }

        fitTooltipToViewport($(this));
    });

    $(document).on("mouseleave", ".tooltip", function(){
        if (isMobileMenu()) {
            return;
        }

        resetTooltipPosition($(this));
    });

    $(window).on("resize", repositionActiveTooltips);
    window.addEventListener("scroll", repositionActiveTooltips, true);

    var typesMoreScrollTop = 0;

    $(".types-more").on("click", function(){
        var $btn = $(this);
        var $types = $(".types");
        var collapsing = $types.hasClass("collapsed");

        if (!collapsing) {
            typesMoreScrollTop = $(window).scrollTop();
        }

        $types.toggleClass("collapsed");
        $btn.text($types.hasClass("collapsed") ? "Свернуть" : "Показать еще");

        if (collapsing) {
            $("html, body").stop(true).animate({
                scrollTop: typesMoreScrollTop
            }, 300);
        }
    });

    function initCatalogPopulars(){
        $(".catalog-populars").each(function(){
            var $block = $(this);
            var $list = $block.find(".catalog-populars__list");
            var $more = $block.find(".catalog-populars__more");
            var listEl = $list[0];

            if (!listEl || !$more.length) {
                return;
            }

            var isExpanded = $list.hasClass("show");
            var isOverflowing = listEl.scrollHeight > parseInt($list.css('max-height'));

            $more.toggle(isExpanded || isOverflowing);
        });
    }

    var catalogPopularsResizeTimer;

    initCatalogPopulars();

    $(window).on("load resize", function(){
        clearTimeout(catalogPopularsResizeTimer);
        catalogPopularsResizeTimer = setTimeout(initCatalogPopulars, 150);
    });

    $(".catalog-populars__more").on("click", function(){
        var $block = $(this).closest(".catalog-populars");
        var $list = $block.find(".catalog-populars__list");

        $list.toggleClass("show");
        $(this).text($list.hasClass("show") ? "Свернуть" : "Показать еще");
    });

    $(".catalog-view").on("click", function(){
        var view = $(this).data("catalog");

        if ($(this).hasClass("active") || !view) {
            return;
        }

        $(".catalog-view").removeClass("active");
        $(this).addClass("active");
        $(".catalog-list").removeClass("list grid").addClass(view);
    });


    $(".js-tabs").each(function(){
        $(this).find(".js-tabs__pane").each(function(){
            $(this).prop("hidden", !$(this).hasClass("active"));
        });
    });

    $(document).on("click", ".js-tabs__btn", function(){
        var $btn = $(this);
        var tabId = $btn.attr("data-tab");

        if ($btn.hasClass("active") || !tabId) {
            return;
        }

        var $group = $btn.closest(".js-tabs");

        $group.find(".js-tabs__btn").removeClass("active");
        $btn.addClass("active");
        $group.find(".js-tabs__pane").removeClass("active").prop("hidden", true);
        $group.find(".js-tabs__pane[data-tab='" + tabId + "']").addClass("active").prop("hidden", false);
    });


    $(".products__toggle").on("click", function(){
        $(this).parents(".products__item").toggleClass("show");
    });


    // filter-range-slider
    document.querySelectorAll('.filter-range').forEach(el => {
        var slider = el.querySelector('.filter-range__slider');
        var inputMin = el.querySelector('.filter-range__min');
        var inputMax = el.querySelector('.filter-range__max');

        var inputs = [
            inputMin,
            inputMax
        ];

        var minValue = parseInt(inputMin.dataset.value, 10);
        var maxValue = parseInt(inputMax.dataset.value, 10);

        var format = wNumb({
            decimals: 0,
            thousand: ' '
        });

        var formatInputValue = function(value, handle){
            return (handle === 0 ? 'от ' : 'до ') + format.to(value) + ' руб.';
        };

        inputMin.value = formatInputValue(minValue, 0);
        inputMax.value = formatInputValue(maxValue, 1);

        noUiSlider.create(slider, {
            start: [minValue, maxValue],
            step: 1,
            connect: true,
            range: {
                'min': minValue,
                'max': maxValue
            },
            format: format
        });

        slider.noUiSlider.on('update', function(values, handle, unencoded){
            inputs[handle].value = formatInputValue(unencoded[handle], handle);
        });
    }, false);


    $(".filter-item__more").on("click", function(){
        var $block = $(this).closest(".filter-item");
        var $list = $block.find(".filter-item__list");

        $list.toggleClass("collapsed");
        $(this).text($list.hasClass("collapsed") ? "Показать еще" : "Свернуть");
    });


    $(".filter-toggle").on("click", function(e){
        e.stopPropagation();
        $("body").toggleClass("open-filter");
    });

    $(".filter-back__close, .fv-mobile_close_box").on("click", function(){
        $("body").removeClass("open-filter");
    });

    $(document).on("click", function(e){
        if ($("body").hasClass("open-filter") && !$(e.target).closest(".fv-container").length) {
            $("body").removeClass("open-filter");
        }
    });


    $(".product-order__favorite").on("click", function(){
        var $btn = $(this);
        $btn.toggleClass("active");
        $btn.find("span").text($btn.hasClass("active") ? "Убрать из избранного" : "В избранное");
    });

    $(".product-block__title").on("click", function(){
        $(this).closest(".product-block").toggleClass("hide");
    });

    $(".product-stones__toggle").on("click", function(){
        var $block = $(this).closest(".product-stones").find(".product-stones__palette");
        $block.toggleClass("collapsed");
        $(this).text($block.hasClass("collapsed") ? "Развернуть палитру" : "Свернуть палитру");
    });


    // Функция для получения ширины скроллбара
    let scrollWidth = getScrollbarWidth();

    function getScrollbarWidth(){
        if (document.body.offsetHeight - window.innerHeight > 0) {
            let outer = document.createElement("div");
            outer.style.visibility = "hidden";
            outer.style.overflow = "scroll";
            outer.style.msOverflowStyle = "scrollbar";
            document.body.appendChild(outer);

            let inner = document.createElement("div");
            outer.appendChild(inner);
            let width = outer.offsetWidth - inner.offsetWidth;
            outer.parentNode.removeChild(outer);
            return width;
        }
        return 0;
    }

    $(window).on("resize", function(){
        scrollWidth = getScrollbarWidth();
    });


    // Модалки
    $("[data-modal]").on("click", function(){
        let modalId = $(this).data("modal");
        let modalTitle = $(this).data("modal-title");

        let $modal = $(modalId);
        let $title = $modal.find(".modal__title");

        if ($title.length && !$title.data("original-title")) {
            $title.data("original-title", $title.text());
        }

        if (modalTitle && $title.length) {
            $title.text(modalTitle);
        }

        $(".modal").removeClass("open");
        $modal.addClass("open");
        $("body").addClass("overflow").css("padding-right", scrollWidth);
    });

    $(".modal__close, .modal, .modal-close").on("click", function(e){
        if (e.target === this || $(e.target).hasClass("modal__close")) {
            let $modal = $(this).closest(".modal");
            let $title = $modal.find(".modal__title");

            if ($title.length && $title.data("original-title")) {
                $title.text($title.data("original-title"));
            }

            $modal.removeClass("open");
            $("body").removeClass("overflow").css("padding-right", 0);
        }
    });


    $(".favorites-popup__close").on("click", function(e){
        $(".favorites-popup").removeClass("show");
    });

    var $videoContainer = $('.inner-video');
    var $videoPreview = $videoContainer.find('.inner-video__preview');
    var $videoIframe = $videoContainer.find('.inner-video__frame');

    if ($videoPreview.length && $videoIframe.length) {
        $videoPreview.on('click', function(){
            var videoUrl = $videoIframe.attr('data-src');

            videoUrl += (videoUrl.indexOf('?') === -1 ? '?' : '&') + 'autoplay=1';

            $videoIframe.attr('src', videoUrl);
            $videoContainer.addClass('is-playing');
        });
    }

});

(function(){
    var PLACEHOLDER = '/catalog/view/theme/uvelirmoscow_new/assets_new/images/content/video-unavailable.webp';
    var done = false;

    function onBlocked(){
        if (done)
            return;
        done = true;

        // 1. Слайд с видео в главной галерее — меняем на картинку-заглушку
        document.querySelectorAll('.product-main__item iframe[src*="youtube.com"]').forEach(function(f){
            var slide = f.closest('.product-main__item');
            var m = f.src.match(/youtube\.com\/embed\/([\w-]+)/);
            var watchUrl = m ? 'https://www.youtube.com/watch?v=' + m[1] : f.src;

            slide.innerHTML =
                    '<a href="' + watchUrl + '" target="_blank" rel="noopener">' +
                    '<img src="' + PLACEHOLDER + '" alt="Видео на YouTube" width="600" height="600">' +
                    '</a>';
        });

        // 2. Превьюшки YouTube в миниатюрах
        document.querySelectorAll('.product-thumbs__item img[src*="ytimg.com"]').forEach(function(img){
            img.src = PLACEHOLDER;
            img.alt = 'Видео временно недоступно';
        });
    }

    // Берём ID видео из любого доступного источника (iframe или превью)
    var id = null;
    var iframe = document.querySelector('.product-main__item iframe[src*="youtube.com/embed/"]');
    var ytimg = document.querySelector('img[src*="ytimg.com/vi/"]');
    if (iframe) {
        id = (iframe.src.match(/embed\/([\w-]+)/) || [])[1];
    }
    if (!id && ytimg) {
        id = (ytimg.src.match(/\/vi\/([\w-]+)/) || [])[1];
    }

    if (id) {
        var probe = new Image();
        var timer = setTimeout(onBlocked, 2000); // не загрузилась за 2 сек — подменяем

        probe.onload = function(){
            clearTimeout(timer);
        }; // всё ок, ничего не делаем
        probe.onerror = function(){
            clearTimeout(timer);
            onBlocked();
        };

        probe.src = 'https://i.ytimg.com/vi/' + id + '/default.jpg?_=' + Date.now(); // кэшбастер
    }
})();
