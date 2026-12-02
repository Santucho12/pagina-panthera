{# Cookie validation #}

{% if show_cookie_banner and not params.preview and not should_omit_consent_management %}
    <div class="js-notification js-notification-cookie-banner notification notification-fixed-bottom notification-above notification-primary text-left" style="display: none;">
        <div class="container-fluid p-0">
            <div class="row justify-content-center align-items-center">
                <div class="col col-md-auto pr-0">
                    {# Panthera (2026-11-26, campaña "50 % OFF"): texto corto para que el aviso entre en una fila en el celular (paginas.css 24 d).
                       Antes: 'Al navegar por este sitio <strong>aceptás el uso de cookies</strong> para agilizar tu experiencia de compra.' | translate #}
                    Al navegar aceptás el uso de <strong>cookies</strong>.
                </div>
                <div class="col-auto">
                    <a href="#" class="js-notification-close js-acknowledge-cookies btn btn-secondary btn-small" data-amplitude-event-name="cookie_banner_acknowledge_click">{{ "Entendido" | translate }}</a>
                </div>
            </div>
        </div>
    </div>
{% endif %}

{% if order_notification and status_page_url_notification %}
    <div class="js-notification js-notification-status-page notification notification-primary notification-order w-100" style="display:none;" data-url="{{ status_page_url_notification }}">
        <div class="container">
            <div class="row">
                <div class="col">
                    <a class="d-block d-sm-inline mr-2" href="{{ status_page_url_notification }}"><strong>{{ "Seguí acá" | translate }}</strong> {{ "tu última compra" | translate }}</a>
                    <a class="js-notification-close js-notification-status-page-close notification-close position-relative-md" href="#">
                        {% include "snipplets/svg/times.tpl" with {svg_custom_class: "icon-inline"} %}
                    </a>
                </div>
            </div>
        </div>
    </div>
{% endif %}

{% if add_to_cart %}
    {% set add_to_cart_fixed_value = add_to_cart_fixed ? true : false %}
    {% include "snipplets/notification-cart.tpl" with {add_to_cart_fixed: add_to_cart_fixed_value} %}
{% endif %}
