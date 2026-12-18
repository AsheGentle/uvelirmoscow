<?php if ($products) { ?>
<div class="catalog-list grid">
    <?php foreach ($products as $product) { ?>
    <div class="item" itemscope itemtype="https://schema.org/Product">
        <picture class="item__image">
            <img src="<?php echo htmlspecialchars($product['thumb'], ENT_QUOTES, 'UTF-8'); ?>" alt="<?php echo htmlspecialchars($product['name'], ENT_QUOTES, 'UTF-8'); ?>" width="360" height="360" loading="lazy" itemprop="image">
        </picture>
		<div class="item__description">
			<a href="<?php echo htmlspecialchars($product['href'], ENT_QUOTES, 'UTF-8'); ?>" class="item__title" itemprop="url"><span itemprop="name"><?php echo htmlspecialchars($product['name'], ENT_QUOTES, 'UTF-8'); ?></span></a>
			<?php if ($product['price']) { ?>
			<div class="item__price" itemprop="offers" itemscope itemtype="https://schema.org/Offer">
				<span><?php echo $product['special'] ? $product['special'] : $product['price']; ?></span>
				<meta itemprop="priceCurrency" content="RUB">
				<link itemprop="availability" href="https://schema.org/InStock">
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
			<button type="button" class="item__favorite active" data-wishlist-product-id="<?php echo (int)$product['product_id']; ?>" onclick="wishlist.add('<?php echo (int)$product['product_id']; ?>');">
				<span>Убрать из избранного</span>
				<svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#favorite"></use></svg>
			</button>
			<a href="<?php echo htmlspecialchars($product['href'], ENT_QUOTES, 'UTF-8'); ?>" class="btn btn--border btn--dark btn--item-more">Подробнее</a>
		</div>
    </div>
    <?php } ?>
</div>

<?php if ($page_count > 1) { ?>
<?php
$pages = array(1, $page_count);
for ($number = max(1, $page - 1); $number <= min($page_count, $page + 2); $number++) {
    $pages[] = $number;
}
$pages = array_values(array_unique($pages));
sort($pages);
?>
<div class="catalog-pagination">
    <span></span>
    <div class="pagination">
        <?php if ($page > 1) { ?><button type="button" class="pagination__item prev js-wishlist-page" data-page="<?php echo $page - 1; ?>" aria-label="Предыдущая страница"></button><?php } ?>
        <?php $previous = 0; ?>
        <?php foreach ($pages as $number) { ?>
        <?php if ($previous && $number - $previous > 1) { ?><span class="pagination__item">...</span><?php } ?>
        <button type="button" class="pagination__item js-wishlist-page<?php echo $number == $page ? ' current' : ''; ?>" data-page="<?php echo $number; ?>"<?php echo $number == $page ? ' disabled' : ''; ?>><?php echo $number; ?></button>
        <?php $previous = $number; ?>
        <?php } ?>
        <?php if ($page < $page_count) { ?><button type="button" class="pagination__item next js-wishlist-page" data-page="<?php echo $page + 1; ?>" aria-label="Следующая страница"></button><?php } ?>
    </div>
</div>
<?php } ?>
<?php } else { ?>
<p><?php echo htmlspecialchars($text_empty, ENT_QUOTES, 'UTF-8'); ?></p>
<?php } ?>
