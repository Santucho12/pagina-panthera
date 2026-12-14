{% if section_select == 'slider' %}

	{#  **** Home slider ****  #}

	<section class="section-slider-home" data-store="home-slider">

		{# Panthera (2026-11-18, "el video del hero tarda demasiado, sobre todo en mobile"): el video del hero se arma ACÁ, mientras el
		   navegador todavía lee la página, y arranca solo. Antes lo armaba marca.js, que corre con la página entera leída (en un celular
		   con 4G, a los ~9 s) y el video arrancaba a los ~13 s. marca.js (heroVideo) usa esta caja y le suma el cartel, el oscurecido y
		   la pausa cuando no se ve. Si este script no estuviera, marca.js la arma como antes.
		   (2026-11-18) Celular: se probó el video nuevo de Kling (video-hero-m2 / m3) y el usuario pidió volver al de antes: video-hero-m.
		   (2026-11-26) A este comentario le faltaba el cierre desde el 18/11: el script de abajo y el resto de la sección quedaban
		   comentados (el video lo armaba marca.js, más tarde, y la sección del slider quedaba sin cerrar).
		   (2026-11-26, campaña "50 % OFF") El cartel del hero viene escrito acá (snipplets/panthera/hero-oferta.tpl) y el script lo mete en la
		   caja del video: se ve desde el primer dibujo (antes lo armaba marca.js al final de la carga). #}
		{% include 'snipplets/panthera/hero-oferta.tpl' %}
		<script>
			(function () {
				var sec = document.currentScript && document.currentScript.parentNode;
				if (!sec || !window.matchMedia) { return; }
				var m = window.matchMedia('(max-width: 767px)').matches;
				var caja = document.createElement('div');
				caja.className = 'pnt-hero-v';
				caja.setAttribute('data-pnt-temprano', '');
				// (2026-12-01, pedido: "la última foto que tengo en descargas como hero section, tanto en desktop como en mobile, quitar el video
				// momentáneamente") Navidad: el hero es una FOTO (hero/navidad.webp; diseño en navidad.css). Para volver al video: foto = ''
				// (y HERO_FOTO = '' en marca.js, que hace lo mismo en la vista previa).
				// (2026-12-02, pedido: "en mobile usá la foto anterior en el hero") el celular tiene su propia foto (hero/navidad-m.webp)
				// ?v=: la CDN (CloudFront) guarda la foto por su dirección y siguió dando la VIEJA a Chrome después de reemplazarla (2026-12-02).
				// Si se cambia una foto conservando el nombre, subir este número.
				var foto = (m ? "{{ 'panthera/hero/navidad-m.webp' | static_url }}" : "{{ 'panthera/hero/navidad.webp' | static_url }}") + '?v=20261202b';
				if (foto) {
					var im = document.createElement('img');
					im.className = 'pnt-hero-foto-img'; im.alt = ''; im.decoding = 'async';
					im.setAttribute('aria-hidden', 'true'); im.setAttribute('fetchpriority', 'high');
					// los armadores 3D esperan a que el hero esté andando (antes: el video) para armarse sin pelearle el procesador
					var listo = function () { document.documentElement.classList.add('pnt-hero-andando'); };
					im.addEventListener('load', listo); im.addEventListener('error', listo);
					im.src = foto;
					caja.appendChild(im);
					document.documentElement.classList.add('pnt-hero-foto');
				} else {
				var vel = m ? 0.811 : 0.892;      // (2026-11-26) compu un 10 % más rápido ("en desktop se ve demasiado lento"): 0,811 → 0,892; celular igual
				var v = document.createElement('video');
				v.muted = true; v.defaultMuted = true; v.defaultPlaybackRate = vel; v.loop = true; v.autoplay = true; v.playsInline = true; v.preload = 'auto';
				v.setAttribute('muted', ''); v.setAttribute('playsinline', ''); v.setAttribute('aria-hidden', 'true');
				v.poster = m ? "{{ 'panthera/hero/video-hero-m.webp' | static_url }}" : "{{ 'panthera/hero/video-hero.webp' | static_url }}";
				v.src = m ? "{{ 'panthera/hero/video-hero-m.mp4' | static_url }}" : "{{ 'panthera/hero/video-hero.mp4' | static_url }}";
				v.addEventListener('loadedmetadata', function () { v.playbackRate = vel; });
				v.addEventListener('playing', function () { document.documentElement.classList.add('pnt-hero-andando'); }, { once: true });
				caja.appendChild(v);
				}
				var cartel = sec.querySelector('.pnt-hero-cartel');      // (2026-11-26) el cartel de la oferta, escrito arriba (hero-oferta.tpl)
				if (cartel) { caja.appendChild(cartel); }
				sec.insertBefore(caja, sec.firstChild);
				document.documentElement.classList.add('pnt-hero-video');
			})();
		</script>

		{{ component('nubesdk-slot', { type: 'before_section_slider' }) }}

		{% if show_help or (show_component_help and not (has_main_slider or has_mobile_slider)) %}
			{% snipplet 'defaults/home/slider_help.tpl' %}
		{% else %}
			{% include 'snipplets/home/home-slider.tpl' %}
			{% if has_mobile_slider %}
				{% include 'snipplets/home/home-slider.tpl' with {mobile: true} %}
			{% endif %}
		{% endif %}

		{{ component('nubesdk-slot', { type: 'after_section_slider' }) }}

	</section>

{% elseif section_select == 'main_categories' %}

	{#  **** Main categories ****  #}
	{% if show_help or (show_component_help and not has_main_categories) %}
		{% snipplet 'defaults/home/main_categories_help.tpl' %}
	{% else %}
		{% include 'snipplets/home/home-categories.tpl' %}
	{% endif %}

{% elseif section_select == 'welcome' %}

	{#  **** Welcome message ****  #}
	{% if show_help or (show_component_help and not has_welcome_message) %}
		{% include 'snipplets/defaults/home/welcome_message_help.tpl' with { title: 'Mensaje de bienvenida'| translate, data_store: 'home-welcome-message' }  %}
	{% else %}
		{% include 'snipplets/home/home-welcome-message.tpl' %}
	{% endif %}

{% elseif section_select == 'institutional' %}

	{#  **** Institutional message ****  #}
	{% if show_help or (show_component_help and not has_institutional_message) %}
		{% include 'snipplets/defaults/home/welcome_message_help.tpl' with { title: 'Mensaje institucional'| translate, data_store: 'home-institutional-message' }  %}
	{% else %}
		{% include 'snipplets/home/home-welcome-message.tpl' with {institutional: true} %}
	{% endif %}

{% elseif section_select == 'products' %}

	{#  **** Featured products ****  #}
	{% if show_help or (show_component_help and not has_products) %}
		{% include 'snipplets/defaults/home/featured_products_help.tpl' with { products_title: 'Destacados' | translate, section_id: 'featured' }  %}
	{% else %}
		{% include 'snipplets/home/home-featured-products.tpl' with {'has_featured': true} %}
	{% endif %}

{% elseif section_select == 'new' %}

	{#  **** New products ****  #}
	{% if show_help or (show_component_help and not has_products) %}
		{% include 'snipplets/defaults/home/featured_products_help.tpl' with { products_title: 'Novedades' | translate, section_id: 'new' }  %}
	{% else %}
		{% include 'snipplets/home/home-featured-products.tpl' with {'has_new': true} %}
	{% endif %}

{% elseif section_select == 'sale' %}

	{#  **** Sale products ****  #}
	{% if show_help or (show_component_help and not has_products) %}
		{% include 'snipplets/defaults/home/featured_products_help.tpl' with { products_title: 'Ofertas' | translate, section_id: 'sale' }  %}
	{% else %}
		{% include 'snipplets/home/home-featured-products.tpl' with {'has_sale': true} %}
	{% endif %}

{% elseif section_select == 'informatives' %}

	{#  **** Informative banners ****  #}
	{% if show_help or (show_component_help and not has_informative_banners) %}
		{% snipplet 'defaults/home/informative_banners_help.tpl' %}
	{% else %}
		{% include 'snipplets/banner-services/banner-services.tpl' %}
	{% endif %}

{% elseif section_select == 'categories' %}

	{#  **** Categories banners ****  #}
	{{ component('nubesdk-slot', { type: 'before_section_banner_categories' }) }}

	<section class="section-banners-home" data-store="home-banner-categories">
		{% if show_help or (show_component_help and not has_banners) %}
			{% include 'snipplets/defaults/home/banners_help.tpl' with { banner_name: 'category', banner_title: 'Categoría' | translate, help_text: 'Podés destacar categorías de tu tienda desde' | translate, section_name: 'Banners de categorías' | translate }  %}
		{% else %}
			{% include 'snipplets/home/home-banners.tpl' with {'has_banner': true} %}
		{% endif %}
	</section>

	{{ component('nubesdk-slot', { type: 'after_section_banner_categories' }) }}

{% elseif section_select == 'main_product' %}

	{#  **** Main product ****  #}
	{% if show_help or (show_component_help and not has_products) %}
		{% snipplet 'defaults/home/main_product_help.tpl' %}
	{% else %}
		{% include 'snipplets/home/home-main-product.tpl' %}
	{% endif %}

{% elseif section_select == 'video' %}

	{#  **** Video embed ****  #}
	{% if show_help or (show_component_help and not has_video) %}
		{% snipplet 'defaults/home/video_help.tpl' %}
	{% else %}
		{% include 'snipplets/home/home-video.tpl' %}
	{% endif %}

{% elseif section_select == 'newsletter' %}

	{#  **** Newsletter ****  #}
	{% include 'snipplets/home/home-newsletter.tpl' %}

{% elseif section_select == 'instafeed' %}

	{#  **** Instafeed ****  #}
	{% if show_help or (show_component_help and not has_instafeed) %}
		{% snipplet 'defaults/home/instafeed_help.tpl' %}
	{% else %}
		{% include 'snipplets/home/home-instafeed.tpl' %}
	{% endif %}

{% elseif section_select == 'promotional' %}

	{#  **** Promotional banners ****  #}

	{{ component('nubesdk-slot', { type: 'before_section_banner_promotional' }) }}

	<section class="section-banners-home" data-store="home-banner-promotional">
		{% if show_help or (show_component_help and not has_promotional_banners) %}
			{% include 'snipplets/defaults/home/banners_help.tpl' with { banner_name: 'promotional', banner_title: 'Promoción' | translate, help_text: 'Podés mostrar tus promociones desde' | translate, section_name: 'Banners promocionales' | translate }  %}
		{% else %}
			{% include 'snipplets/home/home-banners.tpl' with {'has_banner_promotional': true} %}
		{% endif %}
	</section>

	{{ component('nubesdk-slot', { type: 'after_section_banner_promotional' }) }}

{% elseif section_select == 'news_banners' %}

	{#  **** News banners ****  #}
	{{ component('nubesdk-slot', { type: 'before_section_banner_news' }) }}

	<section class="section-banners-home" data-store="home-banner-news">
		{% if show_help or (show_component_help and not has_news_banners) %}
			{% include 'snipplets/defaults/home/banners_help.tpl' with { banner_name: 'news', banner_title: 'Nuevo' | translate, help_text: 'Podés mostrar tus últimas novedades desde' | translate, section_name: 'Banners de novedades' | translate }  %}
		{% else %}
			{% include 'snipplets/home/home-banners.tpl' with {'has_banner_news': true} %}
		{% endif %}
	</section>

	{{ component('nubesdk-slot', { type: 'after_section_banner_news' }) }}

{% elseif section_select == 'modules' %}

	{#  **** Modules ****  #}
	<section class="section-banners-home position-relative" data-store="home-image-text-module">
		{% if show_help or (show_component_help and not has_image_and_text_module) %}
			{% include 'snipplets/defaults/home/image_text_modules_help.tpl' %}
		{% else %}
			{% include 'snipplets/home/home-banners.tpl' with {'has_module': true} %}
		{% endif %}
	</section>

{% elseif section_select == 'brands' %}

	{#  **** Brands slider ****  #}
	{% if show_help or (show_component_help and not has_brands) %}
		{% snipplet 'defaults/home/brands_help.tpl' %}
	{% else %}
		{% include 'snipplets/home/home-brands.tpl' %}
	{% endif %}

{% elseif section_select == 'testimonials' %}

	{#  **** Testimonials slider ****  #}
	{% if show_help or (show_component_help and not has_testimonials) %}
		{% snipplet 'defaults/home/testimonials_help.tpl' %}
	{% else %}
		{% include 'snipplets/home/home-testimonials.tpl' %}
	{% endif %}

{% endif %}