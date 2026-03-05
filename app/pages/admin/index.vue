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
            class="border-b-2 border-accent-500 text-accent-400 py-4 px-1 text-sm font-medium"
          >
            Tableau de bord
          </NuxtLink>
          <NuxtLink
            to="/admin/articles"
            class="border-b-2 border-transparent text-dark-300 hover:text-white hover:border-dark-600 py-4 px-1 text-sm font-medium transition-colors"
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
      <!-- Titre de la page -->
      <div class="mb-8">
        <h2 class="text-3xl font-bold text-white mb-2">
          Tableau de bord
        </h2>
        <p class="text-dark-300">
          Bienvenue dans votre espace d'administration
        </p>
      </div>

      <!-- Statistiques rapides -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
        <div class="card">
          <div class="flex items-center">
            <div class="w-12 h-12 bg-blue-600 rounded-lg flex items-center justify-center">
              <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-dark-400">Total Articles</p>
              <p class="text-2xl font-semibold text-white">{{ stats.totalArticles }}</p>
            </div>
          </div>
        </div>

        <div class="card">
          <div class="flex items-center">
            <div class="w-12 h-12 bg-green-600 rounded-lg flex items-center justify-center">
              <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-dark-400">Articles Publiés</p>
              <p class="text-2xl font-semibold text-white">{{ stats.publishedArticles }}</p>
            </div>
          </div>
        </div>

        <div class="card">
          <div class="flex items-center">
            <div class="w-12 h-12 bg-yellow-600 rounded-lg flex items-center justify-center">
              <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-dark-400">Brouillons</p>
              <p class="text-2xl font-semibold text-white">{{ stats.draftArticles }}</p>
            </div>
          </div>
        </div>

        <div class="card">
          <div class="flex items-center">
            <div class="w-12 h-12 bg-purple-600 rounded-lg flex items-center justify-center">
              <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-dark-400">Vues Total</p>
              <p class="text-2xl font-semibold text-white">{{ stats.totalViews }}</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Actions rapides -->
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
        <div class="card">
          <h3 class="text-lg font-semibold text-white mb-4">Actions rapides</h3>
          <div class="space-y-3">
            <NuxtLink
              to="/admin/articles/new"
              class="btn-primary w-full justify-center"
            >
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
              </svg>
              Nouvel article
            </NuxtLink>
            <NuxtLink
              to="/admin/glossaire/new"
              class="btn-outline w-full justify-center"
            >
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
              </svg>
              Nouveau terme
            </NuxtLink>
          </div>
        </div>

        <div class="card">
          <h3 class="text-lg font-semibold text-white mb-4">Derniers articles</h3>
          <div v-if="recentArticles.length > 0" class="space-y-3">
            <div
              v-for="article in recentArticles"
              :key="article.id"
              class="flex items-center justify-between p-3 bg-dark-800 rounded-lg"
            >
              <div>
                <h4 class="text-white font-medium">{{ article.title }}</h4>
                <p class="text-sm text-dark-400">{{ formatDate(article.updatedAt) }}</p>
              </div>
              <NuxtLink
                :to="`/admin/articles/${article.id}`"
                class="text-accent-400 hover:text-accent-300 text-sm font-medium"
              >
                Éditer
              </NuxtLink>
            </div>
          </div>
          <div v-else class="text-center py-8 text-dark-400">
            <p>Aucun article pour le moment</p>
          </div>
        </div>
      </div>

      <!-- Liens utiles -->
      <div class="card">
        <h3 class="text-lg font-semibold text-white mb-4">Liens utiles</h3>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
          <a
            href="https://supabase.com/docs"
            target="_blank"
            rel="noopener noreferrer"
            class="flex items-center p-3 bg-dark-800 rounded-lg hover:bg-dark-700 transition-colors"
          >
            <svg class="w-5 h-5 text-blue-400 mr-3" fill="currentColor" viewBox="0 0 24 24">
              <path d="M12 0c-6.626 0-12 5.373-12 12 0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 2.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576 4.765-1.589 8.199-6.086 8.199-11.386 0-6.627-5.373-12-12-12z"/>
            </svg>
            <span class="text-dark-300">Documentation Supabase</span>
          </a>
          
          <a
            href="https://nuxt.com/docs"
            target="_blank"
            rel="noopener noreferrer"
            class="flex items-center p-3 bg-dark-800 rounded-lg hover:bg-dark-700 transition-colors"
          >
            <svg class="w-5 h-5 text-green-400 mr-3" fill="currentColor" viewBox="0 0 24 24">
              <path d="M12 0c-6.626 0-12 5.373-12 12 0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 2.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576 4.765-1.589 8.199-6.086 8.199-11.386 0-6.627-5.373-12-12-12z"/>
            </svg>
            <span class="text-dark-300">Documentation Nuxt</span>
          </a>
          
          <a
            href="https://tailwindcss.com/docs"
            target="_blank"
            rel="noopener noreferrer"
            class="flex items-center p-3 bg-dark-800 rounded-lg hover:bg-dark-700 transition-colors"
          >
            <svg class="w-5 h-5 text-cyan-400 mr-3" fill="currentColor" viewBox="0 0 24 24">
              <path d="M12 0c-6.626 0-12 5.373-12 12 0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 2.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576 4.765-1.589 8.199-6.086 8.199-11.386 0-6.627-5.373-12-12-12z"/>
            </svg>
            <span class="text-dark-300">Documentation Tailwind</span>
          </a>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup>
// Configuration SEO
useHead({
  title: 'Administration — Issa Kouyate',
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
const stats = ref({
  totalArticles: 0,
  publishedArticles: 0,
  draftArticles: 0,
  totalViews: 0
})

const recentArticles = ref([])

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
  // Simulation des données (à remplacer par Supabase)
  stats.value = {
    totalArticles: 12,
    publishedArticles: 8,
    draftArticles: 4,
    totalViews: 1247
  }

  recentArticles.value = [
    {
      id: 1,
      title: 'Créer votre premier workflow n8n en 10 minutes',
      updatedAt: '2024-01-15T10:30:00Z'
    },
    {
      id: 2,
      title: 'Intégrer ChatGPT dans vos applications',
      updatedAt: '2024-01-14T15:45:00Z'
    },
    {
      id: 3,
      title: 'Automatiser la gestion des leads',
      updatedAt: '2024-01-13T09:20:00Z'
    }
  ]
})

// Formatage de la date
const formatDate = (dateString) => {
  const date = new Date(dateString)
  return date.toLocaleDateString('fr-FR', { 
    day: 'numeric', 
    month: 'short', 
    hour: '2-digit',
    minute: '2-digit'
  })
}
</script>
