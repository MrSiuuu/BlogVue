<template>
  <div class="min-h-screen bg-dark-950">
    <!-- Header -->
    <section class="bg-dark-900 py-20">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h1 class="text-4xl md:text-6xl font-bold text-white mb-6">
          Glossaire
        </h1>
        <p class="text-xl md:text-2xl text-dark-300 max-w-4xl mx-auto">
          Découvrez les termes et concepts clés de l'automatisation et de l'IA appliquée. 
          Un guide complet pour comprendre le vocabulaire technique.
        </p>
      </div>
    </section>

    <!-- Barre de recherche -->
    <section class="bg-dark-800 py-8 border-b border-dark-700">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="relative">
          <input
            v-model="searchQuery"
            type="text"
            placeholder="Rechercher un terme..."
            class="w-full bg-dark-700 border border-dark-600 text-dark-100 placeholder-dark-400 rounded-lg pl-12 pr-4 py-4 text-lg focus:outline-none focus:ring-2 focus:ring-accent-500 focus:border-transparent"
          />
          <svg class="absolute left-4 top-4 h-6 w-6 text-dark-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
          </svg>
        </div>
      </div>
    </section>

    <!-- Navigation A-Z -->
    <section class="bg-dark-800 py-4 border-b border-dark-700">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex flex-wrap gap-1 justify-center">
          <button
            v-for="letter in alphabet"
            :key="letter"
            @click="selectedLetter = letter"
            :class="[
              'w-10 h-10 rounded-lg text-sm font-medium transition-colors',
              selectedLetter === letter
                ? 'bg-accent-600 text-white'
                : 'bg-dark-700 text-dark-300 hover:bg-dark-600'
            ]"
          >
            {{ letter }}
          </button>
        </div>
      </div>
    </section>

    <!-- Liste des termes -->
    <section class="py-16">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <!-- Résultats de recherche -->
        <div v-if="searchQuery" class="mb-8">
          <p class="text-dark-300">
            {{ filteredTerms.length }} terme(s) trouvé(s) pour "{{ searchQuery }}"
          </p>
        </div>

        <!-- Termes par lettre -->
        <div v-if="!searchQuery && selectedLetter" class="mb-8">
          <h2 class="text-2xl font-bold text-white mb-6">
            Termes commençant par "{{ selectedLetter }}"
          </h2>
        </div>

        <!-- Liste des termes -->
        <div v-if="filteredTerms.length > 0" class="space-y-6">
          <div
            v-for="term in filteredTerms"
            :key="term.id"
            class="card hover:border-accent-500 transition-all duration-300"
          >
            <div class="flex items-start justify-between">
              <div class="flex-1">
                <h3 class="text-xl font-semibold text-white mb-2">
                  {{ term.term }}
                </h3>
                <div class="prose prose-invert max-w-none">
                  <p class="text-dark-300 leading-relaxed">
                    {{ term.definition }}
                  </p>
                </div>
                <!-- Tags associés -->
                <div v-if="term.tags && term.tags.length > 0" class="mt-4">
                  <div class="flex flex-wrap gap-2">
                    <span
                      v-for="tag in term.tags"
                      :key="tag"
                      class="inline-flex items-center px-2 py-1 rounded-md text-xs font-medium bg-dark-700 text-dark-300"
                    >
                      {{ tag }}
                    </span>
                  </div>
                </div>
              </div>
              <!-- Lien vers les articles -->
              <div v-if="term.relatedArticles && term.relatedArticles.length > 0" class="ml-6">
                <p class="text-sm text-dark-400 mb-2">Articles liés :</p>
                <div class="space-y-1">
                  <NuxtLink
                    v-for="article in term.relatedArticles.slice(0, 2)"
                    :key="article.slug"
                    :to="`/blog/${article.slug}`"
                    class="block text-sm text-accent-500 hover:text-accent-400 transition-colors"
                  >
                    {{ article.title }}
                  </NuxtLink>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Message si aucun terme trouvé -->
        <div v-else class="text-center py-16">
          <svg class="mx-auto h-12 w-12 text-dark-600 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
          </svg>
          <h3 class="text-lg font-medium text-dark-400 mb-2">
            Aucun terme trouvé
          </h3>
          <p class="text-dark-500">
            Essayez de modifier vos critères de recherche ou de consulter une autre lettre.
          </p>
        </div>
      </div>
    </section>

    <!-- CTA Section -->
    <section class="py-20 bg-accent-600">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h2 class="text-3xl md:text-4xl font-bold text-white mb-6">
          Un terme manque ?
        </h2>
        <p class="text-xl text-accent-100 mb-8 max-w-2xl mx-auto">
          Si vous ne trouvez pas un terme ou si vous avez des suggestions, 
          n'hésitez pas à me contacter pour enrichir ce glossaire.
        </p>
        <div class="flex flex-col sm:flex-row gap-4 justify-center">
          <NuxtLink to="/contact" class="bg-white text-accent-600 hover:bg-accent-50 font-medium py-3 px-8 rounded-lg transition-colors">
            Me contacter
          </NuxtLink>
          <NuxtLink to="/blog" class="border-2 border-white text-white hover:bg-white hover:text-accent-600 font-medium py-3 px-8 rounded-lg transition-all">
            Lire mes articles
          </NuxtLink>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
