<template>
  <div class="min-h-screen bg-dark-950">
    <!-- Header Admin -->
    <header class="bg-dark-900 border-b border-dark-700">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between h-16">
          <div class="flex items-center">
            <h1 class="text-xl font-semibold text-white">
              Administration
            </h1>
          </div>
          
          <!-- Menu utilisateur -->
          <div class="flex items-center space-x-4">
            <span class="text-dark-300 text-sm">
              {{ user?.email }}
            </span>
            <button
              @click="handleLogout"
              class="btn-outline text-sm"
            >
              Déconnexion
            </button>
          </div>
        </div>
      </div>
    </header>

    <!-- Navigation Admin -->
    <nav class="bg-dark-800 border-b border-dark-700">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex space-x-8">
          <NuxtLink
            to="/admin"
            class="border-b-2 border-transparent text-dark-300 hover:text-white hover:border-dark-600 py-4 px-1 text-sm font-medium transition-colors"
          >
            Tableau de bord
          </NuxtLink>
          <NuxtLink
            to="/admin/articles"
            class="border-b-2 border-accent-500 text-accent-400 py-4 px-1 text-sm font-medium"
          >
            Articles
          </NuxtLink>
          <NuxtLink
            to="/admin/glossaire"
            class="border-b-2 border-transparent text-dark-300 hover:text-white hover:border-dark-600 py-4 px-1 text-sm font-medium transition-colors"
          >
            Glossaire
          </NuxtLink>
          <NuxtLink
            to="/admin/outils"
            class="border-b-2 border-transparent text-dark-300 hover:text-white hover:border-dark-600 py-4 px-1 text-sm font-medium transition-colors"
          >
            Outils
          </NuxtLink>
          <NuxtLink
            to="/admin/partenaires"
            class="border-b-2 border-transparent text-dark-300 hover:text-white hover:border-dark-600 py-4 px-1 text-sm font-medium transition-colors"
          >
            Partenaires
          </NuxtLink>
        </div>
      </div>
    </nav>

    <!-- Contenu principal -->
    <main class="max-w-7xl mx-auto py-8 px-4 sm:px-6 lg:px-8">
      <!-- Header de la page -->
      <div class="flex items-center justify-between mb-8">
        <div>
          <h2 class="text-3xl font-bold text-white mb-2">
            Gestion des articles
          </h2>
          <p class="text-dark-300">
            Créez, modifiez et gérez vos articles de blog
          </p>
        </div>
        <NuxtLink
          to="/admin/articles/new"
          class="btn-primary"
        >
          <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
          </svg>
          Nouvel article
        </NuxtLink>
      </div>

      <!-- Filtres et recherche -->
      <div class="card mb-6">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
          <!-- Recherche -->
          <div class="md:col-span-2">
            <label class="block text-sm font-medium text-dark-300 mb-2">
              Rechercher
            </label>
            <input
              v-model="searchQuery"
              type="text"
              placeholder="Rechercher par titre, contenu..."
              class="input w-full"
            />
          </div>

          <!-- Filtre par statut -->
          <div>
            <label class="block text-sm font-medium text-dark-300 mb-2">
              Statut
            </label>
            <select v-model="statusFilter" class="input w-full">
              <option value="">Tous les statuts</option>
              <option value="draft">Brouillon</option>
              <option value="published">Publié</option>
              <option value="archived">Archivé</option>
            </select>
          </div>

          <!-- Filtre par catégorie -->
          <div>
            <label class="block text-sm font-medium text-dark-300 mb-2">
              Catégorie
            </label>
            <select v-model="categoryFilter" class="input w-full">
              <option value="">Toutes les catégories</option>
              <option
                v-for="category in categories"
                :key="category.id"
                :value="category.id"
              >
                {{ category.name }}
              </option>
            </select>
          </div>
        </div>
      </div>

      <!-- Liste des articles -->
      <div class="card">
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-dark-700">
            <thead class="bg-dark-800">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-dark-300 uppercase tracking-wider">
                  Article
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-dark-300 uppercase tracking-wider">
                  Catégorie
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-dark-300 uppercase tracking-wider">
                  Statut
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-dark-300 uppercase tracking-wider">
                  Date
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-dark-300 uppercase tracking-wider">
                  Actions
                </th>
              </tr>
            </thead>
            <tbody class="bg-dark-900 divide-y divide-dark-700">
              <tr
                v-for="article in filteredArticles"
                :key="article.id"
                class="hover:bg-dark-800 transition-colors"
              >
                <td class="px-6 py-4 whitespace-nowrap">
                  <div>
                    <div class="text-sm font-medium text-white">
                      {{ article.title }}
                    </div>
                    <div class="text-sm text-dark-400">
                      {{ article.excerpt?.substring(0, 80) }}...
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span
                    v-if="article.category"
                    class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium"
                    :style="{ backgroundColor: article.category.color + '20', color: article.category.color }"
                  >
                    {{ article.category.name }}
                  </span>
                  <span v-else class="text-dark-400 text-sm">-</span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span
                    :class="[
                      'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                      getStatusClass(article.status)
                    ]"
                  >
                    {{ getStatusLabel(article.status) }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-dark-300">
                  {{ formatDate(article.updatedAt) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                  <div class="flex space-x-2">
                    <NuxtLink
                      :to="`/admin/articles/${article.id}`"
                      class="text-accent-400 hover:text-accent-300 transition-colors"
                    >
                      Éditer
                    </NuxtLink>
                    <button
                      @click="toggleStatus(article)"
                      :class="[
                        'transition-colors',
                        article.status === 'published' 
                          ? 'text-yellow-400 hover:text-yellow-300' 
                          : 'text-green-400 hover:text-green-300'
                      ]"
                    >
                      {{ article.status === 'published' ? 'Dépublier' : 'Publier' }}
                    </button>
                    <button
                      @click="deleteArticle(article.id)"
                      class="text-red-400 hover:text-red-300 transition-colors"
                    >
                      Supprimer
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <!-- Message si aucun article -->
        <div v-if="filteredArticles.length === 0" class="text-center py-12">
          <svg class="mx-auto h-12 w-12 text-dark-600 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
          </svg>
          <h3 class="text-lg font-medium text-dark-400 mb-2">
            Aucun article trouvé
          </h3>
          <p class="text-dark-500 mb-4">
            {{ searchQuery || statusFilter || categoryFilter ? 'Essayez de modifier vos critères de recherche.' : 'Commencez par créer votre premier article.' }}
          </p>
          <NuxtLink
            v-if="!searchQuery && !statusFilter && !categoryFilter"
            to="/admin/articles/new"
            class="btn-primary"
          >
            Créer un article
          </NuxtLink>
        </div>
      </div>

      <!-- Pagination -->
      <div v-if="totalPages > 1" class="mt-6 flex items-center justify-between">
        <div class="text-sm text-dark-400">
          Affichage de {{ startIndex + 1 }} à {{ endIndex }} sur {{ totalArticles }} articles
        </div>
        <div class="flex space-x-2">
          <button
            @click="currentPage--"
            :disabled="currentPage === 1"
            class="btn-outline px-3 py-2 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Précédent
          </button>
          <span class="px-3 py-2 text-dark-300">
            Page {{ currentPage }} sur {{ totalPages }}
          </span>
          <button
            @click="currentPage++"
            :disabled="currentPage === totalPages"
            class="btn-outline px-3 py-2 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Suivant
          </button>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup>
// Configuration SEO
useHead({
  title: 'Gestion des articles — Administration — Issa Kouyate',
  meta: [
    { name: 'robots', content: 'noindex, nofollow' }
  ]
})

// Client Supabase
const client = useSupabaseClient()
const user = useSupabaseUser()

// Redirection si non connecté
watchEffect(() => {
  if (!user.value) {
    navigateTo('/admin/login')
  }
})

// État local
const articles = ref([])
const categories = ref([])
const searchQuery = ref('')
const statusFilter = ref('')
const categoryFilter = ref('')
const currentPage = ref(1)
const itemsPerPage = 10

// Données calculées
const filteredArticles = computed(() => {
  let filtered = articles.value

  // Filtre par recherche
  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase()
    filtered = filtered.filter(article => 
      article.title.toLowerCase().includes(query) ||
      (article.excerpt && article.excerpt.toLowerCase().includes(query))
    )
  }

  // Filtre par statut
  if (statusFilter.value) {
    filtered = filtered.filter(article => article.status === statusFilter.value)
  }

  // Filtre par catégorie
  if (categoryFilter.value) {
    filtered = filtered.filter(article => article.category_id === categoryFilter.value)
  }

  return filtered
})

const totalArticles = computed(() => filteredArticles.value.length)
const totalPages = computed(() => Math.ceil(totalArticles.value / itemsPerPage))
const startIndex = computed(() => (currentPage.value - 1) * itemsPerPage)
const endIndex = computed(() => Math.min(startIndex.value + itemsPerPage, totalArticles.value))

// Déconnexion
const handleLogout = async () => {
  try {
    await client.auth.signOut()
    navigateTo('/admin/login')
  } catch (error) {
    console.error('Erreur de déconnexion:', error)
  }
}

// Chargement des données
onMounted(async () => {
  await loadCategories()
  await loadArticles()
})

// Chargement des catégories
const loadCategories = async () => {
  try {
    const { data, error } = await client
      .from('categories')
      .select('*')
      .order('name')

    if (error) throw error
    categories.value = data || []
  } catch (error) {
    console.error('Erreur chargement catégories:', error)
  }
}

// Chargement des articles
const loadArticles = async () => {
  try {
    const { data, error } = await client
      .from('articles')
      .select(`
        *,
        category:categories(*)
      `)
      .order('updated_at', { ascending: false })

    if (error) throw error
    articles.value = data || []
  } catch (error) {
    console.error('Erreur chargement articles:', error)
    // Fallback avec données mockées
    articles.value = [
      {
        id: '1',
        title: 'Créer votre premier workflow n8n en 10 minutes',
        excerpt: 'Guide étape par étape pour créer votre premier workflow d\'automatisation avec n8n.',
        status: 'published',
        category: { name: 'Workflows n8n', color: '#10B981' },
        updatedAt: '2024-01-15T10:30:00Z'
      },
      {
        id: '2',
        title: 'Intégrer ChatGPT dans vos applications',
        excerpt: 'Découvrez comment intégrer l\'intelligence artificielle de ChatGPT dans vos applications.',
        status: 'draft',
        category: { name: 'IA appliquée', color: '#8B5CF6' },
        updatedAt: '2024-01-14T15:45:00Z'
      }
    ]
  }
}

// Changement de statut
const toggleStatus = async (article) => {
  try {
    const newStatus = article.status === 'published' ? 'draft' : 'published'
    const { error } = await client
      .from('articles')
      .update({ 
        status: newStatus,
        published_at: newStatus === 'published' ? new Date().toISOString() : null
      })
      .eq('id', article.id)

    if (error) throw error
    
    // Mise à jour locale
    article.status = newStatus
    if (newStatus === 'published') {
      article.published_at = new Date().toISOString()
    }
  } catch (error) {
    console.error('Erreur changement statut:', error)
  }
}

// Suppression d'article
const deleteArticle = async (articleId) => {
  if (!confirm('Êtes-vous sûr de vouloir supprimer cet article ?')) return

  try {
    const { error } = await client
      .from('articles')
      .delete()
      .eq('id', articleId)

    if (error) throw error
    
    // Mise à jour locale
    articles.value = articles.value.filter(a => a.id !== articleId)
  } catch (error) {
    console.error('Erreur suppression article:', error)
  }
}

// Utilitaires
const getStatusLabel = (status) => {
  const labels = {
    draft: 'Brouillon',
    published: 'Publié',
    archived: 'Archivé'
  }
  return labels[status] || status
}

const getStatusClass = (status) => {
  const classes = {
    draft: 'bg-yellow-900 text-yellow-200',
    published: 'bg-green-900 text-green-200',
    archived: 'bg-gray-900 text-gray-200'
  }
  return classes[status] || 'bg-dark-700 text-dark-300'
}

const formatDate = (dateString) => {
  const date = new Date(dateString)
  return date.toLocaleDateString('fr-FR', { 
    day: 'numeric', 
    month: 'short', 
    year: 'numeric'
  })
}

// Surveillance des filtres pour reset de la pagination
watch([searchQuery, statusFilter, categoryFilter], () => {
  currentPage.value = 1
})
</script>
