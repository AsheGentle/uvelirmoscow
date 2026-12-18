<?php

class ControllerModuleMmlivesearch extends Controller {

	public function index() {
		if (!$this->config->get('mmls_status')) return '';
		$data['input_name'] = $this->config->get('mmls_mmsearchinputname') ?: 'search';
		$data['button_class'] = $this->config->get('mmls_mmsearchbuttonclass') ?: 'btn-default';
		$data['accent'] = $this->config->get('mmls_accent_theme') ?: 'blue';
		$data['phrases'] = array_values(array_filter(preg_split('/\r\n|\r|\n/', (string)$this->config->get('mmls_search_phrase'))));
		$data['zindex'] = (int)$this->config->get('mmls_css_zindex') ?: 510;
		return $this->load->view('default/template/module/mmlivesearch.tpl', $data);
	}
	
	public function setIndex() {
		if (PHP_SAPI !== 'cli') {
			$this->response->addHeader('HTTP/1.1 403 Forbidden');
			return;
		}
		require_once(DIR_SYSTEM . 'library/mmlivesearch/indexer.php');
		$indexer = new MMLiveSearchIndexer($this->registry);
		$indexer->setIndex();
		if (PHP_SAPI !== 'cli' || !$this->config->get('mmls_vector_status')) {
			return;
		}
		if (!$indexer->prepareVectorTables()) {
			echo 'Unable to create vector index tables for the configured dimensions.' . PHP_EOL;
			exit(1);
		}
		$state = array('entity' => 'product', 'last_id' => 0, 'done' => false);
		while (!$state['done']) {
			$state = $indexer->indexVectorBatch($state['entity'], $state['last_id'], 5);
			if (isset($state['error'])) {
				echo $state['error'] . PHP_EOL;
				exit(1);
			}
		}
	}
	
