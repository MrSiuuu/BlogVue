<template>
  <div class="min-h-screen bg-dark-950">
    <!-- Header du blog -->
    <section class="bg-dark-900 py-16">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center">
          <h1 class="text-4xl md:text-5xl font-bold text-white mb-6">
            Blog
          </h1>
          <p class="text-xl text-dark-300 max-w-3xl mx-auto">
            Découvrez nos articles sur l'automatisation, l'IA appliquée et les workflows n8n. 
            Des tutoriels pratiques pour transformer vos processus métier.
          </p>
        </div>
      </div>
    </section>

    <!-- Filtres et recherche -->
    <section class="bg-dark-800 py-8 border-b border-dark-700">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex flex-col md:flex-row gap-4 items-center justify-between">
          <!-- Filtres par catégorie -->
          <div class="flex flex-wrap gap-2">
            <button
              @click="selectedCategory = null"
              :class="[
                'px-4 py-2 rounded-full text-sm font-medium transition-colors',
                selectedCategory === null
                  ? 'bg-accent-600 text-white'
                  : 'bg-dark-700 text-dark-300 hover:bg-dark-600'
              ]"
            >
              Toutes
            </button>
            <button
              v-for="category in categories"
              :key="category.slug"
              @click="selectedCategory = category.slug"
              :class="[
                'px-4 py-2 rounded-full text-sm font-medium transition-colors',
                selectedCategory === category.slug
                  ? 'bg-accent-600 text-white'
                  : 'bg-dark-700 text-dark-300 hover:bg-dark-600'
              ]"
            >
              {{ category.name }}
            </button>
          </div>

          <!-- Barre de recherche -->
          <div class="relative w-full md:w-80">
            <input
              v-model="searchQuery"
              type="text"
              placeholder="Rechercher un article..."
              class="w-full bg-dark-700 border border-dark-600 text-dark-100 placeholder-dark-400 rounded-lg pl-10 pr-4 py-2 focus:outline-none focus:ring-2 focus:ring-accent-500 focus:border-transparent"
            />
            <svg class="absolute left-3 top-2.5 h-5 w-5 text-dark-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
            </svg>
          </div>
        </div>
      </div>
    </section>

    <!-- Liste des articles -->
    <section class="py-16">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <!-- Résultats de recherche -->
        <div v-if="searchQuery" class="mb-8">
          <p class="text-dark-300">
            {{ filteredArticles.length }} article(s) trouvé(s) pour "{{ searchQuery }}"
          </p>
        </div>

        <!-- Grille des articles -->
        <div v-if="filteredArticles.length > 0" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
          <ArticleCard
            v-for="article in paginatedArticles"
            :key="article.id"
            :article="article"
          />
        </div>

        <!-- Message si aucun article -->
        <div v-else class="text-center py-16">
          <svg class="mx-auto h-12 w-12 text-dark-600 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
          </svg>
          <h3 class="text-lg font-medium text-dark-400 mb-2">
            Aucun article trouvé
          </h3>
          <p class="text-dark-500">
            Essayez de modifier vos critères de recherche ou de consulter toutes les catégories.
          </p>
        </div>

        <!-- Pagination -->
        <div v-if="totalPages > 1" class="mt-16 flex justify-center">
          <nav class="flex items-center space-x-2">
            <button
              @click="currentPage = Math.max(1, currentPage - 1)"
              :disabled="currentPage === 1"
              class="px-3 py-2 rounded-md text-sm font-medium text-dark-300 hover:text-white hover:bg-dark-700 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Précédent
            </button>
            
            <button
              v-for="page in visiblePages"
              :key="page"
              @click="currentPage = page"
              :class="[
                'px-3 py-2 rounded-md text-sm font-medium',
                page === currentPage
                  ? 'bg-accent-600 text-white'
                  : 'text-dark-300 hover:text-white hover:bg-dark-700'
              ]"
            >
              {{ page }}
            </button>
            
            <button
              @click="currentPage = Math.min(totalPages, currentPage + 1)"
              :disabled="currentPage === totalPages"
              class="px-3 py-2 rounded-md text-sm font-medium text-dark-300 hover:text-white hover:bg-dark-700 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Suivant
            </button>
          </nav>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
