<?php
class ControllerFeedSiteSitemap extends Controller {
	public function generate() {
		if (PHP_SAPI !== 'cli') {
			$this->response->addHeader('HTTP/1.1 404 Not Found');
			return;
		}

		$language_id = (int)$this->config->get('config_language_id');
		$store_id = (int)$this->config->get('config_store_id');
		$base = rtrim($this->config->get('config_ssl'), '/') . '/';
		$maps = array(
			'product-catalog' => array(),
			'category-catalog' => array(),
			'boarding-catalog' => array(),
			'boarding-making' => array(),
			'product-project' => array(),
			'category-project' => array(),
			'blog' => array(),
			'information' => array()
		);

		$products = $this->db->query("SELECT DISTINCT p.product_id FROM " . DB_PREFIX . "product p INNER JOIN " . DB_PREFIX . "product_description pd ON pd.product_id = p.product_id AND pd.language_id = '" . $language_id . "' INNER JOIN " . DB_PREFIX . "product_to_store ps ON ps.product_id = p.product_id AND ps.store_id = '" . $store_id . "' INNER JOIN " . DB_PREFIX . "url_alias ua ON ua.query = CONCAT('product_id=', p.product_id) AND ua.keyword <> '' WHERE p.status = 1 AND p.date_available <= NOW() AND p.image <> '' AND (TRIM(pd.meta_description) <> '' OR TRIM(pd.description) <> '')");
		foreach ($products->rows as $row) {
			$this->addUrl($maps['product-catalog'], $this->url->link('product/product', 'product_id=' . (int)$row['product_id'], 'SSL'));
		}

		$categories = $this->db->query("SELECT c.category_id, c.parent_id FROM " . DB_PREFIX . "category c INNER JOIN " . DB_PREFIX . "category_to_store cs ON cs.category_id = c.category_id AND cs.store_id = '" . $store_id . "' WHERE c.status = 1");
		$children = array();
		foreach ($categories->rows as $row) {
			$children[(int)$row['parent_id']][] = (int)$row['category_id'];
		}
		$category_ids = array();
		$queue = array(59);
		while ($queue) {
			$id = array_shift($queue);
			$category_ids[$id] = true;
			$this->addUrl($maps['category-catalog'], $this->url->link('product/category', 'path=' . $id, 'SSL'));
			foreach (isset($children[$id]) ? $children[$id] : array() as $child_id) {
				if (!isset($category_ids[$child_id])) $queue[] = $child_id;
			}
		}

		$landings = $this->db->query("SELECT h.route_id, h.short_link FROM " . DB_PREFIX . "filter_vier_hl h INNER JOIN " . DB_PREFIX . "filter_vier_hl_lang hl ON hl.id = h.id AND hl.language_id = '" . $language_id . "' WHERE h.status = 1 AND h.route = 'category_id' AND h.short_link <> '' AND h.store_id IN (-1, '" . $store_id . "')");
		foreach ($landings->rows as $row) {
			if (!isset($category_ids[(int)$row['route_id']])) continue;
			$category_url = $this->cleanUrl($this->url->link('product/category', 'path=' . (int)$row['route_id'], 'SSL'));
			if ($category_url !== '') $this->addUrl($maps['boarding-catalog'], rtrim($category_url, '/') . '/' . rawurlencode($row['short_link']));
		}

		$this->addUrl($maps['boarding-making'], $this->url->link('information/manufacturing', '', 'SSL'));
		$making = $this->db->query("SELECT mc.category_id FROM " . DB_PREFIX . "manufacturing_category mc INNER JOIN " . DB_PREFIX . "manufacturing_category_to_store ms ON ms.category_id = mc.category_id AND ms.store_id = '" . $store_id . "' INNER JOIN " . DB_PREFIX . "url_alias ua ON ua.query = CONCAT('manufacturing_category_id=', mc.category_id) AND ua.keyword <> '' WHERE mc.status = 1");
		foreach ($making->rows as $row) {
			$this->addUrl($maps['boarding-making'], $this->url->link('product/manufacturing_category', 'category_id=' . (int)$row['category_id'], 'SSL'));
		}

		$projects = $this->db->query("SELECT DISTINCT p.id FROM " . DB_PREFIX . "our_project p INNER JOIN " . DB_PREFIX . "url_alias ua ON ua.query = CONCAT('project_id=', p.id) AND ua.keyword <> '' WHERE p.status = 1 AND p.photo <> '' AND TRIM(p.seo_description) <> ''");
		foreach ($projects->rows as $row) {
			$this->addUrl($maps['product-project'], $this->url->link('product/project', 'project_id=' . (int)$row['id'], 'SSL'));
		}

		$this->addUrl($maps['category-project'], $this->url->link('product/our_project', '', 'SSL'));
		$work_categories = $this->db->query("SELECT c.id FROM " . DB_PREFIX . "our_project_categories c INNER JOIN " . DB_PREFIX . "url_alias ua ON ua.query = CONCAT('category_project_id=', c.id) AND ua.keyword <> ''");
		foreach ($work_categories->rows as $row) {
			$this->addUrl($maps['category-project'], $this->url->link('product/our_project', 'category_project_id=' . (int)$row['id'], 'SSL'));
		}

		$this->addUrl($maps['blog'], $this->url->link('blog/blog', '', 'SSL'));
		$this->addUrl($maps['blog'], $this->url->link('information/overviews', '', 'SSL'));
		$article_categories = $this->db->query("SELECT c.id FROM " . DB_PREFIX . "article_categories c INNER JOIN " . DB_PREFIX . "url_alias ua ON ua.query = CONCAT('category_article_id=', c.id) AND ua.keyword <> ''");
		foreach ($article_categories->rows as $row) {
			$this->addUrl($maps['blog'], $this->url->link('blog/blog', 'category_article_id=' . (int)$row['id'], 'SSL'));
		}
		$articles = $this->db->query("SELECT a.article_id FROM " . DB_PREFIX . "easy_blog_article a INNER JOIN " . DB_PREFIX . "url_alias ua ON ua.query = CONCAT('article_id=', a.article_id) AND ua.keyword <> '' WHERE a.status = 1");
		foreach ($articles->rows as $row) {
			$this->addUrl($maps['blog'], $this->url->link('blog/article', 'article_id=' . (int)$row['article_id'], 'SSL'));
		}

		$this->addUrl($maps['information'], $this->url->link('common/home', '', 'SSL'));
		$this->addUrl($maps['information'], $this->url->link('product/reviews', '', 'SSL'));
		$this->addUrl($maps['information'], $this->url->link('information/contact', '', 'SSL'));
		$informations = $this->db->query("SELECT i.information_id FROM " . DB_PREFIX . "information i INNER JOIN " . DB_PREFIX . "information_to_store its ON its.information_id = i.information_id AND its.store_id = '" . $store_id . "' WHERE i.status = 1");
		foreach ($informations->rows as $row) {
			$this->addUrl($maps['information'], $this->url->link('information/information', 'information_id=' . (int)$row['information_id'], 'SSL'));
		}
		$assigned = array();
		foreach ($maps as &$urls) {
			foreach ($urls as $url) {
				if (isset($assigned[$url])) unset($urls[$url]);
				else $assigned[$url] = true;
			}
		}
		unset($urls);

		$root = dirname(DIR_APPLICATION);
		$directory = $root . '/sitemaps';
		if (!is_dir($directory) && !mkdir($directory, 0755, true)) throw new Exception('Cannot create sitemap directory');
		foreach ($maps as $name => $urls) {
			$xml = '<?xml version="1.0" encoding="UTF-8"?>' . "\n" . '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' . "\n";
			foreach ($urls as $url) $xml .= '  <url><loc>' . htmlspecialchars($url, ENT_XML1 | ENT_QUOTES, 'UTF-8') . '</loc></url>' . "\n";
			$this->publish($directory . '/' . $name . '.xml', $xml . '</urlset>' . "\n");
			echo $name . ': ' . count($urls) . "\n";
		}
		$xml = '<?xml version="1.0" encoding="UTF-8"?>' . "\n" . '<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' . "\n";
		foreach ($maps as $name => $urls) $xml .= '  <sitemap><loc>' . htmlspecialchars($base . 'sitemaps/' . $name . '.xml', ENT_XML1 | ENT_QUOTES, 'UTF-8') . '</loc></sitemap>' . "\n";
		$this->publish($root . '/sitemap.xml', $xml . '</sitemapindex>' . "\n");
	}

	private function cleanUrl($url) {
		$url = html_entity_decode($url, ENT_QUOTES, 'UTF-8');
		if (strpos($url, 'index.php?') !== false || strpos($url, '?') !== false) return '';
		return $url;
	}

	private function addUrl(&$urls, $url) {
		$url = $this->cleanUrl($url);
		if ($url !== '') $urls[$url] = $url;
	}

	private function publish($path, $contents) {
		$temporary = tempnam(dirname($path), '.sitemap-');
		if ($temporary === false || file_put_contents($temporary, $contents) !== strlen($contents) || !rename($temporary, $path)) {
			if ($temporary && is_file($temporary)) unlink($temporary);
			throw new Exception('Cannot write ' . $path);
		}
	}
}
