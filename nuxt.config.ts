// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  
  // CSS global
  css: ['~/assets/css/main.css'],
  
  // Modules
  modules: [
    '@nuxtjs/supabase'
  ],
  
  // Configuration des variables d'environnement
  runtimeConfig: {
    // Variables privées (côté serveur uniquement)
    supabaseServiceRoleKey: process.env.SUPABASE_SERVICE_ROLE_KEY,
    
    // Variables publiques (côté client) - REQUIS pour Supabase
    public: {
      // Les valeurs doivent venir du fichier .env.* (pas de fallback avec des clés réelles)
      supabaseUrl: process.env.SUPABASE_URL,
      supabaseAnonKey: process.env.SUPABASE_ANON_KEY,
      siteUrl: process.env.NUXT_PUBLIC_SITE_URL || 'http://localhost:3000',
      appName: process.env.NUXT_PUBLIC_APP_NAME || 'Issa Kouyate — Automation & IA appliquée'
    }
  },
  
  // Configuration Supabase (redirection uniquement)
  supabase: {
    redirectOptions: {
      login: '/admin/login',
      callback: '/admin',
      exclude: ['/admin/login']
    }
  },
  
  // Configuration de l'application
  app: {
    head: {
      title: 'Issa Kouyate — Automation & IA appliquée',
      meta: [
        { charset: 'utf-8' },
        { name: 'viewport', content: 'width=device-width, initial-scale=1' },
        { name: 'description', content: 'Construire des workflows intelligents avec n8n & l\'IA' },
        { name: 'theme-color', content: '#0f172a' }
      ],
      link: [
        { rel: 'icon', type: 'image/x-icon', href: '/favicon.ico' }
      ]
    }
  },
  
  // Configuration du build
  build: {
    transpile: []
  },
  
  // Configuration Nitro
  nitro: {
    preset: 'node'
  }
})
