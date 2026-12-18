        <footer>
            <div class="footer-top">
                <div class="footer-menu">
                    <div class="footer-menu__item">
                        <a href="/uslugi/izgotovlenie" class="footer-menu__title">Изготовление украшений</a>
                        <ul class="footer-menu__list">
                            <li><a href="/uslugi/izgotovlenie/kolca-na-zakaz">Кольца</a></li>
                            <li><a href="/uslugi/izgotovlenie/sergi-na-zakaz">Серьги</a></li>
                            <li><a href="/uslugi/izgotovlenie/braslety-na-zakaz">Браслеты</a></li>
                            <li><a href="/uslugi/izgotovlenie/cepochki-na-zakaz">Цепочки</a></li>
                            <li><a href="/uslugi/izgotovlenie/podveski-i-kulony-na-zakaz">Подвески и&nbsp;кулоны</a></li>
                            <li><a href="/uslugi/izgotovlenie/kolie-na-zakaz">Колье</a></li>
                            <li><a href="/uslugi/izgotovlenie/zaponki-na-zakaz">Запонки</a></li>
                            <li><a href="/uslugi/izgotovlenie/broshi-na-zakaz">Броши</a></li>
                            <li><a href="/uslugi/izgotovlenie/diademy-i-tiary-na-zakaz">Диадемы и&nbsp;тиары</a></li>
                            <li><a href="/uslugi/izgotovlenie/bodichejny-na-zakaz">Бодичейны</a></li>
                            <li><a href="/uslugi/izgotovlenie/talismany-i-amulety-na-zakaz">Талисманы и&nbsp;амулеты</a></li>
                            <li><a href="/uslugi/izgotovlenie/yuvelirnye-suveniry-zakaz">Сувениры и&nbsp;брелоки</a></li>
                            <li><a href="/uslugi/izgotovlenie/breloki-na-zakaz">Брелоки</a></li>
                        </ul>
                    </div>
                    <div class="footer-menu__item">
                        <a href="/uslugi" class="footer-menu__title">Услуги</a>
                        <ul class="footer-menu__list">
                            <li><a href="/uslugi/izgotovlenie">Изготовление ювелирных изделий</a></li>
                            <li><a href="/uslugi/izgotovlenie-iz-vashih-materialov">Изготовление из&nbsp;ваших материалов</a></li>
                            <li><a href="/uslugi/remont-yuvelirnyh-izdeliy">Ремонт ювелирных изделий</a></li>
                            <li><a href="/uslugi/dizajn-yuvelirnyh-izdeliy">Дизайн ювелирных изделий</a></li>
                            <li><a href="/uslugi/proverka-brilliantov-i-kamnej">Проверка бриллиантов (камней)</a></li>
                            <li><a href="/uslugi/sertifikaty-i-podarochnye-karty">Сертификаты и подарочные карты</a></li>
                        </ul>
                    </div>
                    <div class="footer-menu__item">
                        <a href="/pokupatelyam" class="footer-menu__title">Покупателям</a>
                        <ul class="footer-menu__list">
                            <li><a href="/pokupatelyam/dostavka-i-oplata">Доставка и&nbsp;оплата</a></li>
                            <li><a href="/pokupatelyam/garantii">Гарантии</a></li>
                            <li><a href="/pokupatelyam/kak-zakazat">Как заказать</a></li>
                            <li><a href="/pokupatelyam/pravila-podarochnyh-kart">Правила использования подарочных карт</a></li>
                        </ul>
                    </div>
                    <div class="footer-menu__item">
                        <a href="/o-studii" class="footer-menu__title">О&nbsp;студии</a>
                        <ul class="footer-menu__list">
                            <li><a href="/o-studii/nashi-raboty">Наши работы</a></li>
                            <li><a href="/o-studii/otzyvy">Отзывы</a></li>
                            <li><a href="/o-studii/obzory">Обзоры</a></li>
                            <li><a href="/o-studii/stati">Статьи</a></li>
                            <li><a href="/o-studii/sotrudnichestvo">Сотрудничество</a></li>
                            <li><a href="/o-studii/optovikam-i-b2b">Оптовикам и&nbsp;B2B сегменту</a></li>
                            <li><a href="/o-studii/rekvizity">Реквизиты</a></li>
                            <li><a href="/o-studii/kontakty">Контакты</a></li>
                        </ul>
                    </div>
                </div>
            </div>
            <div class="footer-contacts" itemscope itemtype="https://schema.org/LocalBusiness">
				<meta itemprop="name" content="UvelirMoscow">
				<meta itemprop="url" content="https://uvelirmoscow.ru/">
                <div class="footer-information">
                    <div class="footer-logo">
                        <img src="<?php echo htmlspecialchars($header_contacts_footer_logo_url, ENT_QUOTES, 'UTF-8'); ?>" alt="Логотип UvelirMoscow Jewellery." width="214" height="58" loading="lazy">
                    </div>
                    <div class="footer-copyrights">
                        &copy;&nbsp;2005&nbsp;&mdash; 2026&nbsp;ИП Хомич Олег Дмитриевич,  Все права защищены.
                    </div>
                </div>
                <div class="footer-contacts__item">
                    <div class="footer-contacts__title">Социальные сети</div>
                    <div class="socials">
                        <?php if ($header_contacts_socials) { ?>
                        <?php foreach ($header_contacts_socials as $social) { ?>
                        <a itemprop="sameAs" href="<?php echo htmlspecialchars($social['link'], ENT_QUOTES, 'UTF-8'); ?>" target="_blank" rel="noopener noreferrer" class="socials__item">
                            <img src="<?php echo htmlspecialchars($social['icon'], ENT_QUOTES, 'UTF-8'); ?>" alt="" width="30" height="30" loading="lazy">
                        </a>
                        <?php } ?>
                        <?php } else { ?>
                        <a itemprop="sameAs" href="https://max.ru/id490900906710_bot" target="_blank" class="socials__item">
                            <img src="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/social-max.webp" alt="Max." width="30" height="30" loading="lazy">
                        </a>
                        <a itemprop="sameAs" href="tg://resolve/?domain=UvelirMoscowbot" target="_blank" class="socials__item">
                            <img src="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/social-tg.svg" alt="Телеграм." width="30" height="30" loading="lazy">
                        </a>
                        <a itemprop="sameAs" href="https://vk.me/club46483382" target="_blank" class="socials__item">
                            <img src="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/social-vk.svg" alt="Вконтакте." width="30" height="30" loading="lazy">
                        </a>
                        <a itemprop="sameAs" href="https://wa.me/79264080071" target="_blank" class="socials__item">
                            <img src="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/social-wa.svg" alt="Whatsapp." width="30" height="30" loading="lazy">
                        </a>
                        <?php } ?>
                    </div>
                </div>
                <div class="footer-contacts__item" itemprop="address" itemscope itemtype="https://schema.org/PostalAddress">
                    <div class="footer-contacts__title">Адрес студии</div>
                    <div class="footer-contacts__text" itemprop="streetAddress">Москва, Кузнецкий мост, д.&nbsp;7, стр.&nbsp;3</div>
					<meta itemprop="addressLocality" content="Москва">
					<meta itemprop="addressCountry" content="RU">
                </div>
                <div class="footer-contacts__item">
                    <div class="footer-contacts__title">Режим работы</div>
                    <div class="footer-contacts__text"><?php echo htmlspecialchars($header_contacts_work_weekdays, ENT_QUOTES, 'UTF-8'); ?></div>
                    <div class="footer-contacts__text"><?php echo htmlspecialchars($header_contacts_work_weekend, ENT_QUOTES, 'UTF-8'); ?></div>
					<meta itemprop="openingHours" content="Mo-Fr 10:00-20:00">
					<meta itemprop="openingHours" content="Sa-Su 12:00-17:00">
                </div>
                <div class="footer-contacts__item">
                    <div class="footer-contacts__title">Контактная информация</div>
                    <a href="<?php echo htmlspecialchars($header_contacts_phone_href, ENT_QUOTES, 'UTF-8'); ?>" class="footer-contacts__phone">
                        <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#phone" /></svg>
                        <span itemprop="telephone"><?php echo htmlspecialchars($header_contacts_phone, ENT_QUOTES, 'UTF-8'); ?></span>
                    </a>
                    <button type="button" class="btn btn--small" data-modal="#modal-1">Заказать звонок</button>
                </div>
            </div>
            <div class="footer-links">
                <a href="/politika-obrabotku-personalnyh-dannyh">Политика конфиденциальности</a>
                <a href="/soglasie-na-obrabotku-dannyh">Согласие на обработку данных</a>
                <a href="/soglasie-na-rassylku">Согласие на рассылку</a>
                <a href="/pravila-sajta">Правила сайта</a>
                <a href="/rekomendatelnye-tehnologii">Рекомендательные технологии</a>
            </div>
            <div class="footer-bottom">
                <p>Полное или частичное воспроизведение материалов данного сайта разрешено только с&nbsp;указанием активной гиперссылки на&nbsp;источник и&nbsp;обязательным уведомлением администрации данного сайта.<br>
                    Все права на&nbsp;изображения ювелирных изделий на&nbsp;данном сайте принадлежат компании ИП&nbsp;Хомич Олег Дмитриевич.<br>
                    Обращаем Ваше внимание на&nbsp;то, что данный интернет-сайт носит исключительно информационный характер и&nbsp;ни&nbsp;при каких условиях не&nbsp;является публичной офертой, определяемой положениями Статьи 437 (2) Гражданского кодекса Российской Федерации.</p>
				<p>Индивидуальный предприниматель Хомич Олег Дмитриевич;<br>
					ОГРНИП: 304503812600066;<br>
					ИНН: 490900906710;<br>
					юридический адрес: г. Москва, ул. Кузнецкий мост, дом&nbsp;7, строение&nbsp;3, офис&nbsp;10.</p>
                <p class="center">UvelirMoscow®</p>
            </div>
        </footer>

        <?php if ($show_cookie_consent) { ?>
        <div class="cookies">
            <div class="cookies__text"><?php echo htmlspecialchars($cookie_consent_text, ENT_QUOTES, 'UTF-8'); ?></div>
            <button type="button" class="btn btn--medium cookie__button">Принять</button>
            <div class="cookies__error" role="alert"></div>
        </div>
        <?php } ?>

        <div class="modal modal--form" id="modal-1">
            <button type="button" class="modal__close">
                <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#close"></use></svg>
                <span>Закрыть</span>
            </button>
            <div class="modal__content">
                <div class="modal__body">
                    <div class="modal__title">Заказать звонок</div>
                    <form class="form" method="post" action="index.php?route=common/modal_form/send" novalidate data-modal-form="callback">
                        <input type="hidden" name="form_kind" value="callback">
                        <div class="form__row">
                            <label class="form__element">
                                <input type="text" name="name" class="inputbox" placeholder="Ваше имя*" maxlength="64" autocomplete="name">
                                <span class="error__text"></span>
                            </label>
                            <label class="form__element">
                                <input type="tel" name="phone" class="inputbox" placeholder="+7 (___) ___-__-__*" autocomplete="tel" inputmode="tel">
                                <span class="error__text"></span>
                            </label>
                        </div>
                        <div class="form__row">
                            <button type="submit" class="btn btn--medium">Оставить заявку</button>
                        </div>
                        <div class="form__row form__checkbox">
                            <label class="checkbox">
                                <input type="checkbox" name="consent" value="1">
                                <span class="checkbox__label">Я&nbsp;даю согласие на&nbsp;<a href="/soglasie-na-obrabotku-dannyh">обработку персональных данных</a></span>
                                <span class="error__text"></span>
                            </label>
                            <label class="checkbox">
                                <input type="checkbox" name="newsletter" value="1">
                                <span class="checkbox__label">Я&nbsp;даю согласие на&nbsp;<a href="/soglasie-na-rassylku">получение рекламных рассылок</a></span>
                            </label>
                            <div class="checkbox">Оставляя текущую заявку, я&nbsp;соглашаюсь, что сайт носит информационный характер и&nbsp;не&nbsp;является публичной офертой.</div>
                            <div class="checkbox"><a href="/politika-obrabotku-personalnyh-dannyh">Политика обработки персональных данных</a></div>
                        </div>
                        <div class="form__message" role="status" aria-live="polite"></div>
                    </form>
                </div>
            </div>
        </div>

        <div class="modal modal--form" id="modal-2">
            <button type="button" class="modal__close">
                <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#close"></use></svg>
                <span>Закрыть</span>
            </button>
            <div class="modal__content">
                <div class="modal__body">
                    <div class="modal__title">Рассчитать стоимость</div>
                    <form class="form" method="post" action="index.php?route=common/modal_form/send" novalidate data-modal-form="cost">
                        <input type="hidden" name="form_kind" value="cost">
                        <div class="form__row">
                            <label class="form__element">
                                <input type="text" name="name" class="inputbox" placeholder="Ваше имя*" maxlength="64" autocomplete="name">
                                <span class="error__text"></span>
                            </label>
                            <label class="form__element">
                                <input type="tel" name="phone" class="inputbox" placeholder="+7 (___) ___-__-__*" autocomplete="tel" inputmode="tel">
                                <span class="error__text"></span>
                            </label>
                        </div>
                        <div class="form__row">
                            <label class="form__element">
                                <select name="material" class="inputbox">
                                    <option value="" selected disabled>Тип материала</option>
                                    <option value="1">Золото</option>
                                    <option value="2">Серебро</option>
                                    <option value="3">Платина</option>
                                    <option value="4">Драгоценные камни</option>
                                    <option value="5">Полудрагоценные камни</option>
                                </select>
                            </label>
                            <label class="form__element">
                                <input type="text" name="weight" class="inputbox" placeholder="Вес материала (приблизительно)">
                            </label>
                        </div>
                        <div class="form__row">
                            <label class="form__element">
                                <textarea name="description" class="inputbox" placeholder="Желаемое изделие"></textarea>
                            </label>
                        </div>
                        <div class="form__row">
                            <button type="submit" class="btn btn--medium">Оставить заявку</button>
                        </div>
                        <div class="form__row form__checkbox">
                             <label class="checkbox">
                                <input type="checkbox" name="consent" value="1">
                                <span class="checkbox__label">Я&nbsp;даю согласие на&nbsp;<a href="/soglasie-na-obrabotku-dannyh">обработку персональных данных</a></span>
                                <span class="error__text"></span>
                            </label>
                            <label class="checkbox">
                                <input type="checkbox" name="newsletter" value="1">
                                <span class="checkbox__label">Я&nbsp;даю согласие на&nbsp;<a href="/soglasie-na-rassylku">получение рекламных рассылок</a></span>
                            </label>
                            <div class="checkbox">Оставляя текущую заявку, я&nbsp;соглашаюсь, что сайт носит информационный характер и&nbsp;не&nbsp;является публичной офертой.</div>
                            <div class="checkbox"><a href="/politika-obrabotku-personalnyh-dannyh">Политика обработки персональных данных</a></div>
                        </div>
                        <div class="form__message" role="status" aria-live="polite"></div>
                    </form>
                </div>
            </div>
        </div>

        <div class="modal modal--form" id="modal-3">
            <button type="button" class="modal__close">
                <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#close"></use></svg>
                <span>Закрыть</span>
            </button>
            <div class="modal__content">
                <div class="modal__body">
                    <div class="modal__title">Обсудить идею</div>
                    <form class="form" method="post" action="index.php?route=common/modal_form/send" novalidate data-modal-form="idea">
                        <input type="hidden" name="form_kind" value="idea">
                        <div class="form__row">
                            <label class="form__element">
                                <input type="text" name="name" class="inputbox" placeholder="Ваше имя*" maxlength="64" autocomplete="name">
                                <span class="error__text"></span>
                            </label>
                            <label class="form__element">
                                <input type="tel" name="phone" class="inputbox" placeholder="+7 (___) ___-__-__*" autocomplete="tel" inputmode="tel">
                                <span class="error__text"></span>
                            </label>
                        </div>
                        <div class="form__row">
                            <label class="form__element">
                                <textarea name="description" class="inputbox" placeholder="Описание идеи"></textarea>
                            </label>
                        </div>
                        <div class="form__row">
                            <button type="submit" class="btn btn--medium">Оставить заявку</button>
                        </div>
                        <div class="form__row form__checkbox">
                            <label class="checkbox">
                                <input type="checkbox" name="consent" value="1">
                                <span class="checkbox__label">Я&nbsp;даю согласие на&nbsp;<a href="/soglasie-na-obrabotku-dannyh">обработку персональных данных</a></span>
                                <span class="error__text"></span>
                            </label>
                            <label class="checkbox">
                                <input type="checkbox" name="newsletter" value="1">
                                <span class="checkbox__label">Я&nbsp;даю согласие на&nbsp;<a href="/soglasie-na-rassylku">получение рекламных рассылок</a></span>
                            </label>
                            <div class="checkbox">Оставляя текущую заявку, я&nbsp;соглашаюсь, что сайт носит информационный характер и&nbsp;не&nbsp;является публичной офертой.</div>
                            <div class="checkbox"><a href="/politika-obrabotku-personalnyh-dannyh">Политика обработки персональных данных</a></div>
                        </div>
                        <div class="form__message" role="status" aria-live="polite"></div>
                    </form>
                </div>
            </div>
        </div>

        <div class="modal modal--form" id="modal-4">
            <button type="button" class="modal__close">
                <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#close"></use></svg>
                <span>Закрыть</span>
            </button>
            <div class="modal__content">
                <div class="modal__body">
                    <div class="modal__title">Прислать фото</div>
                    <form class="form" method="post" action="index.php?route=common/modal_form/send" enctype="multipart/form-data" novalidate data-modal-form="photo">
                        <input type="hidden" name="form_kind" value="photo">
                        <div class="form__row">
                            <label class="form__element">
                                <input type="text" name="name" class="inputbox" placeholder="Ваше имя*" maxlength="64" autocomplete="name">
                                <span class="error__text"></span>
                            </label>
                            <label class="form__element">
                                <input type="tel" name="phone" class="inputbox" placeholder="+7 (___) ___-__-__*" autocomplete="tel" inputmode="tel">
                                <span class="error__text"></span>
                            </label>
                        </div>
                        <div class="form__row">
                            <label class="form__element">
                                <textarea name="description" class="inputbox" placeholder="Вставьте ссылки на референсы"></textarea>
                            </label>
                        </div>
                        <div class="form__row">
                            <label class="inputfile">
                                <input type="file" name="photo" accept="image/jpeg,image/png,image/webp">
                                <span class="inputfile__label">
                                    <span>Прикрепить фото</span>
                                    <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#download" /></svg>
                                </span>
                            </label>
                            <!--div class="inputfile">
                                <span class="inputfile__label">
                                    <span>Прикрепить фото</span>
                                    <span class="small">Загружено 3 фотографии</span>
                                    <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#close" /></svg>
                                </span>
                            </div-->
                        </div>
                        <div class="form__row">
                            <button type="submit" class="btn btn--medium">Оставить заявку</button>
                        </div>
                        <div class="form__row form__checkbox">
                            <label class="checkbox">
                                <input type="checkbox" name="consent" value="1">
                                <span class="checkbox__label">Я&nbsp;даю согласие на&nbsp;<a href="/soglasie-na-obrabotku-dannyh">обработку персональных данных</a></span>
                                <span class="error__text"></span>
                            </label>
                            <label class="checkbox">
                                <input type="checkbox" name="newsletter" value="1">
                                <span class="checkbox__label">Я&nbsp;даю согласие на&nbsp;<a href="/soglasie-na-rassylku">получение рекламных рассылок</a></span>
                            </label>
                            <div class="checkbox">Оставляя текущую заявку, я&nbsp;соглашаюсь, что сайт носит информационный характер и&nbsp;не&nbsp;является публичной офертой.</div>
                            <div class="checkbox"><a href="/politika-obrabotku-personalnyh-dannyh">Политика обработки персональных данных</a></div>
                        </div>
                        <div class="form__message" role="status" aria-live="polite"></div>
                    </form>
                </div>
            </div>
        </div>

        <div class="modal modal--form" id="modal-success">
            <button type="button" class="modal__close">
                <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#close"></use></svg>
                <span>Закрыть</span>
            </button>
            <div class="modal__content">
                <div class="modal__body">
                    <div class="modal__title">Спасибо! Заявка принята</div>
                    <div class="modal__text">Мы получили вашу заявку на консультацию. Специалист свяжется с вами в ближайшее время, чтобы обсудить детали.</div>
                    <div class="modal__button">
                        <button type="button" class="btn btn--medium modal-close">Закрыть</button>
                    </div>
                </div>
            </div>
        </div>

       <div class="modal" id="modal-table">
            <button type="button" class="modal__close">
                <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#close"></use></svg>
                <span>Закрыть</span>
            </button>
            <div class="modal__content">
                <div class="modal__body">
                    <div class="table table--small table--scroll">
                        <table>
                            <thead>
                                <tr>
                                    <th>Россия</th>
                                    <th>Европа</th>
                                    <th>США</th>
                                    <th>Великобритания</th>
                                    <th>Швейцария</th>
                                    <th>Китай</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>13.00</td>
                                    <td>EU41</td>
                                    <td>1.75</td>
                                    <td>C 1/2</td>
                                    <td>1</td>
                                    <td>1</td>
                                </tr>
                                <tr>
                                    <td>13.20</td>
                                    <td>EU41.5</td>
                                    <td>2</td>
                                    <td>D</td>
                                    <td>1.5</td>
                                    <td>1.5</td>
                                </tr>
                                <tr>
                                    <td>13.40</td>
                                    <td>EU42</td>
                                    <td>2.25</td>
                                    <td>D 1/2</td>
                                    <td>2</td>
                                    <td>2</td>
                                </tr>
                                <tr>
                                    <td>13.55</td>
                                    <td>EU42.5</td>
                                    <td>2.38</td>
                                    <td>E</td>
                                    <td>2.5</td>
                                    <td>2.5</td>
                                </tr>
                                <tr>
                                    <td>13.70</td>
                                    <td>EU43</td>
                                    <td>2.5</td>
                                    <td>E 1/3</td>
                                    <td>3</td>
                                    <td>3</td>
                                </tr>
                                <tr>
                                    <td>13.85</td>
                                    <td>EU43.5</td>
                                    <td>2.75</td>
                                    <td>E 2/3</td>
                                    <td>3.5</td>
                                    <td>3.5</td>
                                </tr>
                                <tr>
                                    <td>14.00</td>
                                    <td>EU44</td>
                                    <td>3</td>
                                    <td>F</td>
                                    <td>4</td>
                                    <td>4</td>
                                </tr>
                                <tr>
                                    <td>14.15</td>
                                    <td>EU44.5</td>
                                    <td>3.12</td>
                                    <td>F 1/3</td>
                                    <td>4.5</td>
                                    <td>4.5</td>
                                </tr>
                                <tr>
                                    <td>14.30</td>
                                    <td>EU45</td>
                                    <td>3.25</td>
                                    <td>F 2/3</td>
                                    <td>5</td>
                                    <td>5</td>
                                </tr>
                                <tr>
                                    <td>14.50</td>
                                    <td>EU45.5</td>
                                    <td>3.5</td>
                                    <td>G</td>
                                    <td>5.5</td>
                                    <td>5.5</td>
                                </tr>
                                <tr>
                                    <td>14.70</td>
                                    <td>EU46</td>
                                    <td>3.75</td>
                                    <td>G 1/3</td>
                                    <td>6</td>
                                    <td>6</td>
                                </tr>
                                <tr>
                                    <td>14.85</td>
                                    <td>EU46.5</td>
                                    <td>3.87</td>
                                    <td>G 2/3</td>
                                    <td>6.5</td>
                                    <td>6.5</td>
                                </tr>
                                <tr>
                                    <td>15.00</td>
                                    <td>EU47</td>
                                    <td>4</td>
                                    <td>H</td>
                                    <td>7</td>
                                    <td>7</td>
                                </tr>
                                <tr>
                                    <td>15.15</td>
                                    <td>EU47.5</td>
                                    <td>4.14</td>
                                    <td>H 1/2</td>
                                    <td>7.5</td>
                                    <td>7.5</td>
                                </tr>
                                <tr>
                                    <td>15.30</td>
                                    <td>EU48</td>
                                    <td>4.25</td>
                                    <td>I</td>
                                    <td>8</td>
                                    <td>8</td>
                                </tr>
                                <tr>
                                    <td>15.45</td>
                                    <td>EU48.5</td>
                                    <td>4:5</td>
                                    <td>I 1/2</td>
                                    <td>8,5</td>
                                    <td>8,5</td>
                                </tr>
                                <tr>
                                    <td>15.60</td>
                                    <td>EU49</td>
                                    <td>4.75</td>
                                    <td>J</td>
                                    <td>9</td>
                                    <td>9</td>
                                </tr>
                                <tr>
                                    <td>15.75</td>
                                    <td>EU49.5</td>
                                    <td>5</td>
                                    <td>J 1/2</td>
                                    <td>9.5</td>
                                    <td>9.5</td>
                                </tr>
                                <tr>
                                    <td>15.90</td>
                                    <td>EU50</td>
                                    <td>5.25</td>
                                    <td>K</td>
                                    <td>10</td>
                                    <td>10</td>
                                </tr>
                                <tr>
                                    <td>16.05</td>
                                    <td>EU50.5</td>
                                    <td>5.5</td>
                                    <td>K 1/3</td>
                                    <td>10.5</td>
                                    <td>10.5</td>
                                </tr>
                                <tr>
                                    <td>16.20</td>
                                    <td>EU51</td>
                                    <td>5.75</td>
                                    <td>K 2/3</td>
                                    <td>11</td>
                                    <td>11</td>
                                </tr>
                                <tr>
                                    <td>16.35</td>
                                    <td>EU51.5</td>
                                    <td>5.87</td>
                                    <td>L 1/3</td>
                                    <td>11.5</td>
                                    <td>11.5</td>
                                </tr>
                                <tr>
                                    <td>16.50</td>
                                    <td>EU52</td>
                                    <td>6</td>
                                    <td>L 2/3</td>
                                    <td>12</td>
                                    <td>12</td>
                                </tr>
                                <tr>
                                    <td>16.70</td>
                                    <td>EU52.5</td>
                                    <td>6.12</td>
                                    <td>M</td>
                                    <td>12.5</td>
                                    <td>12.5</td>
                                </tr>
                                <tr>
                                    <td>16.90</td>
                                    <td>EU53</td>
                                    <td>6.25</td>
                                    <td>M 1/2</td>
                                    <td>13</td>
                                    <td>13</td>
                                </tr>
                                <tr>
                                    <td>17.05</td>
                                    <td>EU53.5</td>
                                    <td>6.5</td>
                                    <td>N</td>
                                    <td>13.5</td>
                                    <td>13.5</td>
                                </tr>
                                <tr>
                                    <td>17.20</td>
                                    <td>EU54</td>
                                    <td>6.75</td>
                                    <td>N 1/3</td>
                                    <td>14</td>
                                    <td>14</td>
                                </tr>
                                <tr>
                                    <td>17.35</td>
                                    <td>EU54.5</td>
                                    <td>7</td>
                                    <td>N 2/3</td>
                                    <td>14.05</td>
                                    <td>14.05</td>
                                </tr>
                                <tr>
                                    <td>17.50</td>
                                    <td>EU55.5</td>
                                    <td>7.25</td>
                                    <td>O</td>
                                    <td>15</td>
                                    <td>15</td>
                                </tr>
                                <tr>
                                    <td>17.65</td>
                                    <td>EU55.5</td>
                                    <td>7.37</td>
                                    <td>O 1/3</td>
                                    <td>15.5</td>
                                    <td>15.5</td>
                                </tr>
                                <tr>
                                    <td>17.80</td>
                                    <td>EU56</td>
                                    <td>7.5</td>
                                    <td>O 2/3</td>
                                    <td>16</td>
                                    <td>16</td>
                                </tr>
                                <tr>
                                    <td>18.00</td>
                                    <td>EU56.5</td>
                                    <td>7.75</td>
                                    <td>P</td>
                                    <td>16.5</td>
                                    <td>16.5</td>
                                </tr>
                                <tr>
                                    <td>18.20</td>
                                    <td>EU57</td>
                                    <td>8</td>
                                    <td>P 1/2</td>
                                    <td>17</td>
                                    <td>17</td>
                                </tr>
                                <tr>
                                    <td>18.35</td>
                                    <td>EU57.5</td>
                                    <td>8.12</td>
                                    <td>Q</td>
                                    <td>17.5</td>
                                    <td>17.5</td>
                                </tr>
                                <tr>
                                    <td>18.50</td>
                                    <td>EU58</td>
                                    <td>8.25</td>
                                    <td>Q 1/3</td>
                                    <td>18</td>
                                    <td>18</td>
                                </tr>
                                <tr>
                                    <td>18.65</td>
                                    <td>EU58.5</td>
                                    <td>8.5</td>
                                    <td>Q 2/3</td>
                                    <td>18.5</td>
                                    <td>18.5</td>
                                </tr>
                                <tr>
                                    <td>18.80</td>
                                    <td>EU59</td>
                                    <td>8.75</td>
                                    <td>R</td>
                                    <td>19</td>
                                    <td>19</td>
                                </tr>
                                <tr>
                                    <td>18.95</td>
                                    <td>EU59.5</td>
                                    <td>8.87</td>
                                    <td>R 1/2</td>
                                    <td>19.5</td>
                                    <td>19.5</td>
                                </tr>
                                <tr>
                                    <td>19.10</td>
                                    <td>EU60</td>
                                    <td>9</td>
                                    <td>S</td>
                                    <td>20</td>
                                    <td>20</td>
                                </tr>
                                <tr>
                                    <td>19.25</td>
                                    <td>EU60.5</td>
                                    <td>9.25</td>
                                    <td>S 1/3</td>
                                    <td>20.5</td>
                                    <td>20.5</td>
                                </tr>
                                <tr>
                                    <td>19.40</td>
                                    <td>EU61</td>
                                    <td>9.5</td>
                                    <td>S 2/3</td>
                                    <td>21</td>
                                    <td>21</td>
                                </tr>
                                <tr>
                                    <td>19.55</td>
                                    <td>EU61.5</td>
                                    <td>9.75</td>
                                    <td>T</td>
                                    <td>21.5</td>
                                    <td>21.5</td>
                                </tr>
                                <tr>
                                    <td>19.70</td>
                                    <td>EU62</td>
                                    <td>10</td>
                                    <td>T 1/2</td>
                                    <td>22</td>
                                    <td>22</td>
                                </tr>
                                <tr>
                                    <td>19.85</td>
                                    <td>EU62.5</td>
                                    <td>10.12</td>
                                    <td>U</td>
                                    <td>22.5</td>
                                    <td>22.5</td>
                                </tr>
                                <tr>
                                    <td>20.00</td>
                                    <td>EU63</td>
                                    <td>10.25</td>
                                    <td>U 1/3</td>
                                    <td>23</td>
                                    <td>23</td>
                                </tr>
                                <tr>
                                    <td>20.20</td>
                                    <td>EU63.5</td>
                                    <td>10.5</td>
                                    <td>U 2/3</td>
                                    <td>23.5</td>
                                    <td>23.5</td>
                                </tr>
                                <tr>
                                    <td>20.40</td>
                                    <td>EU64</td>
                                    <td>10.75</td>
                                    <td>V</td>
                                    <td>24</td>
                                    <td>24</td>
                                </tr>
                                <tr>
                                    <td>20.55</td>
                                    <td>EU64.5</td>
                                    <td>10.87</td>
                                    <td>V 1/2</td>
                                    <td>24.5</td>
                                    <td>24.5</td>
                                </tr>
                                <tr>
                                    <td>20.70</td>
                                    <td>EU65</td>
                                    <td>11</td>
                                    <td>W</td>
                                    <td>25</td>
                                    <td>25</td>
                                </tr>
                                <tr>
                                    <td>20.85</td>
                                    <td>EU65.5</td>
                                    <td>11.25</td>
                                    <td>W 1/3</td>
                                    <td>25.5</td>
                                    <td>25.5</td>
                                </tr>
                                <tr>
                                    <td>21.00</td>
                                    <td>EU66</td>
                                    <td>11.5</td>
                                    <td>W 2/3</td>
                                    <td>26</td>
                                    <td>26</td>
                                </tr>
                                <tr>
                                    <td>21.15</td>
                                    <td>EU66.5</td>
                                    <td>11.62</td>
                                    <td>X</td>
                                    <td>26.5</td>
                                    <td>26.5</td>
                                </tr>
                                <tr>
                                    <td>21.30</td>
                                    <td>EU67</td>
                                    <td>11.75</td>
                                    <td>X 1/3</td>
                                    <td>27</td>
                                    <td>27</td>
                                </tr>
                                <tr>
                                    <td>21.45</td>
                                    <td>EU67.5</td>
                                    <td>12</td>
                                    <td>X 2/3</td>
                                    <td>27.5</td>
                                    <td>27.5</td>
                                </tr>
                                <tr>
                                    <td>21.60</td>
                                    <td>EU68</td>
                                    <td>12.25</td>
                                    <td>Y</td>
                                    <td>28</td>
                                    <td>28</td>
                                </tr>
                                <tr>
                                    <td>21.80</td>
                                    <td>EU68.5</td>
                                    <td>12.37</td>
                                    <td>Z</td>
                                    <td>28.5</td>
                                    <td>28.5</td>
                                </tr>
                                <tr>
                                    <td>22.00</td>
                                    <td>EU69</td>
                                    <td></td>
                                    <td>12.5</td>
                                    <td>29</td>
                                    <td>29</td>
                                </tr>
                                <tr>
                                    <td>22.15</td>
                                    <td>EU69.5</td>
                                    <td></td>
                                    <td>12.75</td>
                                    <td>29.5</td>
                                    <td>29.5</td>
                                </tr>
                                <tr>
                                    <td>22.30</td>
                                    <td>EU70</td>
                                    <td></td>
                                    <td>13</td>
                                    <td>30</td>
                                    <td>30</td>
                                </tr>
                                <tr>
                                    <td>22.45</td>
                                    <td>EU70.5</td>
                                    <td></td>
                                    <td>13.12</td>
                                    <td>30.5</td>
                                    <td>30.5</td>
                                </tr>
                                <tr>
                                    <td>22.60</td>
                                    <td>EU71</td>
                                    <td></td>
                                    <td>13:25</td>
                                    <td>31</td>
                                    <td>31</td>
                                </tr>
                                <tr>
                                    <td>22.80</td>
                                    <td>EU71.5</td>
                                    <td></td>
                                    <td>13.5</td>
                                    <td>31.5</td>
                                    <td>31.5</td>
                                </tr>
                                <tr>
                                    <td>23.00</td>
                                    <td>EU72</td>
                                    <td></td>
                                    <td>13.75</td>
                                    <td>32</td>
                                    <td>32</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <div class="favorites-popup" data-product-ids="<?php echo htmlspecialchars($wishlist_product_ids, ENT_QUOTES, 'UTF-8'); ?>">
            <button type="button" class="favorites-popup__close">
                <svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#close"></use></svg>
                <span>Закрыть</span>
            </button>
            <p>Товар успешно добавлен в&nbsp;избранное, перейти в&nbsp;раздел можно нажав на&nbsp;иконку сердечка в&nbsp;шапке сайта.</p>
            <a href="<?php echo htmlspecialchars($wishlist, ENT_QUOTES, 'UTF-8'); ?>" class="btn btn--small">В&nbsp;избранное</a>
        </div>
		
		<div itemscope itemtype="https://schema.org/WebSite">
			<link itemprop="url" content="https://uvelirmoscow.ru/">
			<meta itemprop="name" content="UvelirMoscow">
		</div>

        <script src="catalog/view/theme/uvelirmoscow_new/assets_new/js/swiper-bundle.min.js" defer></script>
        <script src="catalog/view/theme/uvelirmoscow_new/assets_new/js/fancybox.umd.js" defer></script>
        <script src="catalog/view/theme/uvelirmoscow_new/assets_new/js/jquery.maskedinput.min.js" defer></script>
        <script src="catalog/view/theme/uvelirmoscow_new/assets_new/js/script.js?ver=13" defer></script>
        <?php foreach ($scripts as $script) { ?><script src="<?php echo $script; ?>" defer></script><?php } ?>
        <script src="catalog/view/theme/uvelirmoscow_new/custom/js/custom.js?ver=24" defer></script>
        <script src="catalog/view/theme/uvelirmoscow_new/custom/js/header-search.js?ver=8" defer></script>
