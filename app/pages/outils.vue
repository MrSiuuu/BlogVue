<template>
  <div class="min-h-screen bg-dark-950">
    <!-- Header -->
    <section class="bg-dark-900 py-20">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h1 class="text-4xl md:text-6xl font-bold text-white mb-6">
          Outils & Ressources
        </h1>
        <p class="text-xl md:text-2xl text-dark-300 max-w-4xl mx-auto">
          Découvrez les outils essentiels pour l'automatisation et l'IA appliquée. 
          Des solutions testées et approuvées pour transformer vos processus.
        </p>
      </div>
    </section>

    <!-- Grille des outils -->
    <section class="py-20">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <!-- Filtres par catégorie -->
        <div class="mb-12">
          <div class="flex flex-wrap gap-3 justify-center">
            <button
              @click="selectedCategory = null"
              :class="[
                'px-4 py-2 rounded-full text-sm font-medium transition-colors',
                selectedCategory === null
                  ? 'bg-accent-600 text-white'
                  : 'bg-dark-700 text-dark-300 hover:bg-dark-600'
              ]"
            >
              Tous les outils
            </button>
            <button
              v-for="category in toolCategories"
              :key="category"
              @click="selectedCategory = category"
              :class="[
                'px-4 py-2 rounded-full text-sm font-medium transition-colors',
                selectedCategory === category
                  ? 'bg-accent-600 text-white'
                  : 'bg-dark-700 text-dark-300 hover:bg-dark-600'
              ]"
            >
              {{ category }}
            </button>
          </div>
        </div>

        <!-- Grille des outils -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
          <div
            v-for="tool in filteredTools"
            :key="tool.id"
            class="card group hover:border-accent-500 transition-all duration-300 transform hover:-translate-y-1"
          >
            <!-- Logo de l'outil -->
            <div class="flex items-center justify-between mb-4">
              <div class="w-16 h-16 bg-dark-800 rounded-lg flex items-center justify-center">
                <img
                  v-if="tool.logoUrl"
                  :src="tool.logoUrl"
                  :alt="tool.name"
                  class="w-10 h-10 object-contain"
                />
                <svg v-else class="w-8 h-8 text-dark-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
                </svg>
              </div>
              <div class="flex items-center space-x-2">
                <span v-if="tool.isAffiliate" class="inline-flex items-center px-2 py-1 rounded-full text-xs font-medium bg-accent-600 text-white">
                  Partenaire
                </span>
                <span class="text-xs text-dark-400">{{ tool.category }}</span>
              </div>
            </div>

            <!-- Nom et description -->
            <h3 class="text-xl font-semibold text-white mb-3 group-hover:text-accent-400 transition-colors">
              {{ tool.name }}
            </h3>
            <p class="text-dark-300 mb-6 leading-relaxed">
              {{ tool.shortDesc }}
            </p>

            <!-- Lien vers l'outil -->
            <a
              :href="tool.linkUrl"
              target="_blank"
              rel="noopener noreferrer"
              class="inline-flex items-center text-accent-500 hover:text-accent-400 font-medium transition-colors group-hover:translate-x-1"
            >
              Découvrir l'outil
              <svg class="w-4 h-4 ml-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
              </svg>
            </a>
          </div>
        </div>

        <!-- Message si aucun outil trouvé -->
        <div v-if="filteredTools.length === 0" class="text-center py-16">
          <svg class="mx-auto h-12 w-12 text-dark-600 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
          </svg>
          <h3 class="text-lg font-medium text-dark-400 mb-2">
            Aucun outil trouvé
          </h3>
          <p class="text-dark-500">
            Essayez de modifier vos critères de filtrage.
          </p>
        </div>
      </div>
    </section>

    <!-- CTA Section -->
    <section class="py-20 bg-accent-600">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h2 class="text-3xl md:text-4xl font-bold text-white mb-6">
          Besoin d'aide pour choisir ?
        </h2>
        <p class="text-xl text-accent-100 mb-8 max-w-2xl mx-auto">
          Découvrez mes tutoriels et guides pratiques pour maîtriser ces outils 
          et transformer vos processus métier.
        </p>
        <div class="flex flex-col sm:flex-row gap-4 justify-center">
          <NuxtLink to="/blog" class="bg-white text-accent-600 hover:bg-accent-50 font-medium py-3 px-8 rounded-lg transition-colors">
            Lire mes tutoriels
          </NuxtLink>
          <NuxtLink to="/contact" class="border-2 border-white text-white hover:bg-white hover:text-accent-600 font-medium py-3 px-8 rounded-lg transition-all">
            Me contacter
          </NuxtLink>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
// Configuration SEO
useHead({
  title: 'Outils & Ressources — Issa Kouyate — Automation & IA appliquée',
  meta: [
    { name: 'description', content: 'Découvrez les outils essentiels pour l\'automatisation et l\'IA appliquée. n8n, OpenAI, Supabase et plus encore.' },
    { name: 'keywords', content: 'outils, automation, n8n, OpenAI, Supabase, Zapier, IA, intelligence artificielle' }
  ]
})

// État local
const selectedCategory = ref(null)

// Données des outils (à remplacer par Supabase)
const tools = ref([
  {
    id: 1,
    name: 'n8n',
    shortDesc: 'Plateforme d\'automatisation open source pour créer des workflows complexes et intégrer des APIs multiples.',
    category: 'Workflow Automation',
    linkUrl: 'https://n8n.io',
    logoUrl: '/images/tools/n8n-logo.png',
    isAffiliate: false
  },
  {
    id: 2,
    name: 'OpenAI',
    shortDesc: 'APIs et modèles d\'intelligence artificielle pour intégrer ChatGPT, GPT-4 et d\'autres capacités IA.',
    category: 'Intelligence Artificielle',
    linkUrl: 'https://openai.com',
    logoUrl: '/images/tools/openai-logo.png',
    isAffiliate: false
  },
  {
    id: 3,
    name: 'Supabase',
    shortDesc: 'Alternative open source à Firebase avec base de données PostgreSQL, authentification et stockage.',
    category: 'Backend & Base de données',
    linkUrl: 'https://supabase.com',
    logoUrl: '/images/tools/supabase-logo.png',
    isAffiliate: false
  },
  {
    id: 4,
    name: 'Zapier',
    shortDesc: 'Plateforme d\'automatisation pour connecter des applications web sans code. Idéal pour débuter.',
    category: 'Workflow Automation',
    linkUrl: 'https://zapier.com',
    logoUrl: '/images/tools/zapier-logo.png',
    isAffiliate: false
  },
  {
    id: 5,
    name: 'Anthropic Claude',
    shortDesc: 'Modèles d\'IA conversationnelle avancés pour l\'analyse de texte et la génération de contenu.',
    category: 'Intelligence Artificielle',
    linkUrl: 'https://anthropic.com',
    logoUrl: '/images/tools/claude-logo.png',
    isAffiliate: false
  },
  {
    id: 6,
    name: 'HubSpot',
    shortDesc: 'CRM complet avec outils de marketing automation, vente et service client intégrés.',
    category: 'CRM & Marketing',
    linkUrl: 'https://hubspot.com',
    logoUrl: '/images/tools/hubspot-logo.png',
    isAffiliate: false
  }
])

// Catégories des outils
const toolCategories = computed(() => {
  const categories = [...new Set(tools.value.map(tool => tool.category))]
  return categories.sort()
})

// Filtrage des outils
const filteredTools = computed(() => {
  if (!selectedCategory.value) {
    return tools.value
  }
  return tools.value.filter(tool => tool.category === selectedCategory.value)
})
</script>