	public function mmlivesearch() {
		$json = array();
		
		$this->load->model('module/mmlivesearch');
		$this->load->model('tool/image');

		$this->load->language('module/mmlivesearch');
		$json['text_all'] = $this->language->get('text_all');
		$json['text_no_find'] = $this->language->get('text_no_find');
		
		$word = isset($this->request->post['word']) && is_string($this->request->post['word']) ? trim($this->request->post['word']) : '';
		if (!$this->config->get('mmls_status') || mb_strlen($word, 'UTF-8') < 3 || mb_strlen($word, 'UTF-8') > 200) {
			$this->response->addHeader('Content-Type: application/json; charset=utf-8');
			$this->response->setOutput(json_encode($json));
			return;
		}
		
		$allresults = $this->model_module_mmlivesearch->getLoggedLiveSearchProducts($word);
		
		$image_product = "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24'%3E%3Cpath fill='%23666666' d='M11 5a6 6 0 1 0 0 12 6 6 0 0 0 0-12Zm-8 6a8 8 0 1 1 14.281 4.955l4.419 4.33a1 1 0 1 1-1.4 1.43l-4.444-4.357A8 8 0 0 1 3 11Z'%3E%3C/path%3E%3C/svg%3E";
		$image_category = "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24' style='fill-rule:evenodd;clip-rule:evenodd;stroke-linejoin:round;stroke-miterlimit:2;' version='1.1' viewBox='0 0 32 32' xml:space='preserve' xmlns:serif='http://www.serif.com/' xmlns:xlink='http://www.w3.org/1999/xlink'%3E%3Cpath fill='%23666666' d='M1,5.998l-0,16.002c-0,1.326 0.527,2.598 1.464,3.536c0.938,0.937 2.21,1.464 3.536,1.464c5.322,0 14.678,-0 20,0c1.326,0 2.598,-0.527 3.536,-1.464c0.937,-0.938 1.464,-2.21 1.464,-3.536c0,-3.486 0,-8.514 0,-12c0,-1.326 -0.527,-2.598 -1.464,-3.536c-0.938,-0.937 -2.21,-1.464 -3.536,-1.464c-0,0 -10.586,0 -10.586,0c0,-0 -3.707,-3.707 -3.707,-3.707c-0.187,-0.188 -0.442,-0.293 -0.707,-0.293l-5.002,0c-2.76,0 -4.998,2.238 -4.998,4.998Zm2,-0l-0,16.002c-0,0.796 0.316,1.559 0.879,2.121c0.562,0.563 1.325,0.879 2.121,0.879l20,0c0.796,0 1.559,-0.316 2.121,-0.879c0.563,-0.562 0.879,-1.325 0.879,-2.121c0,-3.486 0,-8.514 0,-12c0,-0.796 -0.316,-1.559 -0.879,-2.121c-0.562,-0.563 -1.325,-0.879 -2.121,-0.879c-7.738,0 -11,0 -11,0c-0.265,0 -0.52,-0.105 -0.707,-0.293c-0,0 -3.707,-3.707 -3.707,-3.707c-0,0 -4.588,0 -4.588,0c-1.656,0 -2.998,1.342 -2.998,2.998Z'/%3E%3C/svg%3E";
		$image_search = "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24'%3E%3Cpath fill='%23666666' d='M11 5a6 6 0 1 0 0 12 6 6 0 0 0 0-12Zm-8 6a8 8 0 1 1 14.281 4.955l4.419 4.33a1 1 0 1 1-1.4 1.43l-4.444-4.357A8 8 0 0 1 3 11Z'%3E%3C/path%3E%3C/svg%3E";

		foreach ($allresults as $results){
			foreach ($results as $result){
				if($this->config->get('mmls_images_status')){
					if (isset($result['image']) && $result['image']) {
						$image = $this->model_tool_image->resize($result['image'], 50, 50);
					} else {
						$image = $this->model_tool_image->resize('placeholder.png', 50, 50);
					}
					$image_style = "width:50px;border-radius:50%;border:1px solid #e3e3e3";
				} else {
					$image = $image_product;
					$image_style = "width:18px";
				}
			
				if ($result['sendto'] == 'search'){
					$json['product'][] = array(
						'id'			=>	'',
						'name'			=>	html_entity_decode($result['name'], ENT_QUOTES, 'UTF-8'),
						'image'			=>	$image_search,
						'image_style'	=>	"width:18px",
						'sendto'		=>	$result['sendto'],
						'price'			=>	$result['price'],
						'href'			=>	html_entity_decode($this->url->link('product/search', 'search=' . rawurlencode($result['name']), 'SSL'), ENT_QUOTES, 'UTF-8')
					);
				}
				
				if ($result['sendto'] == 'product'){
					$json['product'][] = array(
						'id'			=>	$result['product_id'],
						'name'			=>	html_entity_decode($result['name'], ENT_QUOTES, 'UTF-8'),
						'image'			=>	$image,
						'image_style'	=>	$image_style,
						'sendto'		=>	$result['sendto'],
						'price'			=>	$result['price'],
						'href'			=>	$this->url->link('product/product', 'product_id=' . $result['product_id'])
					);
				}

				if ($result['sendto'] == 'category'){
					$json['category'][] = array(
						'id'			=>	$result['category_id'],
						'name'			=>	html_entity_decode($result['category'], ENT_QUOTES, 'UTF-8'),
						'image'			=>	$image_category,
						'image_style'	=>	"width:18px",
						'sendto'		=>	$result['sendto'],
						'href'			=>	$this->url->link('product/category', 'path=' . $result['category_id'])
					);
				}
			}
		}

		if (!empty($json['category'])){
			$category = $this->unique_multidim_array(($json['category']), 'name');
			
			$json['category'] = array_values($category);
		}

		$this->response->addHeader('Content-Type: application/json; charset=utf-8');
		$this->response->setOutput(json_encode($json));
	}
	
	public function mmLiveSearchAddHistory(){
		/*
			name - название или содержимое поиска
			id	- id товара или категории
			sendto - куда отправлять
			href - ссылка
		*/
		
		if (isset($this->request->post['name'])){
			$search = $this->request->post['name'];
			if ($search){
				$search = trim($search);
//				$search = stripslashes($search); // удаляем слэши
//				$search = htmlspecialchars($search); // переводим HTML в текст
				$search = preg_replace("/	/", " ", $search); // табуляцию заменяем на пробел
				$search = preg_replace("/ +/", " ", $search); // множественные пробелы заменяем на одинарные
//				$search = preg_replace("/[^a-zA-Zа-яА-ЯёЁ0-9- ]/ui", '', $search);
			}

			if ($search && mb_strlen($search) >= 3 && mb_strlen($search) < 500) {
				
				//+1 для релевантности
				$this->load->model('module/mmlivesearch');
				
				$this->model_module_mmlivesearch->mmLiveSearchAddHistory($this->request->post['id'], $this->request->post['sendto']);
				
				if (isset($this->request->cookie['mmlivesearch'])) {
					$mmlivesearch = json_decode(htmlspecialchars_decode($this->request->cookie['mmlivesearch']), true);
				
					// Если запрос повторяется, перемещаем его в конец массива
					foreach ($mmlivesearch as $key => $string){
						if (mb_strtolower($string['name'], 'utf-8') == mb_strtolower($search, 'utf-8')){
							unset($mmlivesearch[$key]);
						}
					}
				}
				
				$mmlivesearch[] = array(
					'name'			=>		$search,
					'id'			=>		$this->request->post['id'],
					'sendto'		=>		$this->request->post['sendto'],
					'href'			=>		$this->request->post['href']
				);
				
				if (count($mmlivesearch) > 5){
					array_shift($mmlivesearch);
				}
				
				setcookie("mmlivesearch", json_encode($mmlivesearch, JSON_UNESCAPED_UNICODE), time()+3600*24*365, "/", $this->clearDomain($this->request->server['HTTP_HOST']));
			}
		}
	}
	
