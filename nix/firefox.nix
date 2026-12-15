{ ... }:

{
  programs.firefox = {
    enable = true;
    preferences = {
      "browser.ai.control.default" = "blocked";
      "browser.ml.chat.enabled" = false;
      "browser.ml.chat.page" = false;
      "browser.ml.linkPreview.enabled" = false;
      "browser.tabs.groups.smart.enabled" = false;
      "browser.translations.enable" = false;
      "browser.discovery.enabled" = false;
      "browser.privatebrowsing.autostart" = true;
      "browser.search.suggest.enabled" = false;
      "browser.urlbar.suggest.searches" = false;
      "browser.urlbar.suggest.history" = false;
      "browser.urlbar.suggest.bookmark" = false;
      "browser.urlbar.suggest.openpage" = false;
      "browser.urlbar.suggest.topsites" = false;
      "browser.urlbar.suggest.engines" = false;
      "browser.urlbar.suggest.quickactions" = false;
      "browser.urlbar.suggest.recentsearches" = false;
      "browser.urlbar.showSearchSuggestionsFirst" = false;
      "privacy.globalprivacycontrol.enabled" = true;
      "signon.rememberSignons" = false;
      "signon.autofillForms" = false;
      "signon.generation.enabled" = false;
      "network.prefetch-next" = false;
      "network.dns.disablePrefetch" = true;
      "network.http.speculative-parallel-limit" = 0;
      "media.videocontrols.picture-in-picture.video-toggle.enabled" = false;
    };
  };
}