// Configuration SEO
useHead({
  title: 'Glossaire — Issa Kouyate — Automation & IA appliquée',
  meta: [
    { name: 'description', content: 'Découvrez les termes et concepts clés de l\'automatisation et de l\'IA appliquée. Guide complet du vocabulaire technique.' },
    { name: 'keywords', content: 'glossaire, termes, automation, IA, intelligence artificielle, vocabulaire technique, définitions' }
  ]
})

// État local
const searchQuery = ref('')
const selectedLetter = ref(null)

// Alphabet pour la navigation
const alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('')

// Données des termes (à remplacer par Supabase)
const terms = ref([
  {
    id: 1,
    term: 'API',
    definition: 'Interface de programmation d\'application. Permet à différents logiciels de communiquer entre eux et d\'échanger des données de manière standardisée.',
    tags: ['technique', 'intégration', 'développement'],
    relatedArticles: [
      { slug: 'integrer-chatgpt-api-openai', title: 'Intégrer ChatGPT avec l\'API OpenAI' }
    ]
  },
  {
    id: 2,
    term: 'Workflow',
    definition: 'Séquence d\'étapes automatisées qui s\'exécutent dans un ordre défini pour accomplir une tâche ou un processus métier.',
    tags: ['automatisation', 'processus', 'n8n'],
    relatedArticles: [
      { slug: 'creer-premier-workflow-n8n', title: 'Créer votre premier workflow n8n' }
    ]
  },
  {
    id: 3,
    term: 'Webhook',
    definition: 'Mécanisme qui permet à une application d\'envoyer des données en temps réel à une autre application via une requête HTTP POST.',
    tags: ['intégration', 'temps réel', 'communication'],
    relatedArticles: []
  },
  {
    id: 4,
    term: 'Chatbot',
    definition: 'Programme informatique conçu pour simuler une conversation avec des utilisateurs humains, souvent utilisé pour le support client ou l\'assistance.',
    tags: ['IA', 'conversation', 'support'],
    relatedArticles: []
  },
  {
    id: 5,
    term: 'Machine Learning',
    definition: 'Sous-ensemble de l\'intelligence artificielle qui permet aux systèmes d\'apprendre et de s\'améliorer automatiquement à partir de données.',
    tags: ['IA', 'apprentissage', 'données'],
    relatedArticles: []
  },
  {
    id: 6,
    term: 'CRM',
    definition: 'Customer Relationship Management. Système de gestion de la relation client qui aide les entreprises à gérer leurs interactions avec les clients actuels et potentiels.',
    tags: ['vente', 'client', 'gestion'],
    relatedArticles: [
      { slug: 'automatiser-gestion-leads-n8n-hubspot', title: 'Automatiser la gestion des leads' }
    ]
  }
])

// Filtrage des termes
const filteredTerms = computed(() => {
  let filtered = terms.value

  // Filtre par recherche
  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase()
    filtered = filtered.filter(term => 
      term.term.toLowerCase().includes(query) ||
      term.definition.toLowerCase().includes(query) ||
      (term.tags && term.tags.some(tag => tag.toLowerCase().includes(query)))
    )
    return filtered
  }

  // Filtre par lettre
  if (selectedLetter.value) {
    filtered = filtered.filter(term => 
      term.term.toUpperCase().startsWith(selectedLetter.value)
    )
  }

  return filtered
})

// Reset de la lettre sélectionnée quand on recherche
watch(searchQuery, () => {
  selectedLetter.value = null
})
</script>
