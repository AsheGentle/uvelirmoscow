<?php echo $header; ?>
<main>
    <section class="products-section">
        <ul class="breadcrumbs" itemscope itemtype="https://schema.org/BreadcrumbList">
            <?php foreach ($breadcrumbs as $index => $breadcrumb) { ?>
            <li class="breadcrumbs__item" itemprop="itemListElement" itemscope itemtype="https://schema.org/ListItem">
                <?php if ($index + 1 < count($breadcrumbs)) { ?>
                <a href="<?php echo htmlspecialchars($breadcrumb['href'], ENT_QUOTES, 'UTF-8'); ?>" class="breadcrumbs__link" itemprop="item"><span itemprop="name"><?php echo htmlspecialchars($breadcrumb['text'], ENT_QUOTES, 'UTF-8'); ?></span></a>
                <?php } else { ?>
                <span class="breadcrumbs__link"><span itemprop="name"><?php echo htmlspecialchars($breadcrumb['text'], ENT_QUOTES, 'UTF-8'); ?></span></span>
                <?php } ?>
                <meta itemprop="position" content="<?php echo $index + 1; ?>">
            </li>
            <?php } ?>
        </ul>
        <?php echo $content_top; ?>
        <div class="catalog-title">
            <h1>Найденные товары</h1>
            <div class="catalog-settings">
                <div class="catalog-sorting">
                    <select class="catalog-sorting__select" aria-label="Сортировка" onchange="location = this.value;">
                        <?php foreach ($sorts as $sorting) { ?>
                        <option value="<?php echo htmlspecialchars($sorting['href'], ENT_QUOTES, 'UTF-8'); ?>"<?php echo $sorting['value'] == $sort . '-' . $order ? ' selected' : ''; ?>><?php echo $sorting['text']; ?></option>
                        <?php } ?>
                    </select>
                    <select class="catalog-sorting__select" aria-label="Товаров на странице" onchange="location = this.value;">
                        <?php foreach ($limits as $option) { ?>
                        <option value="<?php echo htmlspecialchars($option['href'], ENT_QUOTES, 'UTF-8'); ?>"<?php echo $option['value'] == $limit ? ' selected' : ''; ?>><?php echo $option['text']; ?></option>
                        <?php } ?>
                    </select>
                </div>
                <div class="catalog-views">
                    <button type="button" class="catalog-view" data-catalog="list"><svg role="img" aria-label="Список"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#list" /></svg></button>
                    <button type="button" class="catalog-view active" data-catalog="grid"><svg role="img" aria-label="Карточки"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#grid" /></svg></button>
                </div>
            </div>
        </div>
        <?php if ($products) { ?>
        <div class="catalog-list grid">
            <?php foreach ($products as $product) { $product_name = html_entity_decode($product['name'], ENT_QUOTES, 'UTF-8'); ?>
            <div class="item">
                <picture class="item__image"><img src="<?php echo htmlspecialchars($product['thumb'], ENT_QUOTES, 'UTF-8'); ?>" alt="<?php echo htmlspecialchars($product_name, ENT_QUOTES, 'UTF-8'); ?>" width="360" height="360" loading="lazy"></picture>
				<div class="item__description">
					<a href="<?php echo htmlspecialchars($product['href'], ENT_QUOTES, 'UTF-8'); ?>" class="item__title"><?php echo htmlspecialchars($product_name, ENT_QUOTES, 'UTF-8'); ?></a>
					<?php if ($product['price']) { ?>
						<div class="item__price">
							<span><?php echo $product['special'] ? $product['special'] : $product['price']; ?></span>
						</div>
					<?php } ?>
					<?php if ($product['price_materials']) { ?>
						<div class="item__price-sub">Материалы&nbsp;&mdash; <?php echo $product['price_materials']; ?></div>
					<?php } ?>
					<?php if ($product['price_works']) { ?>
						<div class="item__price-sub">Работа&nbsp;&mdash; <?php echo $product['price_works']; ?></div>
					<?php } ?>
				</div>
				<div class="item__buttons">
					<a href="<?php echo htmlspecialchars($product['href'], ENT_QUOTES, 'UTF-8'); ?>" class="btn btn--prices">Рассчитать стоимость</a>
					<button type="button" class="item__favorite" data-wishlist-product-id="<?php echo (int)$product['product_id']; ?>" onclick="wishlist.add('<?php echo (int)$product['product_id']; ?>');"><span>В избранное</span><svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#favorite" /></svg></button>
					<a href="<?php echo htmlspecialchars($product['href'], ENT_QUOTES, 'UTF-8'); ?>" class="btn btn--border btn--dark btn--item-more">Подробнее</a>
				</div>
            </div>
            <?php } ?>
        </div>
        <?php if ($page_count > 1) {
            $pagination_url = str_replace('%7Bpage%7D', '{page}', html_entity_decode($pagination_url, ENT_QUOTES, 'UTF-8'));
            $page_href = function($number) use ($pagination_url) { return htmlspecialchars(str_replace('{page}', (int)$number, $pagination_url), ENT_QUOTES, 'UTF-8'); };
            $pages = array(1, $page_count);
            for ($number = max(1, $page - 1); $number <= min($page_count, $page + 2); $number++) $pages[] = $number;
            $pages = array_unique($pages); sort($pages);
        ?>
        <div class="catalog-pagination">
            <?php if ($page < $page_count) { ?><a href="<?php echo $page_href($page + 1); ?>" class="btn btn--border btn--dark btn--big">Показать еще</a><?php } ?>
            <div class="pagination">
                <?php if ($page > 1) { ?><a href="<?php echo $page_href($page - 1); ?>" class="pagination__item prev" aria-label="Предыдущая страница"></a><?php } ?>
                <?php $previous = 0; foreach ($pages as $number) { ?>
                <?php if ($previous && $number - $previous > 1) { ?><span class="pagination__item">...</span><?php } ?>
                <?php if ($number == $page) { ?><span class="pagination__item current" aria-current="page"><?php echo $number; ?></span><?php } else { ?><a href="<?php echo $page_href($number); ?>" class="pagination__item"><?php echo $number; ?></a><?php } ?>
                <?php $previous = $number; } ?>
                <?php if ($page < $page_count) { ?><a href="<?php echo $page_href($page + 1); ?>" class="pagination__item next" aria-label="Следующая страница"></a><?php } ?>
            </div>
        </div>
        <?php } ?>
        <?php } else { ?><div class="catalog-empty"><p><?php echo $text_empty; ?></p></div><?php } ?>
        <?php echo $content_bottom; ?>
    </section>
</main>
<?php echo $footer; ?>