// Configuration SEO
useHead({
  title: 'Blog — Issa Kouyate — Automation & IA appliquée',
  meta: [
    { name: 'description', content: 'Découvrez nos articles sur l\'automatisation, l\'IA appliquée et les workflows n8n. Tutoriels pratiques et études de cas.' },
    { name: 'keywords', content: 'blog, automation, n8n, IA, intelligence artificielle, workflows, tutoriels' }
  ]
})

// État local
const searchQuery = ref('')
const selectedCategory = ref(null)
const currentPage = ref(1)
const itemsPerPage = 9

// Données mockées (à remplacer par Supabase)
const articles = ref([
  {
    id: 1,
    title: 'Créer votre premier workflow n8n en 10 minutes',
    excerpt: 'Guide étape par étape pour créer votre premier workflow d\'automatisation avec n8n. Parfait pour débuter.',
    slug: 'creer-premier-workflow-n8n',
    category: 'workflows-n8n',
    categoryName: 'Workflows n8n',
    coverUrl: '/images/workflow-n8n.jpg',
    publishedAt: '2024-01-15',
    readingTime: 8,
    tags: ['n8n', 'workflow', 'débutant']
  },
  {
    id: 2,
    title: 'Intégrer ChatGPT dans vos applications avec l\'API OpenAI',
    excerpt: 'Découvrez comment intégrer l\'intelligence artificielle de ChatGPT dans vos applications web et mobiles.',
    slug: 'integrer-chatgpt-api-openai',
    category: 'ia-appliquee',
    categoryName: 'IA appliquée',
    coverUrl: '/images/chatgpt-api.jpg',
    publishedAt: '2024-01-10',
    readingTime: 12,
    tags: ['ChatGPT', 'OpenAI', 'API', 'IA']
  },
  {
    id: 3,
    title: 'Automatiser la gestion des leads avec n8n et HubSpot',
    excerpt: 'Étude de cas complète sur l\'automatisation de la gestion des prospects avec n8n et HubSpot CRM.',
    slug: 'automatiser-gestion-leads-n8n-hubspot',
    category: 'etudes-de-cas',
    categoryName: 'Études de cas',
    coverUrl: '/images/hubspot-automation.jpg',
    publishedAt: '2024-01-05',
    readingTime: 15,
    tags: ['n8n', 'HubSpot', 'CRM', 'leads', 'automation']
  }
])

// Catégories
const categories = [
  { name: 'Workflows n8n', slug: 'workflows-n8n' },
  { name: 'IA appliquée', slug: 'ia-appliquee' },
  { name: 'Études de cas', slug: 'etudes-de-cas' },
  { name: 'Benchmarks', slug: 'benchmarks' },
  { name: 'Tutoriels rapides', slug: 'tutoriels-rapides' },
  { name: 'Outils & Ressources', slug: 'outils-ressources' }
]

// Filtrage des articles
const filteredArticles = computed(() => {
  let filtered = articles.value

  // Filtre par catégorie
  if (selectedCategory.value) {
    filtered = filtered.filter(article => article.category === selectedCategory.value)
  }

  // Filtre par recherche
  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase()
    filtered = filtered.filter(article => 
      article.title.toLowerCase().includes(query) ||
      article.excerpt.toLowerCase().includes(query) ||
      article.tags.some(tag => tag.toLowerCase().includes(query))
    )
  }

  return filtered
})

// Pagination
const totalPages = computed(() => Math.ceil(filteredArticles.value.length / itemsPerPage))
const paginatedArticles = computed(() => {
  const start = (currentPage.value - 1) * itemsPerPage
  const end = start + itemsPerPage
  return filteredArticles.value.slice(start, end)
})

const visiblePages = computed(() => {
  const pages = []
  const maxVisible = 5
  let start = Math.max(1, currentPage.value - Math.floor(maxVisible / 2))
  let end = Math.min(totalPages.value, start + maxVisible - 1)
  
  if (end - start + 1 < maxVisible) {
    start = Math.max(1, end - maxVisible + 1)
  }
  
  for (let i = start; i <= end; i++) {
    pages.push(i)
  }
  
  return pages
})

// Reset pagination quand les filtres changent
watch([searchQuery, selectedCategory], () => {
  currentPage.value = 1
})
</script>