	public function getMMLiveSearchHistory(){
		//История поиска
		
		$json = array();
		
		$this->load->language('module/mmlivesearch');
		$json['text_clear'] = $this->language->get('text_clear');
		$json['text_history'] = $this->language->get('text_history');
		
		$json['success'] = false;
		
		$image_hist = "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24'%3E%3Cpath fill='%23666666' d='M5 6.343V5a1 1 0 0 0-2 0v4a1 1 0 0 0 1 1h4a1 1 0 0 0 0-2H6.254a7 7 0 1 1-1.2 4.876 1 1 0 1 0-1.984.248A9 9 0 1 0 5 6.344Z'%3E%3C/path%3E%3Cpath fill='%23666666' d='M13 8a1 1 0 1 0-2 0v4a1 1 0 0 0 .293.707l2 2a1 1 0 0 0 1.414-1.414L13 11.586V8Z'%3E%3C/path%3E%3C/svg%3E";

		if (isset($this->request->cookie['mmlivesearch'])){
			$mmlivesearch = json_decode(htmlspecialchars_decode($this->request->cookie['mmlivesearch']), true);
			if (!empty($mmlivesearch)){
				foreach(array_reverse($mmlivesearch, true) as $key => $string){
					if ($string['sendto'] == 'product'){
						$json['product'][] = array(
							'name'			=>		html_entity_decode($string['name'], ENT_QUOTES, 'UTF-8'),
							'image'			=>		$image_hist,
							'image_style'	=>		"width:18px",
							'id'			=>		$string['id'],
							'sendto'		=>		$string['sendto'],
							'href'			=>		$string['href']
						);
					}
					if ($string['sendto'] == 'catalog'){
						$json['category'][] = array(
							'name'			=>		html_entity_decode($string['name'], ENT_QUOTES, 'UTF-8'),
							'image'			=>		$image_hist,
							'image_style'	=>		"width:18px",
							'id'			=>		$string['id'],
							'sendto'		=>		$string['sendto'],
							'href'			=>		$string['href']
						);
					}
					if ($string['sendto'] == 'search'){
						$json['search'][] = array(
							'name'			=>		html_entity_decode($string['name'], ENT_QUOTES, 'UTF-8'),
							'image'			=>		$image_hist,
							'image_style'	=>		"width:18px",
							'id'			=>		$string['id'],
							'sendto'		=>		$string['sendto'],
							'href'			=>		$string['href']
						);
					}
				}
				$json['success'] = true;
			}
		}
		$this->response->setOutput(json_encode($json));
	}
	
	public function clearDomain($domain){
		$return = '';
		
		if ($domain){
			$clear = array("http:", "https:", "/");
			$return = str_replace($clear, "", $domain);
		}
		
		return $return;
	}
	
	public function clearMMLiveSearch(){
		$json = array();

		setcookie("mmlivesearch", '', time()-3600, "/", $this->clearDomain($this->request->server['HTTP_HOST']));
		
		$json['clear'] = 1;
		
		$this->response->setOutput(json_encode($json));
	}
	
	// удаляем дубли в массиве
	function unique_multidim_array($array, $key) { 
		$temp_array = array(); 
		$i = 0; 
		$key_array = array(); 
		
		foreach($array as $val) { 
			if (!in_array($val[$key], $key_array)) { 
				$key_array[$i] = $val[$key]; 
				$temp_array[$i] = $val; 
			} 
			$i++; 
		} 
		return $temp_array; 
	}
	
	//Сортировка многомерных массивов по значению
	function array_multisort_value(){
		$args = func_get_args();
		$data = array_shift($args);
		foreach ($args as $n => $field) {
			if (is_string($field)) {
				$tmp = array();
				foreach ($data as $key => $row) {
					$tmp[$key] = $row[$field];
				}
				$args[$n] = $tmp;
			}
		}
		$args[] = &$data;
		call_user_func_array('array_multisort', $args);
		return array_pop($args);
	}
}
