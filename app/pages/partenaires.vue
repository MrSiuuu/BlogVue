<template>
  <div class="min-h-screen bg-dark-950">
    <!-- Header -->
    <section class="bg-dark-900 py-20">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h1 class="text-4xl md:text-6xl font-bold text-white mb-6">
          Partenaires
        </h1>
        <p class="text-xl md:text-2xl text-dark-300 max-w-4xl mx-auto">
          Découvrez mes partenaires et collaborations dans le domaine de l'automatisation 
          et de l'intelligence artificielle.
        </p>
      </div>
    </section>

    <!-- Introduction -->
    <section class="py-16 bg-dark-900">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h2 class="text-3xl font-bold text-white mb-6">
          Ensemble pour l'innovation
        </h2>
        <p class="text-lg text-dark-300 leading-relaxed">
          Je collabore avec des entreprises et organisations partageant ma vision 
          de démocratiser l'automatisation et l'IA. Ensemble, nous créons des solutions 
          innovantes pour transformer les processus métier.
        </p>
      </div>
    </section>

    <!-- Liste des partenaires -->
    <section class="py-20">
      <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
          <div
            v-for="partner in partners"
            :key="partner.id"
            class="card hover:border-accent-500 transition-all duration-300 transform hover:-translate-y-1"
          >
            <!-- Logo et informations -->
            <div class="flex items-start space-x-4">
              <div class="w-20 h-20 bg-dark-800 rounded-lg flex items-center justify-center flex-shrink-0">
                <img
                  v-if="partner.logoUrl"
                  :src="partner.logoUrl"
                  :alt="partner.name"
                  class="w-12 h-12 object-contain"
                />
                <svg v-else class="w-10 h-10 text-dark-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
                </svg>
              </div>
              
              <div class="flex-1">
                <h3 class="text-xl font-semibold text-white mb-2">
                  {{ partner.name }}
                </h3>
                <p class="text-dark-300 mb-4 leading-relaxed">
                  {{ partner.description }}
                </p>
                
                <!-- Type de partenariat -->
                <div class="flex items-center space-x-3 mb-4">
                  <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium" :class="getPartnerTypeClass(partner.type)">
                    {{ getPartnerTypeLabel(partner.type) }}
                  </span>
                  <span v-if="partner.location" class="text-sm text-dark-400">
                    📍 {{ partner.location }}
                  </span>
                </div>
                
                <!-- Lien vers le partenaire -->
                <a
                  :href="partner.linkUrl"
                  target="_blank"
                  rel="noopener noreferrer"
                  class="inline-flex items-center text-accent-500 hover:text-accent-400 font-medium transition-colors"
                >
                  Visiter le site
                  <svg class="w-4 h-4 ml-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Section collaboration -->
    <section class="py-20 bg-accent-600">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h2 class="text-3xl md:text-4xl font-bold text-white mb-6">
          Intéressé par une collaboration ?
        </h2>
        <p class="text-xl text-accent-100 mb-8 max-w-2xl mx-auto">
          Vous êtes une entreprise ou une organisation intéressée par l'automatisation 
          et l'IA ? Discutons de la façon dont nous pouvons travailler ensemble.
        </p>
        <div class="flex flex-col sm:flex-row gap-4 justify-center">
          <NuxtLink to="/contact" class="bg-white text-accent-600 hover:bg-accent-50 font-medium py-3 px-8 rounded-lg transition-colors">
            Discuter d'un projet
          </NuxtLink>
          <a href="#" class="border-2 border-white text-white hover:bg-white hover:text-accent-600 font-medium py-3 px-8 rounded-lg transition-all">
            Suivez-moi sur LinkedIn
          </a>
        </div>
      </div>
    </section>

    <!-- Valeurs de partenariat -->
    <section class="py-20 bg-dark-900">
      <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center mb-16">
          <h2 class="text-3xl font-bold text-white mb-6">
            Mes valeurs de partenariat
          </h2>
          <p class="text-lg text-dark-300 max-w-3xl mx-auto">
            Chaque collaboration est basée sur des principes solides pour garantir 
            des résultats durables et une relation de confiance.
          </p>
        </div>
        
        <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
          <div class="text-center">
            <div class="w-16 h-16 bg-accent-600 rounded-full flex items-center justify-center mx-auto mb-4">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <h3 class="text-xl font-semibold text-white mb-3">
              Qualité & Excellence
            </h3>
            <p class="text-dark-300">
              Chaque projet est mené avec rigueur et attention aux détails pour 
              garantir des résultats exceptionnels.
            </p>
          </div>
          
          <div class="text-center">
            <div class="w-16 h-16 bg-accent-600 rounded-full flex items-center justify-center mx-auto mb-4">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
              </svg>
            </div>
            <h3 class="text-xl font-semibold text-white mb-3">
              Collaboration & Transparence
            </h3>
            <p class="text-dark-300">
              Communication ouverte et partage d'informations pour une collaboration 
              efficace et des résultats optimaux.
            </p>
          </div>
          
          <div class="text-center">
            <div class="w-16 h-16 bg-accent-600 rounded-full flex items-center justify-center mx-auto mb-4">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z" />
              </svg>
            </div>
            <h3 class="text-xl font-semibold text-white mb-3">
              Innovation & Impact
            </h3>
            <p class="text-dark-300">
              Recherche constante de solutions innovantes pour créer un impact 
              positif sur vos processus métier.
            </p>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
// Configuration SEO
useHead({
  title: 'Partenaires — Issa Kouyate — Automation & IA appliquée',
  meta: [
    { name: 'description', content: 'Découvrez mes partenaires et collaborations dans le domaine de l\'automatisation et de l\'intelligence artificielle.' },
    { name: 'keywords', content: 'partenaires, collaboration, automation, IA, intelligence artificielle, n8n, projets' }
  ]
})

// Données des partenaires (à remplacer par Supabase)
const partners = ref([
  {
    id: 1,
    name: 'Chariow',
    description: 'Agence spécialisée dans l\'automatisation des processus métier et l\'intégration de solutions IA pour les entreprises.',
    type: 'agence',
    location: 'France',
    linkUrl: 'https://chariow.com',
    logoUrl: '/images/partners/chariow-logo.png'
  },
  {
    id: 2,
    name: 'Future Agence',
    description: 'Organisation dédiée au développement technologique en Afrique, spécialisée dans l\'innovation et l\'automatisation.',
    type: 'organisation',
    location: 'Afrique',
    linkUrl: '#',
    logoUrl: null
  }
])

// Types de partenariat
const partnerTypes = {
  agence: { label: 'Agence', class: 'bg-accent-600 text-white' },
  organisation: { label: 'Organisation', class: 'bg-dark-600 text-white' },
  startup: { label: 'Startup', class: 'bg-green-600 text-white' },
  entreprise: { label: 'Entreprise', class: 'bg-blue-600 text-white' }
}

// Fonctions utilitaires
const getPartnerTypeLabel = (type) => {
  return partnerTypes[type]?.label || 'Partenaire'
}

const getPartnerTypeClass = (type) => {
  return partnerTypes[type]?.class || 'bg-dark-600 text-white'
}
</script>
