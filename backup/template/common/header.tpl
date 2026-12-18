<!DOCTYPE html>
<html lang="<?php echo $lang; ?>">
    <head>
        <meta charset="utf-8">
        <meta name="format-detection" content="telephone=no">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <?php if (!empty($robots) || !empty($noindex_follow)) { ?><meta name="robots" content="<?php echo !empty($robots) ? $robots : 'noindex, follow'; ?>"><?php } ?>
        <base href="<?php echo $base; ?>">
        <title><?php echo $title; ?></title>
        <?php if ($description) { ?><meta name="description" content="<?php echo $description; ?>"><?php } ?>
        <?php if ($keywords) { ?><meta name="keywords" content="<?php echo $keywords; ?>"><?php } ?>
        <?php if (!empty($canonical)) { ?><link rel="canonical" href="<?php echo htmlspecialchars($canonical, ENT_QUOTES, 'UTF-8'); ?>"><?php } ?>
        <?php foreach ($links as $link) { ?><link href="<?php echo $link['href']; ?>" rel="<?php echo $link['rel']; ?>"><?php } ?>
        <link href="catalog/view/theme/uvelirmoscow_new/assets_new/fonts/onest-v9-cyrillic_latin-300.woff2" rel="preload" as="font" crossorigin>
        <link href="catalog/view/theme/uvelirmoscow_new/assets_new/fonts/onest-v9-cyrillic_latin-regular.woff2" rel="preload" as="font" crossorigin>
        <link href="catalog/view/theme/uvelirmoscow_new/assets_new/fonts/onest-v9-cyrillic_latin-600.woff2" rel="preload" as="font" crossorigin>
        <link href="catalog/view/theme/uvelirmoscow_new/assets_new/fonts/onest-v9-cyrillic_latin-700.woff2" rel="preload" as="font" crossorigin>
        <link rel="stylesheet" href="catalog/view/theme/uvelirmoscow_new/assets_new/css/styles.css?ver=15">
        <link rel="stylesheet" href="catalog/view/theme/uvelirmoscow_new/custom/css/custom.css?ver=12">

        <?php foreach ($styles as $style) { ?><link href="<?php echo $style['href']; ?>" rel="<?php echo $style['rel']; ?>" media="<?php echo $style['media']; ?>"><?php } ?>
        <script src="catalog/view/theme/uvelirmoscow_new/assets_new/js/jquery.min.js"></script>
        <?php foreach ($scripts as $script) { ?><script src="<?php echo $script; ?>"></script><?php } ?>
        <?php foreach ($analytics as $analytic) { echo $analytic; } ?>
        <meta name="yandex-verification" content="698cb79bf208169a" />

        <!-- Yandex.Metrika counter --> <script type="text/javascript">     (function(m,e,t,r,i,k,a){         m[i]=m[i]||function(){(m[i].a=m[i].a||[]).push(arguments)};         m[i].l=1*new Date();         for (var j = 0; j < document.scripts.length; j++) {if (document.scripts[j].src === r) { return; }}         k=e.createElement(t),a=e.getElementsByTagName(t)[0],k.async=1,k.src=r,a.parentNode.insertBefore(k,a)     })(window, document,'script','https://mc.yandex.ru/metrika/tag.js', 'ym');      ym(18227068, 'init', {webvisor:true, clickmap:true, ecommerce:"dataLayer", referrer: document.referrer, url: location.href, accurateTrackBounce:true, trackLinks:true}); </script> <noscript><div><img src="https://mc.yandex.ru/watch/18227068" style="position:absolute; left:-9999px;" alt="" /></div></noscript> <!-- /Yandex.Metrika counter -->
        <meta name="google-site-verification" content="ukxN5TOC8WJMToa0o5pDOPeIQTNbMXDv29-BkeQoyhw" />

    </head>
    <body>
        <header>
            <div class="header-nav">
                <a href="<?php echo $home; ?>" class="logo">
                    <img src="<?php echo htmlspecialchars($header_contacts_header_logo_url, ENT_QUOTES, 'UTF-8'); ?>" alt="Логотип UvelirMoscow Jewellery." width="214" height="58">
                </a>
                <button type="button" class="search-toggle">
                    <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#search"></use></svg>
                </button>
                <button type="button" class="header-toggle">
                    <span>Меню</span>
                </button>
            </div>
            <div class="header">
                <div class="header-top">
                    <ul class="top-menu">
                        <li class="top-menu__item">
							<a href="/uslugi/sertifikaty-i-podarochnye-karty" class="top-menu__link">
								<img src="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icon-giftcard.svg" alt="" width="24" height="24">
								<span>Подарочные карты</span>
							</a>
						</li>
						<li class="top-menu__item has-submenu">
							<span class="top-menu__link">
								<img src="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icon-info.svg" alt="" width="24" height="24">
								<span>Клиентам</span>
							</span>
							<ul class="top-submenu">
								<li class="top-submenu__item"><a href="/pokupatelyam/kak-zakazat">Как заказать</a></li>
								<li class="top-submenu__item"><a href="/pokupatelyam/kak-zakazat/zakaz-v-moskve">Заказ в&nbsp;Москве</a></li>
								<li class="top-submenu__item"><a href="/pokupatelyam/kak-zakazat/zakaz-onlajn-s-dostavkoj">Заказ онлайн с&nbsp;доставкой</a></li>
								<li class="top-submenu__item"><a href="/pokupatelyam/kak-zakazat/srochnyj-zakaz">Срочный заказ</a></li>
								<li class="top-submenu__item"><a href="/pokupatelyam/dostavka-i-oplata">Доставка и&nbsp;оплата</a></li>
								<li class="top-submenu__item"><a href="/pokupatelyam/garantii">Гарантии</a></li>
							</ul>
						</li>
						<li class="top-menu__item has-submenu">
							<span class="top-menu__link">
								<img src="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icon-briefcase.svg" alt="" width="24" height="24">
								<span>Сотрудничество</span>
							</span>
							<ul class="top-submenu">
								<li class="top-submenu__item"><a href="/o-studii/sotrudnichestvo">Партнерство и сотрудничество</a></li>
								<li class="top-submenu__item"><a href="/o-studii/optovikam-i-b2b">Оптовикам и&nbsp;B2B-клиентам</a></li>
							</ul>
						</li>
						<li class="top-menu__item has-submenu">
							<span class="top-menu__link">
								<img src="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icon-message-star.svg" alt="" width="24" height="24">
								<span>Отзывы и обзоры</span>
							</span>
							<ul class="top-submenu">
								<li class="top-submenu__item"><a href="/o-studii/nashi-raboty">Наши работы</a></li>
								<li class="top-submenu__item"><a href="/o-studii/otzyvy">Отзывы клиентов</a></li>
								<li class="top-submenu__item"><a href="/o-studii/obzory">Обзоры</a></li>
								<li class="top-submenu__item"><a href="/o-studii/stati">Статьи</a></li>
							</ul>
						</li>
						<li class="top-menu__item has-submenu">
							<span class="top-menu__link">
								<img src="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icon-necklaces.svg" alt="" width="24" height="24">
								<span>О студии</span>
							</span>
							<ul class="top-submenu">
								<li class="top-submenu__item"><a href="/o-studii">О ювелирной студии</a></li>
								<li class="top-submenu__item"><a href="/o-studii/rekvizity">Реквизиты</a></li>
								<li class="top-submenu__item"><a href="/o-studii/kontakty">Контакты</a></li>
							</ul>
						</li>
                        <li class="top-menu__item top-menu__only-icon<?php echo $wishlist_count > 0 ? ' active' : ''; ?>">
                            <a href="/izbrannoe" class="top-menu__link<?php echo $wishlist_count > 0 ? ' active' : ''; ?>">
                                <svg aria-hidden="true" viewBox="0 0 24 24"><path stroke="#e4cda4" stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M12.62 20.81c-.34.12-.9.12-1.24 0C8.48 19.82 2 15.69 2 8.69 2 5.6 4.49 3.1 7.56 3.1c1.82 0 3.43.88 4.44 2.24a5.53 5.53 0 0 1 4.44-2.24C19.51 3.1 22 5.6 22 8.69c0 7-6.48 11.13-9.38 12.12"/></svg>
                                <span>Избранное</span>
                            </a>
                        </li>
                        <li class="top-menu__item top-menu__only-icon<?php echo $viewed_count > 0 ? ' active' : ''; ?>">
                            <a href="/prosmotrennye-tovary" class="top-menu__link">
                                <svg aria-hidden="true" viewBox="0 0 24 24">
									<path stroke="#e4cda4" stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M21.257 13.038a1.69 1.69 0 0 0 0-2.076C19.764 9.013 16.182 5 12 5s-7.764 4.013-9.257 5.962a1.69 1.69 0 0 0 0 2.076C4.236 14.987 7.818 19 12 19s7.764-4.013 9.257-5.962"/>
									<path class="eye" stroke="#e4cda4" stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M12 15a3 3 0 1 0 0-6 3 3 0 0 0 0 6"/>
								</svg>
                                <span>Недавно смотрели</span>
                            </a>
                        </li>
                    </ul>
                    <button type="button" class="btn btn--small" data-modal="#modal-1">Заказать звонок</button>
                </div>
                
				<div class="search" data-search-url="<?php echo htmlspecialchars($header_search_url, ENT_QUOTES, 'UTF-8'); ?>" data-search-ajax-url="<?php echo htmlspecialchars($header_search_ajax_url, ENT_QUOTES, 'UTF-8'); ?>">
                    <div class="search__wrap">
                        <input type="text" inputmode="search" enterkeyhint="search" class="search__input" placeholder="Поиск" autocomplete="off" role="combobox" aria-label="Поиск товаров" aria-autocomplete="list" aria-expanded="false" aria-controls="header-search-dropdown">
                        <button type="button" class="search__btn search__btn-submit" aria-label="Найти">
                            <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#search" /></svg>
                        </button>
                        <button type="button" class="search__btn search__btn-reset" aria-label="Найти">
                            <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#close" /></svg>
                        </button>
                    </div>

                    <div class="search-dropdown" id="header-search-dropdown" hidden aria-label="Подсказки поиска"></div>
                </div>
				
				<a href="<?php echo $home; ?>" class="logo">
                    <img src="<?php echo htmlspecialchars($header_contacts_header_logo_url, ENT_QUOTES, 'UTF-8'); ?>" alt="Логотип UvelirMoscow Jewellery." width="214" height="58">
                </a>
                <div class="header-contacts">
					<ul class="header-additional">
                        <li class="search-toggle">
                            <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#search" /></svg>
                            <span>Поиск</span>
                        </li>
                        <li <?php echo $wishlist_count > 0 ? 'class="active"' : ''; ?>>
                            <a href="/izbrannoe"<?php echo $wishlist_count > 0 ? ' class="active"' : ''; ?>>
                                <svg aria-hidden="true" viewBox="0 0 24 24"><path stroke="#B84A27" stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M12.62 20.81c-.34.12-.9.12-1.24 0C8.48 19.82 2 15.69 2 8.69 2 5.6 4.49 3.1 7.56 3.1c1.82 0 3.43.88 4.44 2.24a5.53 5.53 0 0 1 4.44-2.24C19.51 3.1 22 5.6 22 8.69c0 7-6.48 11.13-9.38 12.12"/></svg>
                                <span>Избранное</span>
                            </a>
                        </li>
                        <li <?php echo $viewed_count > 0 ? 'class="active"' : ''; ?>>
                            <a href="/prosmotrennye-tovary">
                                <svg aria-hidden="true" viewBox="0 0 24 24"><path stroke="#B84A27" stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M21.257 13.038a1.69 1.69 0 0 0 0-2.076C19.764 9.013 16.182 5 12 5s-7.764 4.013-9.257 5.962a1.69 1.69 0 0 0 0 2.076C4.236 14.987 7.818 19 12 19s7.764-4.013 9.257-5.962"/>
									<path class="eye" stroke="#B84A27" stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M12 15a3 3 0 1 0 0-6 3 3 0 0 0 0 6"/></svg>
                                <span>Недавно смотрели</span>
                            </a>
                        </li>
                    </ul>
                    <a href="<?php echo htmlspecialchars($header_contacts_phone_href, ENT_QUOTES, 'UTF-8'); ?>" class="header-phone">
                        <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#phone" /></svg>
                        <span><?php echo htmlspecialchars($header_contacts_phone, ENT_QUOTES, 'UTF-8'); ?></span>
                    </a>
                    <button type="button" class="btn btn--small" data-modal="#modal-1">Заказать звонок</button>
                    <div class="header-address">Москва, Кузнецкий мост, дом 7, стр. 3</div>
                    <div class="header-hours">
                        <div class="header-hours__title">Режим работы:</div>
                        <div class="header-hours__item"><?php echo htmlspecialchars($header_contacts_work_weekdays, ENT_QUOTES, 'UTF-8'); ?></div>
                        <div class="header-hours__item"><?php echo htmlspecialchars($header_contacts_work_weekend, ENT_QUOTES, 'UTF-8'); ?></div>
                    </div>
                </div>
                <nav class="header-bottom">
                    <ul class="menu">
                        <?php foreach ($site_menu_items as $menu_index => $menu_item) { ?>
                        <?php
                        $catalog_menu = !empty($menu_item['catalog']);
                        $static_menu = !empty($menu_item['static']);
                        $has_submenu = !$static_menu && ($catalog_menu ? !empty($site_menu_catalog_categories) : !empty($menu_item['children']));
                        ?>
                        <li class="menu__item<?php echo $has_submenu ? ' has-submenu' : ''; ?>">
                            <a href="<?php echo htmlspecialchars($menu_item['link'], ENT_QUOTES, 'UTF-8'); ?>" class="menu__link">
                                <?php if ($menu_item['icon_url']) { ?><img src="<?php echo htmlspecialchars($menu_item['icon_url'], ENT_QUOTES, 'UTF-8'); ?>" alt="" width="24" height="24"><?php } ?>
                                <span><?php echo htmlspecialchars($menu_item['name'], ENT_QUOTES, 'UTF-8'); ?></span>
                            </a>
                            <?php if ($has_submenu) { ?>
                            <div class="submenu">
                                <div class="submenu__wrap">
                                    <?php if ($menu_item['title'] !== '' || $menu_item['text'] !== '') { ?>
                                    <div class="submenu__description">
                                        <?php if ($menu_item['title'] !== '') { ?><a href="" class="submenu__description-title"><?php echo htmlspecialchars($menu_item['title'], ENT_QUOTES, 'UTF-8'); ?></a><?php } ?>
                                        <?php if ($menu_item['text'] !== '') { ?><div class="submenu__description-text"><?php echo nl2br(htmlspecialchars($menu_item['text'], ENT_QUOTES, 'UTF-8')); ?></div><?php } ?>
                                    </div>
                                    <?php } ?>
                                    <div class="submenu__block">
                                        <?php if ($catalog_menu) { ?>
                                        <div class="submenu__aside">
                                            <?php foreach ($site_menu_catalog_categories as $category_index => $category) { ?>
                                            <a href="<?php echo htmlspecialchars(html_entity_decode($category['href'], ENT_QUOTES, 'UTF-8'), ENT_QUOTES, 'UTF-8'); ?>" class="submenu__category<?php echo $category_index === 0 ? ' active' : ''; ?>" data-category="catalog-<?php echo (int)$category['id']; ?>">
                                                <?php if ($category['icon']) { ?><img src="<?php echo htmlspecialchars($category['icon'], ENT_QUOTES, 'UTF-8'); ?>" alt="" width="32" height="32"><?php } ?>
                                                <span><?php echo htmlspecialchars($category['name'], ENT_QUOTES, 'UTF-8'); ?></span>
                                            </a>
                                            <?php } ?>
                                        </div>
                                        <?php foreach ($site_menu_catalog_categories as $category_index => $category) { ?>
                                        <div class="submenu__list<?php echo $category_index === 0 ? ' active' : ''; ?>" data-category="catalog-<?php echo (int)$category['id']; ?>">
                                            <?php $current_section = null; ?>
                                            <?php foreach ($category['children'] as $child) { ?>
                                            <?php if ($category['show_sections'] && $child['section_name'] !== '' && $child['section_name'] !== $current_section) { $current_section = $child['section_name']; ?>
                                            <div class="submenu__list-title"><?php echo htmlspecialchars($current_section, ENT_QUOTES, 'UTF-8'); ?></div>
                                            <?php } ?>
                                            <a href="<?php echo htmlspecialchars(html_entity_decode($child['href'], ENT_QUOTES, 'UTF-8'), ENT_QUOTES, 'UTF-8'); ?>" class="submenu__link">
                                                <?php if ($child['image']) { ?><img src="<?php echo htmlspecialchars($child['image'], ENT_QUOTES, 'UTF-8'); ?>" alt="" width="90" height="90" loading="lazy"><?php } ?>
                                                <span><?php echo htmlspecialchars($child['name'], ENT_QUOTES, 'UTF-8'); ?></span>
                                            </a>
                                            <?php } ?>
                                        </div>
                                        <?php } ?>
                                        <?php } else { ?>
                                        <div class="submenu__list active" data-category="menu-<?php echo (int)$menu_index; ?>">
                                            <?php foreach ($menu_item['children'] as $child) { ?>
                                            <a href="<?php echo htmlspecialchars($child['link'], ENT_QUOTES, 'UTF-8'); ?>" class="submenu__link">
                                                <?php if ($child['image_url']) { ?><img src="<?php echo htmlspecialchars($child['image_url'], ENT_QUOTES, 'UTF-8'); ?>" alt="" width="90" height="90" loading="lazy"><?php } ?>
                                                <span><?php echo htmlspecialchars($child['name'], ENT_QUOTES, 'UTF-8'); ?></span>
                                            </a>
                                            <?php } ?>
                                        </div>
                                        <?php } ?>
                                    </div>
                                </div>
                            </div>
                            <?php } ?>
                        </li>
                        <?php } ?>
                    </ul>
                </nav>
            </div>
        </header>
