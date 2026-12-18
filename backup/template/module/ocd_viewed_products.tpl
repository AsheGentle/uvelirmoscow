<?php foreach ($products as $product) { ?>
<?php $product_name = html_entity_decode($product['name'], ENT_QUOTES, 'UTF-8'); ?>
<div class="item swiper-slide" itemscope itemtype="https://schema.org/Product">
    <picture class="item__image">
        <img src="<?php echo htmlspecialchars($product['thumb'], ENT_QUOTES, 'UTF-8'); ?>" alt="<?php echo htmlspecialchars($product_name, ENT_QUOTES, 'UTF-8'); ?>" width="360" height="360" loading="lazy" itemprop="image">
    </picture>
	<div class="item__description">
		<a href="<?php echo htmlspecialchars($product['href'], ENT_QUOTES, 'UTF-8'); ?>" class="item__title" itemprop="name"><?php echo htmlspecialchars($product_name, ENT_QUOTES, 'UTF-8'); ?></a>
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
		<button type="button" class="item__favorite" data-wishlist-product-id="<?php echo (int)$product['product_id']; ?>" onclick="wishlist.add('<?php echo (int)$product['product_id']; ?>');">
			<span>В избранное</span>
			<svg aria-hidden="true"><use href="catalog/view/theme/uvelirmoscow_new/assets_new/images/icons/icons.svg#favorite"></use></svg>
		</button>
		<a href="<?php echo htmlspecialchars($product['href'], ENT_QUOTES, 'UTF-8'); ?>" class="btn btn--border btn--dark btn--item-more">Подробнее</a>
	</div>
</div>
<?php } ?>