<div id="ChatHelpMessage" class="ChatButtonsOver GoToChat" style="display: none;">
  <div class="ChatButtons">
    <div class="ChatButtonsLabel">
      <div class="ChatButtonsChat" style="padding: 15px 25px !important;">
        <div class="ChatButtonsTitle">Приветствуем Вас!<br>Возникли вопросы - пишите!</div>
      </div>
      <div class="ChatButtonsArrow"></div>
<div class="closeBlock">
        <div class="closePopupIcon"
          style="background-image: url(&quot;data:image/svg+xml,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20width%3D%2224%22%20height%3D%2224%22%3E%0A%20%20%3Cg%20fill%3D%22%23959BA0%22%20fill-rule%3D%22evenodd%22%20transform%3D%22translate(7%207)%22%3E%0A%20%20%20%20%3Crect%20width%3D%221.5%22%20height%3D%2212.941%22%20x%3D%225.06%22%20y%3D%22-.876%22%20rx%3D%22.75%22%20transform%3D%22rotate(45%205.81%205.595)%22%2F%3E%0A%20%20%20%20%3Crect%20width%3D%221.5%22%20height%3D%2212.941%22%20x%3D%225.06%22%20y%3D%22-.876%22%20rx%3D%22.75%22%20transform%3D%22scale(-1%201)%20rotate(45%200%20-8.433)%22%2F%3E%0A%20%20%3C%2Fg%3E%0A%3C%2Fsvg%3E&quot;);">
        </div>
      </div>
    </div>
  </div>
