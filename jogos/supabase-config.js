// Configuração opcional do Supabase para ativar o Ranking Online ("Melhores do Mês").
// Enquanto url e anonKey estiverem vazios, a Arena funciona normalmente em modo local (demonstração no navegador).
// Siga o arquivo GUIA_RANKING_SUPABASE.md na raiz do pacote para ativar em ~5 minutos (plano gratuito).
window.HUMANAS_SUPABASE_CONFIG = {
  url: "",      // Ex.: "https://SEU-PROJETO.supabase.co"
  anonKey: ""   // Chave pública anon (Settings -> API -> Project API keys)
};
