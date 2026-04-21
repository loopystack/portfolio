(function () {
  'use strict';

  var THEME_KEY = 'portfolio-theme';
  var LANG_KEY = 'portfolio-lang';

  var I18N = {
    en: {
      label_language: 'Language',
      theme_use_light: 'Switch to bright mode',
      theme_use_dark: 'Switch to dark mode',
      menu_open: 'Open menu',
      nav_home: 'Home',
      nav_portfolio: 'Portfolio',
      nav_services: 'Services',
      nav_about: 'About',
      nav_contact: 'Contact',
      nav_cta: 'Contact Me',
      footer_tagline:
        'Daniel De Leon — email marketing and presentation design support. Organized, brand-conscious, and easy for teams to run with.',
      footer_quick: 'Quick links',
      footer_contact_h: 'Contact',
      footer_linkedin: 'LinkedIn',
      footer_rights: 'All rights reserved.',
      idx_kicker: 'Daniel De Leon · Email & branded content',
      idx_h1: 'Email Marketing & Design Portfolio',
      idx_lead:
        'I create clean, branded email campaigns and Canva-style presentations that improve clarity, engagement, and visual consistency.',
      idx_body:
        'From Mailchimp setup and template formatting to presentation design in Canva, I help teams keep messaging organized, audience-ready, and aligned with brand standards—so every send and every slide feels intentional.',
      idx_view_portfolio: 'View Portfolio',
      idx_featured_kicker: 'Featured work',
      idx_featured_h2: 'Selected projects',
      idx_featured_intro:
        'A snapshot of campaign design, presentation work, and structured marketing support—each focused on clarity and brand alignment.',
      idx_cta_h2:
        'Looking for support with email campaigns and branded content?',
      idx_cta_p:
        'Share a bit about your audience and goals—I’ll follow up with thoughtful questions and a clear path forward.',
      idx_cta_btn: 'Get In Touch',
      page_portfolio_h1: 'Work samples across email and presentations',
      page_portfolio_intro:
        'Six representative projects—each with a clear goal, thoughtful layout, and practical deliverables for marketing stakeholders.',
      pf_label_tools: 'Tools:',
      pf_detail_btn: 'View details',
      pf_overlay_1: 'Tampa Property Management',
      pf_overlay_2: 'City Arts Collective',
      pf_overlay_3: 'Lakeside Family Health',
      pf_overlay_4: 'Metro Film House',
      pf_overlay_5: 'Parker Street Commerce',
      pf_overlay_6: 'Northwind Quarterly Review',
      pf_show_tag1: 'Email campaign',
      pf_show_tag2: 'Newsletter design',
      pf_show_tag3: 'Email campaign',
      pf_show_tag4: 'Canva presentation',
      pf_show_tag5: 'Segmentation strategy',
      pf_show_tag6: 'Campaign report',
      pf_show_t1: 'Multi-send launch funnel — Mailchimp',
      pf_show_t2: 'Monthly member digest — Mailchimp',
      pf_show_t3: 'Wellness screening promo — Mailchimp',
      pf_show_t4: 'Partner sponsorship deck — Canva',
      pf_show_t5: 'Lifecycle & tags model — Mailchimp',
      pf_show_t6: 'Executive KPI snapshot — Canva',
      pf_show_d1:
        'Three-part launch aligned to a landing page: teaser, reveal, and last-call—one CTA per message and matched preview text.',
      pf_show_d2:
        'Editorial-style digest: hero story, three feature slots, and a dated events rail editors can refresh in under an hour.',
      pf_show_d3:
        'Trust-first layout: plain-language benefits, booking module, and extra space around disclaimers for mobile readers.',
      pf_show_d4:
        'Story-first widescreen deck: audience proof, package tiers, and appendix detail—exported for live pitches and PDF follow-ups.',
      pf_show_d5:
        'Field + tag map for welcome, engaged, at-risk, and VIP—paired with a monthly hygiene checklist the admin can run in one pass.',
      pf_show_d6:
        'One-page recap: core metrics, trend strip, and three prioritized tests—written for stakeholders who want the “so what,” not raw CSVs.',
      pf_tool_1: 'Mailchimp, Canva, brand guidelines',
      pf_tool_2: 'Mailchimp, Canva, Google Sheets',
      pf_tool_3: 'Mailchimp, Adobe Photoshop, Canva',
      pf_tool_4: 'Canva, brand kit, stock imagery',
      pf_tool_5: 'Mailchimp, Google Sheets, ClickUp',
      pf_tool_6: 'Mailchimp analytics, Canva, Sheets',
      page_about_h1: 'Marketing support rooted in clarity and craft',
      page_about_intro:
        'I help teams communicate with confidence—through polished email campaigns, structured presentations, and dependable coordination behind the scenes.',
      page_services_h1: 'Support that keeps campaigns and decks moving',
      page_services_intro:
        'Practical deliverables for marketing teams—clear scope, tidy handoffs, and visuals that feel on-brand from subject line to final slide.',
      page_contact_h1: 'Let’s talk about your next send or deck',
      page_contact_intro:
        'Share a short note about your goals, timeline, and tools. I typically reply within two business days.',
      page_contact_email_h: 'Direct email',
      page_contact_email_p1: 'Prefer email? Reach me at',
      page_contact_linkedin: 'Connect on LinkedIn',
      contact_extra:
        'If your note includes links to brand guidelines or example campaigns, even better—I can respond with relevant questions faster.',
      page_contact_form_h: 'Send a message',
      page_contact_success:
        'Thank you—your message is ready to send via your email app. If nothing opens, email me directly using the address on the left.',
      form_name: 'Name',
      form_email: 'Email',
      form_subject: 'Subject',
      form_message: 'Message',
      form_submit: 'Send message',
      err_name: 'Please enter your name.',
      err_email: 'Please enter your email address.',
      err_email_fmt: 'Please enter a valid email address.',
      err_subject: 'Please add a subject line.',
      err_message: 'Please write a short message.',
      case_h1: 'How structured design supports real marketing goals',
      case_intro:
        'These case studies outline how I approach email campaigns, presentations, and marketing support—process, deliverables, and outcomes described in clear, qualitative terms (add real metrics and screenshots from your own projects as you finalize each piece).',
      case_note:
        'Gallery mockups below illustrate layout and deliverable types. Swap in your own PNG or PDF exports anytime.',
    },
    es: {
      label_language: 'Idioma',
      theme_use_light: 'Modo claro',
      theme_use_dark: 'Modo oscuro',
      menu_open: 'Abrir menú',
      nav_home: 'Inicio',
      nav_portfolio: 'Portafolio',
      nav_services: 'Servicios',
      nav_about: 'Sobre mí',
      nav_contact: 'Contacto',
      nav_cta: 'Contáctame',
      footer_tagline:
        'Daniel De Leon — apoyo en email marketing y diseño de presentaciones. Organizado, con enfoque de marca y fácil de ejecutar en equipo.',
      footer_quick: 'Enlaces',
      footer_contact_h: 'Contacto',
      footer_linkedin: 'LinkedIn',
      footer_rights: 'Todos los derechos reservados.',
      idx_kicker: 'Daniel De Leon · Email y contenido de marca',
      idx_h1: 'Portafolio de email marketing y diseño',
      idx_lead:
        'Creo campañas de correo limpias y presentaciones estilo Canva que mejoran claridad, interacción y coherencia visual.',
      idx_body:
        'Desde la configuración en Mailchimp y plantillas hasta presentaciones en Canva, ayudo a equipos a mantener el mensaje organizado, listo para la audiencia y alineado con la marca—cada envío y cada diapositiva con intención.',
      idx_view_portfolio: 'Ver portafolio',
      idx_featured_kicker: 'Trabajos destacados',
      idx_featured_h2: 'Proyectos seleccionados',
      idx_featured_intro:
        'Una muestra de diseño de campañas, presentaciones y apoyo de marketing—con foco en claridad y marca.',
      idx_cta_h2: '¿Buscas apoyo con campañas de email y contenido de marca?',
      idx_cta_p:
        'Cuéntame tu audiencia y tus objetivos—te responderé con preguntas claras y un siguiente paso.',
      idx_cta_btn: 'Hablemos',
      page_portfolio_h1: 'Muestras de trabajo en email y presentaciones',
      page_portfolio_intro:
        'Seis proyectos representativos—cada uno con objetivo claro, diseño cuidado y entregables útiles para marketing.',
      pf_label_tools: 'Herramientas:',
      pf_detail_btn: 'Ver detalles',
      pf_overlay_1: 'Tampa Property Management',
      pf_overlay_2: 'City Arts Collective',
      pf_overlay_3: 'Lakeside Family Health',
      pf_overlay_4: 'Metro Film House',
      pf_overlay_5: 'Parker Street Commerce',
      pf_overlay_6: 'Northwind Quarterly Review',
      pf_show_tag1: 'Campaña de email',
      pf_show_tag2: 'Diseño de newsletter',
      pf_show_tag3: 'Campaña de email',
      pf_show_tag4: 'Presentación en Canva',
      pf_show_tag5: 'Estrategia de segmentación',
      pf_show_tag6: 'Informe de campaña',
      pf_show_t1: 'Embudo de lanzamiento multi-envío — Mailchimp',
      pf_show_t2: 'Digest mensual para miembros — Mailchimp',
      pf_show_t3: 'Promo de chequeo de bienestar — Mailchimp',
      pf_show_t4: 'Deck de patrocinio para socios — Canva',
      pf_show_t5: 'Modelo de ciclo de vida y etiquetas — Mailchimp',
      pf_show_t6: 'Resumen ejecutivo de KPI — Canva',
      pf_show_d1:
        'Lanzamiento en tres partes alineado a una landing: teaser, revelación y último aviso—un CTA por mensaje y texto de vista previa coherente.',
      pf_show_d2:
        'Digest editorial: historia principal, tres bloques destacados y carril de eventos con fechas que el equipo puede actualizar en menos de una hora.',
      pf_show_d3:
        'Diseño que genera confianza: beneficios en lenguaje claro, módulo de reserva y más espacio alrededor de avisos legales en móvil.',
      pf_show_d4:
        'Deck panorámico con narrativa primero: prueba de audiencia, niveles de paquete y anexo—exportable para reuniones en vivo y PDF.',
      pf_show_d5:
        'Mapa de campos y etiquetas para bienvenida, activos, en riesgo y VIP—con checklist mensual de higiene que el admin puede ejecutar de una vez.',
      pf_show_d6:
        'Recap de una página: métricas clave, tendencia y tres pruebas priorizadas—redactado para quienes buscan el “qué implica”, no el CSV crudo.',
      pf_tool_1: 'Mailchimp, Canva, guía de marca',
      pf_tool_2: 'Mailchimp, Canva, Google Sheets',
      pf_tool_3: 'Mailchimp, Adobe Photoshop, Canva',
      pf_tool_4: 'Canva, kit de marca, stock',
      pf_tool_5: 'Mailchimp, Google Sheets, ClickUp',
      pf_tool_6: 'Analítica Mailchimp, Canva, Sheets',
      page_about_h1: 'Apoyo de marketing con claridad y oficio',
      page_about_intro:
        'Ayudo a equipos a comunicar con seguridad—con campañas de email pulidas, presentaciones ordenadas y coordinación fiable.',
      page_services_h1: 'Servicios que mantienen campañas y decks en marcha',
      page_services_intro:
        'Entregables prácticos para equipos de marketing—alcance claro, entregas ordenadas y piezas alineadas con la marca.',
      page_contact_h1: 'Hablemos de tu próximo envío o presentación',
      page_contact_intro:
        'Envía una nota breve sobre objetivos, plazos y herramientas. Suelo responder en dos días hábiles.',
      page_contact_email_h: 'Correo directo',
      page_contact_email_p1: '¿Prefieres correo? Escríbeme a',
      page_contact_linkedin: 'Conectar en LinkedIn',
      contact_extra:
        'Si incluyes enlaces a guías de marca o campañas de ejemplo, mejor aún—podré responder con preguntas más útiles.',
      page_contact_form_h: 'Enviar mensaje',
      page_contact_success:
        'Gracias—tu mensaje está listo para abrir en tu app de correo. Si no se abre, escríbeme al correo de la izquierda.',
      form_name: 'Nombre',
      form_email: 'Correo',
      form_subject: 'Asunto',
      form_message: 'Mensaje',
      form_submit: 'Enviar mensaje',
      err_name: 'Por favor ingresa tu nombre.',
      err_email: 'Por favor ingresa tu correo.',
      err_email_fmt: 'Por favor ingresa un correo válido.',
      err_subject: 'Por favor agrega un asunto.',
      err_message: 'Por favor escribe un breve mensaje.',
      case_h1: 'Cómo el diseño estructurado apoya objetivos de marketing',
      case_intro:
        'Estos casos describen mi enfoque en campañas de email, presentaciones y apoyo de marketing—proceso, entregables y resultados en términos claros (añade métricas y capturas reales al finalizar).',
      case_note:
        'Las galerías muestran maquetas de ejemplo. Puedes sustituirlas por tus propios PNG o PDF cuando quieras.',
    },
  };

  function getLang() {
    try {
      var l = localStorage.getItem(LANG_KEY);
      if (l === 'es' || l === 'en') return l;
    } catch (e) {}
    return 'en';
  }

  function getTheme() {
    try {
      var stored = localStorage.getItem(THEME_KEY);
      if (stored === 'light' || stored === 'dark') return stored;
    } catch (e) {}
    return window.matchMedia('(prefers-color-scheme: light)').matches
      ? 'light'
      : 'dark';
  }

  var currentLang = 'en';

  function t(key) {
    var pack = I18N[currentLang] || I18N.en;
    return pack[key] != null ? pack[key] : I18N.en[key] || key;
  }

  function applyTheme(theme) {
    document.documentElement.setAttribute('data-theme', theme);
    try {
      localStorage.setItem(THEME_KEY, theme);
    } catch (e) {}
    var btn = document.getElementById('theme-toggle');
    if (btn) {
      btn.setAttribute(
        'aria-label',
        theme === 'dark'
          ? t('theme_use_light')
          : t('theme_use_dark')
      );
      btn.setAttribute('aria-pressed', theme === 'dark' ? 'true' : 'false');
    }
  }

  function toggleTheme() {
    var cur =
      document.documentElement.getAttribute('data-theme') || 'dark';
    applyTheme(cur === 'dark' ? 'light' : 'dark');
  }

  function applyLang(lang) {
    if (lang !== 'es' && lang !== 'en') lang = 'en';
    currentLang = lang;
    document.documentElement.setAttribute('lang', lang);
    try {
      localStorage.setItem(LANG_KEY, lang);
    } catch (e) {}

    var sel = document.getElementById('lang-select');
    if (sel) sel.value = lang;

    document.querySelectorAll('[data-i18n]').forEach(function (el) {
      var key = el.getAttribute('data-i18n');
      if (key && t(key)) el.textContent = t(key);
    });

    var themeBtn = document.getElementById('theme-toggle');
    if (themeBtn) {
      var th =
        document.documentElement.getAttribute('data-theme') || 'dark';
      themeBtn.setAttribute(
        'aria-label',
        th === 'dark' ? t('theme_use_light') : t('theme_use_dark')
      );
    }

    var label = document.querySelector('label[for="lang-select"]');
    if (label && label.getAttribute('data-i18n')) {
      label.textContent = t('label_language');
    }

    var y = new Date().getFullYear();
    var fc = document.getElementById('footer-copy');
    if (fc) {
      fc.textContent =
        '© ' + y + ' Daniel De Leon. ' + t('footer_rights');
    }

    var formSuccess = document.getElementById('form-success');
    if (formSuccess) {
      formSuccess.textContent = t('page_contact_success');
    }

    document.querySelectorAll('[data-i18n-placeholder]').forEach(function (el) {
      var key = el.getAttribute('data-i18n-placeholder');
      if (key && t(key)) el.setAttribute('placeholder', t(key));
    });

    var nt = document.querySelector('.nav-toggle');
    if (nt) nt.setAttribute('aria-label', t('menu_open'));
  }

  applyTheme(getTheme());
  applyLang(getLang());

  var themeToggle = document.getElementById('theme-toggle');
  if (themeToggle) {
    themeToggle.addEventListener('click', toggleTheme);
  }

  var langSelect = document.getElementById('lang-select');
  if (langSelect) {
    langSelect.addEventListener('change', function () {
      applyLang(langSelect.value);
    });
  }

  document.querySelectorAll('a[href^="#"]').forEach(function (anchor) {
    anchor.addEventListener('click', function (e) {
      var id = this.getAttribute('href');
      if (id.length > 1) {
        var target = document.querySelector(id);
        if (target) {
          e.preventDefault();
          target.scrollIntoView({ behavior: 'smooth', block: 'start' });
        }
      }
    });
  });

  function onScrollFade() {
    var els = document.querySelectorAll('.fade-in');
    var vh = window.innerHeight || document.documentElement.clientHeight;
    els.forEach(function (el) {
      var rect = el.getBoundingClientRect();
      if (rect.top < vh * 0.88) {
        el.classList.add('is-visible');
      }
    });
  }

  window.addEventListener('scroll', onScrollFade, { passive: true });
  window.addEventListener('load', onScrollFade);
  onScrollFade();

  var form = document.getElementById('contact-form');
  if (form) {
    var successEl = document.getElementById('form-success');
    var errorEl = document.getElementById('form-error');

    function showError(msg) {
      if (errorEl) {
        errorEl.textContent = msg;
        errorEl.hidden = false;
      }
      if (successEl) successEl.hidden = true;
    }

    function clearMessages() {
      if (errorEl) {
        errorEl.hidden = true;
        errorEl.textContent = '';
      }
    }

    function validateEmail(value) {
      return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value);
    }

    form.addEventListener('submit', function (e) {
      e.preventDefault();
      clearMessages();
      if (successEl) successEl.hidden = true;

      var name = form.querySelector('[name="name"]');
      var email = form.querySelector('[name="email"]');
      var subject = form.querySelector('[name="subject"]');
      var message = form.querySelector('[name="message"]');

      if (!name || !name.value.trim()) {
        showError(t('err_name'));
        if (name) name.focus();
        return;
      }
      if (!email || !email.value.trim()) {
        showError(t('err_email'));
        if (email) email.focus();
        return;
      }
      if (!validateEmail(email.value.trim())) {
        showError(t('err_email_fmt'));
        email.focus();
        return;
      }
      if (!subject || !subject.value.trim()) {
        showError(t('err_subject'));
        if (subject) subject.focus();
        return;
      }
      if (!message || !message.value.trim()) {
        showError(t('err_message'));
        if (message) message.focus();
        return;
      }

      var toEmail =
        form.getAttribute('data-contact-email') || 'danieldeleon9921@gmail.com';
      var body =
        'Name: ' +
        name.value.trim() +
        '\nEmail: ' +
        email.value.trim() +
        '\n\n' +
        message.value.trim();
      var mailto =
        'mailto:' +
        toEmail +
        '?subject=' +
        encodeURIComponent(subject.value.trim()) +
        '&body=' +
        encodeURIComponent(body);

      window.location.href = mailto;

      if (successEl) {
        successEl.textContent = t('page_contact_success');
        successEl.hidden = false;
      }
      form.reset();
    });
  }

  var mobileToggle = document.querySelector('.nav-toggle');
  var navList = document.querySelector('.nav-list');
  if (mobileToggle && navList) {
    mobileToggle.addEventListener('click', function () {
      var open = navList.classList.toggle('is-open');
      mobileToggle.setAttribute('aria-expanded', open ? 'true' : 'false');
    });
    navList.querySelectorAll('a').forEach(function (link) {
      link.addEventListener('click', function () {
        navList.classList.remove('is-open');
        mobileToggle.setAttribute('aria-expanded', 'false');
      });
    });
  }
})();