</div>
<div id="ChatToMessages" class="ChatButtonsOver" style="display: none;">
  <div class="ChatButtons">
    <div class="ChatButtonsLabel"> <a class="ChatButtonsChat labelWt" target="_blank" rel="nofollow" href="https://wa.me/79264080071">
        <div class="ChatButtonsTitle">Написать в WhatsApp</div>
        <div class="ChatButtonsInfo" style="display:none">Обычно отвечаем моментально</div>
      </a> </div>
    <div class="ChatButtonsLabel"> <a class="ChatButtonsChat labelFb" target="_blank" rel="nofollow" href="https://m.me/488172084636467">
        <div class="ChatButtonsTitle">Написать в Facebook</div>
        <div class="ChatButtonsInfo" style="display:none">Обычно отвечаем моментально</div>
      </a> </div>
<div class="ChatButtonsLabel"> <a class="ChatButtonsChat labelMax" target="_blank" rel="nofollow" href="https://max.ru/id490900906710_bot">
        <div class="ChatButtonsTitle">Написать в MAX</div>
        <div class="ChatButtonsInfo" style="display:none">Обычно отвечаем моментально</div>
      </a> </div>
    <div class="ChatButtonsLabel"> <a class="ChatButtonsChat labelTg" target="_blank" rel="nofollow" href="tg://resolve/?domain=UvelirMoscowbot">
        <div class="ChatButtonsTitle">Написать в Telegram</div>
        <div class="ChatButtonsInfo" style="display:none">Обычно отвечаем моментально</div>
      </a> </div>
    <div class="ChatButtonsLabel"> <a class="ChatButtonsChat labelVk" target="_blank" rel="nofollow" href="https://vk.me/club46483382">
        <div class="ChatButtonsTitle">Написать в ВКонтакте</div>
        <div class="ChatButtonsInfo" style="display:none">Обычно отвечаем моментально</div>
      </a> </div>
<div class="ChatButtonsLabel"> <a class="ChatButtonsChat labelCall callmeback js-callback-btn" id="callback-jivo" rel="nofollow" href="#modal-1" data-modal="#modal-1">
        <div class="ChatButtonsTitle">Перезвоните мне</div>
      </a> </div>
    <div class="ChatButtonsLabel">
      <div class="ChatButtonsChat labelChat">
        <div class="ChatButtonsTitle">Написать в чат</div>
      </div>
    </div>
    <div class="ChatButtonsArrow"></div>
  </div>
</div>
<jdiv id="ChatToMessagesMob" style="display: none;">
  <jdiv class="globalClass_4f2f">
    <jdiv class="wrap_2775 android_8a30" style="zoom: 1;">
      <jdiv class="wrap_e405"></jdiv>
      <jdiv class="menuWrap_a157">
        <jdiv class="menu_47c0">
          <jdiv class="menuTitle_5a2a">Как вам удобнее с нами связаться?</jdiv><a href="https://wa.me/79264080071" target="_blank" rel="nofollow noopener noreferrer" class="link_2fa9 labelWt">
            <jdiv class="wrap_494d android_d1a7">
              <jdiv class="icon_deec"
                style="background-image: url(&quot;data:image/svg+xml,%3Csvg%20width%3D%2221%22%20height%3D%2221%22%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%3E%3Cg%20fill%3D%22none%22%20fill-rule%3D%22evenodd%22%3E%3Cpath%20d%3D%22M.12775%2010.39923c-.00065%201.82864.4794%203.6137%201.3919%205.18715L.0402%2020.96268%205.5684%2019.52c1.5231.82671%203.238%201.26239%204.9832%201.26303h.0045c5.74725%200%2010.42575-4.65498%2010.4282-10.37539.00095-2.7725-1.0828-5.37933-3.05155-7.34045-1.969-1.96106-4.5872-3.04156-7.37665-3.0428C4.8079.02438.13005%204.67861.12775%2010.39922z%22%20fill%3D%22%2334BC48%22%20fill-rule%3D%22nonzero%22%2F%3E%3Cpath%20d%3D%22M7.94975%206.06198c-.1952-.43184-.40065-.4405-.58635-.44806-.15185-.00647-.32575-.00607-.49935-.00607-.1737%200-.45605.06494-.69475.32445-.2389.25951-.9121.88683-.9121%202.1627%200%201.27603.9338%202.5089%201.06395%202.68208.1303.17293%201.8026%202.87486%204.45105%203.91436%202.2011.86384%202.649.692%203.12675.64881.47775-.04324%201.5416-.62721%201.75875-1.23278.21715-.60547.21715-1.12444.152-1.23293-.06515-.10808-.23885-.17292-.49945-.3026-.2606-.12969-1.5416-.75715-1.7805-.84359-.23885-.08644-.4126-.12968-.5863.12993-.17375.25937-.6728.84334-.82485%201.01626-.152.17333-.304.19492-.5646.06524-.2606-.13008-1.0998-.40363-2.09535-1.28707-.7746-.68733-1.29755-1.53618-1.4496-1.7958-.152-.25936-.01625-.39984.11445-.52913.117-.1162.2606-.3027.3909-.45414.13-.15142.17345-.25951.2603-.43244.08685-.17317.04345-.3246-.0217-.45428-.06515-.12969-.57155-1.41218-.80325-1.92494%22%20fill%3D%22%23FFF%22%2F%3E%3C%2Fg%3E%3C%2Fsvg%3E&quot;);">
              </jdiv>
              <jdiv class="title_7804">WhatsApp</jdiv>
            </jdiv>
          </a><a href="https://m.me/488172084636467" target="_blank" rel="nofollow noopener noreferrer" class="link_2fa9 labelFb">
            <jdiv class="wrap_494d android_d1a7">
              <jdiv class="icon_deec fbIcon_4ea2"
                style="background-image: url(&quot;data:image/svg+xml,%3Csvg%20width%3D%2216%22%20height%3D%2216%22%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%3E%3Cdefs%3E%3ClinearGradient%20x1%3D%2250%25%22%20y1%3D%223.556%25%22%20x2%3D%2250%25%22%20y2%3D%2297.988%25%22%20id%3D%22a%22%3E%3Cstop%20stop-color%3D%22%2300C6FF%22%20offset%3D%220%25%22%2F%3E%3Cstop%20stop-color%3D%22%230371FF%22%20offset%3D%22100%25%22%2F%3E%3C%2FlinearGradient%3E%3C%2Fdefs%3E%3Cpath%20d%3D%22M7.5%200C3.375%200%200%203.105%200%206.938c0%202.16%201.065%204.087%202.737%205.362l.046%202.7%202.587-1.41-.022-.008a8.106%208.106%200%200%200%202.152.293c4.125%200%207.5-3.105%207.5-6.938C15%203.106%2011.625%200%207.5%200zm.773%209.307L6.405%207.335l-3.78%201.972L6.66%205.085l1.935%201.853%203.637-1.853-3.96%204.222z%22%20transform%3D%22translate(1)%22%20fill-rule%3D%22nonzero%22%20fill%3D%22url(%23a)%22%2F%3E%3C%2Fsvg%3E&quot;);">
              </jdiv>
              <jdiv class="title_7804">Facebook Messenger</jdiv>
            </jdiv>
          </a><a href="https://max.ru/id490900906710_bot" target="_blank" rel="nofollow noopener noreferrer" class="link_2fa9 labelMax">
            <jdiv class="wrap_494d android_d1a7">
              <jdiv class="icon_deec fbIcon_4ea2"
                style="background-image: url(&quot;data:image/svg+xml,%3Csvg%20width%3D%2216%22%20height%3D%2216%22%20viewBox%3D%220%200%2016%2016%22%20fill%3D%22none%22%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%3E%3Cg%20clip-path%3D%22url(%23clip0_621_8970)%22%3E%3Cpath%20d%3D%22M12.0051%200H3.9949C1.78858%200%200%201.78858%200%203.9949V12.0051C0%2014.2114%201.78858%2016%203.9949%2016H12.0051C14.2114%2016%2016%2014.2114%2016%2012.0051V3.9949C16%201.78858%2014.2114%200%2012.0051%200Z%22%20fill%3D%22url(%23paint0_linear_621_8970)%22%2F%3E%3Cpath%20d%3D%22M12.0051%200H3.9949C1.78858%200%200%201.78858%200%203.9949V12.0051C0%2014.2114%201.78858%2016%203.9949%2016H12.0051C14.2114%2016%2016%2014.2114%2016%2012.0051V3.9949C16%201.78858%2014.2114%200%2012.0051%200Z%22%20fill%3D%22url(%23paint1_radial_621_8970)%22%2F%3E%3Cpath%20fill-rule%3D%22evenodd%22%20clip-rule%3D%22evenodd%22%20d%3D%22M8.13157%2014.0534C6.93145%2014.0534%206.37374%2013.8782%205.40432%2013.1774C4.79112%2013.9658%202.84934%2014.5819%202.76465%2013.5278C2.76465%2012.7365%202.58945%2012.0678%202.39089%2011.3378C2.15438%2010.4384%201.88574%209.43688%201.88574%207.98566C1.88574%204.51964%204.72981%201.91211%208.09945%201.91211C11.472%201.91211%2014.1146%204.64813%2014.1146%208.01777C14.1259%2011.3353%2011.4491%2014.0357%208.13157%2014.0534ZM8.18121%204.908C6.54019%204.82333%205.26123%205.9592%204.978%207.74038C4.7444%209.21497%205.15904%2011.0107%205.51235%2011.1042C5.68171%2011.1451%206.10803%2010.8005%206.37374%2010.5348C6.81312%2010.8383%207.32478%2011.0206%207.8571%2011.0633C9.55747%2011.1451%2011.0104%209.8506%2011.1245%208.15211C11.191%206.45%209.88182%205.00833%208.18121%204.91093V4.908Z%22%20fill%3D%22white%22%2F%3E%3C%2Fg%3E%3Cdefs%3E%3ClinearGradient%20id%3D%22paint0_linear_621_8970%22%20x1%3D%221.88555%22%20y1%3D%2212.1686%22%20x2%3D%2216%22%20y2%3D%228%22%20gradientUnits%3D%22userSpaceOnUse%22%3E%3Cstop%20stop-color%3D%22%2344CCFF%22%2F%3E%3Cstop%20offset%3D%220.662%22%20stop-color%3D%22%235533EE%22%2F%3E%3Cstop%20offset%3D%221%22%20stop-color%3D%22%239933DD%22%2F%3E%3C%2FlinearGradient%3E%3CradialGradient%20id%3D%22paint1_radial_621_8970%22%20cx%3D%220%22%20cy%3D%220%22%20r%3D%221%22%20gradientUnits%3D%22userSpaceOnUse%22%20gradientTransform%3D%22translate(-0.380653%20-7.02697)%20rotate(51.356)%20scale(19.4163%208)%22%3E%3Cstop%20stop-color%3D%22%230000FF%22%2F%3E%3Cstop%20offset%3D%221%22%20stop-opacity%3D%220%22%2F%3E%3C%2FradialGradient%3E%3CclipPath%20id%3D%22clip0_621_8970%22%3E%3Crect%20width%3D%2216%22%20height%3D%2216%22%20fill%3D%22white%22%2F%3E%3C%2FclipPath%3E%3C%2Fdefs%3E%3C%2Fsvg%3E&quot;);">
              </jdiv>
              <jdiv class="title_7804">MAX</jdiv>
            </jdiv>
          </a><a href="tg://resolve/?domain=UvelirMoscowbot" target="_blank" rel="nofollow noopener noreferrer" class="link_2fa9 labelTg">
            <jdiv class="wrap_494d android_d1a7">
              <jdiv class="icon_deec telegramIcon_5ced"
                style="background-image: url(&quot;data:image/svg+xml,%3Csvg%20width%3D%2218%22%20height%3D%2217%22%20viewBox%3D%220%200%2018%2017%22%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%3E%3Cg%20fill%3D%22none%22%20fill-rule%3D%22evenodd%22%3E%3Cpath%20d%3D%22M.318%208.043L4.465%209.59l1.606%205.164c.104.33.508.452.776.233l2.312-1.885c.243-.197.588-.207.84-.023l4.17%203.026c.288.21.695.052.767-.295L17.99%201.118c.078-.38-.294-.695-.655-.555L.313%207.128c-.42.162-.416.757.005.915zm5.494.724l8.106-4.993c.146-.09.296.108.17.224l-6.69%206.218c-.234.22-.386.512-.43.83l-.227%201.69c-.03.224-.346.247-.408.028l-.876-3.08c-.1-.35.045-.726.356-.917z%22%20fill%3D%22%2339afe2%22%2F%3E%3C%2Fg%3E%3C%2Fsvg%3E%0A&quot;);">
              </jdiv>
              <jdiv class="title_7804">Telegram</jdiv>
            </jdiv>
          </a>
          <a href="https://vk.me/club46483382" target="_blank" rel="nofollow noopener noreferrer" class="link_2fa9 labelVk">
            <jdiv class="wrap_494d android_d1a7">
              <jdiv class="icon_deec vkIcon_93d1"
                style="background-image: url(&quot;data:image/svg+xml,%3Csvg%20width%3D%2216%22%20height%3D%2216%22%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%3E%3Cpath%20d%3D%22M2.556%201C1.696%201%201%201.696%201%202.556v10.888C1%2014.304%201.696%2015%202.556%2015h10.888c.86%200%201.556-.696%201.556-1.556V2.556C15%201.696%2014.304%201%2013.444%201H2.556zm.388%204.278h1.167c.28%200%20.389.124.498.443.56%201.633%201.501%203.057%201.89%203.057.148%200%20.218-.062.218-.428V6.662c-.047-.778-.46-.848-.46-1.12%200-.132.11-.264.296-.264H8.35c.249%200%20.327.132.327.42v2.27c0%20.242.1.328.179.328.147%200%20.272-.086.536-.35.825-.926%201.408-2.342%201.408-2.342.078-.17.21-.326.498-.326h1.143c.35%200%20.428.179.35.42-.148.669-1.54%202.636-1.54%202.636-.14.195-.171.288%200%20.514.117.163.521.505.786.824.497.552.863%201.02.972%201.338.093.327-.07.49-.397.49h-1.15c-.436%200-.56-.35-1.339-1.128-.684-.653-.956-.739-1.143-.739-.233%200-.303.063-.303.397v1.027c0%20.28-.086.443-.817.443-1.213%200-2.551-.739-3.492-2.1-1.424-1.991-1.812-3.492-1.812-3.796%200-.17.062-.326.388-.326z%22%20fill-rule%3D%22nonzero%22%20fill%3D%22%234A84C7%22%2F%3E%3C%2Fsvg%3E&quot;);">
              </jdiv>
              <jdiv class="title_7804">ВКонтакте</jdiv>
            </jdiv>
          </a>
          <a href="tel://+74957418614" target="_blank" rel="nofollow noopener noreferrer" id="call-jivo" class="link_2fa9">
            <jdiv class="wrap_494d android_d1a7">
              <jdiv class="icon_deec forceIcon_3bfe phone-outgoingIcon_8a99"
                style="background-image: url(&quot;data:image/svg+xml,%3Csvg%20width%3D%2217%22%20height%3D%2217%22%20viewBox%3D%220%200%2017%2017%22%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%3E%3Cpath%20d%3D%22M.937%200C.42%200%200%20.42%200%20.937%200%209.73%207.13%2016.86%2015.922%2016.86c.25%200%20.487-.1.663-.275.175-.176.274-.414.274-.663v-3.278c0-.517-.42-.936-.938-.936-1.17%200-2.294-.188-3.343-.534-.33-.103-.694-.028-.957.225l-2.06%202.06C6.913%2012.11%204.74%209.946%203.39%207.286l2.06-2.07c.263-.244.338-.61.235-.937C5.34%203.23%205.15%202.107%205.15.937%205.15.42%204.733%200%204.216%200H.937zM11.24%200v1.405h3.278l-5.152%205.15.937.938%205.15-5.15V5.62h1.406V0h-5.62z%22%20fill%3D%22%234185F2%22%2F%3E%3C%2Fsvg%3E%0A&quot;);">
              </jdiv>
              <jdiv class="title_7804">Позвонить +7 (495) 741-86-14</jdiv>
            </jdiv>
          </a>
          <jdiv>
            <jdiv class="wrap_494d android_d1a7" id="labelChat">
              <jdiv class="icon_deec message-textIcon_4b39"
                style="background-image: url(&quot;data:image/svg+xml,%3Csvg%20width%3D%2219%22%20height%3D%2219%22%20viewBox%3D%220%200%2019%2019%22%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%3E%3Cg%20fill%3D%22none%22%20fill-rule%3D%22evenodd%22%3E%3Cpath%20d%3D%22M17.1%200H1.9C.85%200%200%20.85%200%201.9V19l3.8-3.8h13.3c1.05%200%201.9-.85%201.9-1.9V1.9C19%20.85%2018.15%200%2017.1%200M3.8%206.65h11.4v1.9H3.8m7.6%202.85H3.8V9.5h7.6m3.8-3.8H3.8V3.8h11.4%22%20fill%3D%22%2305B24B%22%2F%3E%3C%2Fg%3E%3C%2Fsvg%3E%0A&quot;);">
              </jdiv>
              <jdiv class="title_7804" style="color: red;">Оставить сообщение</jdiv>
            </jdiv>
          </jdiv>
        </jdiv>
        <jdiv class="wrap_3b29 android_0d8d">
          <jdiv class="icon_c95e">&lt;</jdiv>
          <jdiv class="text_540c">Отмена</jdiv>
        </jdiv>
      </jdiv>
    </jdiv>
    <jdiv class="pseudoHeight_14d7"></jdiv>
  </jdiv>
</jdiv>

        <link rel="stylesheet" href="catalog/view/javascript/jivo/jivosite.css">
        <script src="catalog/view/javascript/jivo/jivosite.js"></script>
        <script src="https://code.jivosite.com/script/widget/4MJYfsz8hx" async></script>
    </body>
</html>
