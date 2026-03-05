<template>
  <div v-if="article" class="min-h-screen bg-dark-950">
    <!-- Header de l'article -->
    <section class="bg-dark-900 py-16">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <!-- Breadcrumb -->
        <nav class="mb-6">
          <ol class="flex items-center space-x-2 text-sm text-dark-400">
            <li>
              <NuxtLink to="/" class="hover:text-accent-400 transition-colors">
                Accueil
              </NuxtLink>
            </li>
            <li class="flex items-center">
              <svg class="w-4 h-4 mx-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
              </svg>
              <NuxtLink to="/blog" class="hover:text-accent-400 transition-colors">
                Blog
              </NuxtLink>
            </li>
            <li class="flex items-center">
              <svg class="w-4 h-4 mx-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
              </svg>
              <span class="text-dark-300">{{ article.title }}</span>
            </li>
          </ol>
        </nav>

        <!-- Métadonnées -->
        <div class="mb-8">
          <div class="flex flex-wrap items-center gap-3 mb-4">
            <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-accent-600 text-white">
              {{ article.categoryName }}
            </span>
            <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-dark-700 text-dark-300">
              <svg class="w-3 h-3 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
              {{ article.readingTime }} min
            </span>
            <time :datetime="article.publishedAt" class="text-sm text-dark-400">
              {{ formatDate(article.publishedAt) }}
            </time>
          </div>

          <!-- Tags -->
          <div v-if="article.tags && article.tags.length > 0" class="flex flex-wrap gap-2">
            <span
              v-for="tag in article.tags"
              :key="tag"
              class="inline-flex items-center px-2 py-1 rounded-md text-xs font-medium bg-dark-700 text-dark-300"
            >
              {{ tag }}
            </span>
          </div>
        </div>

        <!-- Titre et extrait -->
        <h1 class="text-4xl md:text-5xl font-bold text-white mb-6 leading-tight">
          {{ article.title }}
        </h1>
        <p class="text-xl text-dark-300 leading-relaxed">
          {{ article.excerpt }}
        </p>
      </div>
    </section>

    <!-- Contenu principal -->
    <section class="py-16">
      <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-1 lg:grid-cols-4 gap-12">
          <!-- Contenu de l'article -->
          <div class="lg:col-span-3">
            <!-- Image de couverture -->
            <div v-if="article.coverUrl" class="mb-8">
              <img
                :src="article.coverUrl"
                :alt="article.title"
                class="w-full h-64 md:h-80 object-cover rounded-xl"
              />
            </div>

            <!-- Contenu selon le type -->
            <div v-if="article.type === 'tutorial'" class="prose prose-lg prose-invert max-w-none">
              <!-- Template Tutoriel rapide -->
              <div class="mb-8">
                <h2 class="text-2xl font-bold text-white mb-4">Introduction</h2>
                <p class="text-dark-300 leading-relaxed">
                  {{ article.intro || 'Guide étape par étape pour accomplir cette tâche rapidement et efficacement.' }}
                </p>
              </div>

              <!-- Étapes -->
              <div v-if="article.steps && article.steps.length > 0" class="mb-8">
                <h2 class="text-2xl font-bold text-white mb-6">Étapes</h2>
                <div class="space-y-6">
                  <div
                    v-for="(step, index) in article.steps"
                    :key="index"
                    class="card"
                  >
                    <div class="flex items-start">
                      <div class="w-8 h-8 bg-accent-600 rounded-full flex items-center justify-center text-white font-bold text-sm mr-4 flex-shrink-0">
                        {{ index + 1 }}
                      </div>
                      <div>
                        <h3 class="text-lg font-semibold text-white mb-2">
                          {{ step.title }}
                        </h3>
                        <p class="text-dark-300 leading-relaxed">
                          {{ step.description }}
                        </p>
                        <div v-if="step.code" class="mt-4">
                          <pre class="bg-dark-800 rounded-lg p-4 overflow-x-auto"><code class="text-dark-100">{{ step.code }}</code></pre>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Vidéo -->
              <div v-if="article.videoUrl" class="mb-8">
                <h2 class="text-2xl font-bold text-white mb-4">Démonstration vidéo</h2>
                <div class="aspect-video bg-dark-800 rounded-lg flex items-center justify-center">
                  <a
                    :href="article.videoUrl"
                    target="_blank"
                    rel="noopener noreferrer"
                    class="inline-flex items-center px-6 py-3 bg-accent-600 text-white rounded-lg hover:bg-accent-700 transition-colors"
                  >
                    <svg class="w-5 h-5 mr-2" fill="currentColor" viewBox="0 0 24 24">
                      <path d="M8 5v14l11-7z"/>
                    </svg>
                    Regarder la vidéo
                  </a>
                </div>
              </div>

              <!-- Résumé/Checklist -->
              <div class="mb-8">
                <h2 class="text-2xl font-bold text-white mb-4">Résumé & Checklist</h2>
                <div class="bg-dark-800 rounded-lg p-6">
                  <ul class="space-y-2">
                    <li
                      v-for="(item, index) in article.checklist"
                      :key="index"
                      class="flex items-center text-dark-300"
                    >
                      <svg class="w-5 h-5 mr-3 text-accent-400" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                      </svg>
                      {{ item }}
                    </li>
                  </ul>
                </div>
              </div>
            </div>

            <!-- Template Article long -->
            <div v-else class="prose prose-lg prose-invert max-w-none">
              <!-- Introduction -->
              <div class="mb-8">
                <h2 class="text-2xl font-bold text-white mb-4">Introduction</h2>
                <p class="text-dark-300 leading-relaxed">
                  {{ article.intro || 'Découvrez comment résoudre ce problème et obtenir des résultats concrets.' }}
                </p>
              </div>

              <!-- Pré-requis -->
              <div v-if="article.prerequisites && article.prerequisites.length > 0" class="mb-8">
                <h2 class="text-2xl font-bold text-white mb-4">Pré-requis</h2>
                <ul class="space-y-2">
                  <li
                    v-for="(prereq, index) in article.prerequisites"
                    :key="index"
                    class="flex items-start text-dark-300"
                  >
                    <svg class="w-5 h-5 mr-3 text-accent-400 mt-0.5 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                      <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                    </svg>
                    {{ prereq }}
                  </li>
                </ul>
              </div>

              <!-- Contenu principal -->
              <div v-html="article.content" class="mb-8"></div>

              <!-- FAQ/Pièges -->
              <div v-if="article.faq && article.faq.length > 0" class="mb-8">
                <h2 class="text-2xl font-bold text-white mb-4">FAQ & Pièges courants</h2>
                <div class="space-y-4">
                  <div
                    v-for="(item, index) in article.faq"
                    :key="index"
                    class="card"
                  >
                    <h3 class="text-lg font-semibold text-white mb-2">
                      {{ item.question }}
                    </h3>
                    <p class="text-dark-300 leading-relaxed">
                      {{ item.answer }}
                    </p>
                  </div>
                </div>
              </div>
            </div>

            <!-- CTA de fin -->
            <div class="mt-12 p-8 bg-gradient-to-r from-accent-600 to-accent-700 rounded-2xl text-white text-center">
              <h2 class="text-2xl font-bold mb-4">
                Prêt à automatiser vos workflows ?
              </h2>
              <p class="text-accent-100 mb-6 max-w-2xl mx-auto">
                Suivez-moi sur LinkedIn pour plus de tutoriels et d'actualités sur l'automatisation et l'IA.
              </p>
              <div class="flex flex-col sm:flex-row gap-4 justify-center">
                <a
                  href="#"
                  target="_blank"
                  rel="noopener noreferrer"
                  class="bg-white text-accent-600 hover:bg-accent-50 font-medium py-3 px-8 rounded-lg transition-colors"
                >
                  Suivez-moi sur LinkedIn
                </a>
                <NuxtLink
                  to="/blog"
                  class="border-2 border-white text-white hover:bg-white hover:text-accent-600 font-medium py-3 px-8 rounded-lg transition-all"
                >
                  Lire d'autres articles
                </NuxtLink>
              </div>
            </div>
          </div>

          <!-- Sidebar avec TOC -->
          <div class="lg:col-span-1">
            <div class="sticky top-24">
              <!-- Table des matières -->
              <div class="card mb-6">
                <h3 class="text-lg font-semibold text-white mb-4">Table des matières</h3>
                <nav class="space-y-2">
                  <a
                    v-for="heading in tableOfContents"
                    :key="heading.id"
                    :href="`#${heading.id}`"
                    class="block text-sm text-dark-300 hover:text-accent-400 transition-colors"
                    :class="heading.level === 3 ? 'ml-4' : ''"
                  >
                    {{ heading.text }}
                  </a>
                </nav>
              </div>

              <!-- Partage social -->
              <div class="card">
                <h3 class="text-lg font-semibold text-white mb-4">Partager</h3>
                <div class="flex space-x-3">
                  <a
                    href="#"
                    class="w-10 h-10 bg-blue-600 rounded-lg flex items-center justify-center text-white hover:bg-blue-700 transition-colors"
                  >
                    <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
                      <path d="M24 4.557c-.883.392-1.832.656-2.828.775 1.017-.609 1.798-1.574 2.165-2.724-.951.564-2.005.974-3.127 1.195-.897-.957-2.178-1.555-3.594-1.555-3.179 0-5.515 2.966-4.797 6.045-4.091-.205-7.719-2.165-10.148-5.144-1.29 2.213-.669 5.108 1.523 6.574-.806-.026-1.566-.247-2.229-.616-.054 2.281 1.581 4.415 3.949 4.89-.693.188-1.452.232-2.224.084.626 1.956 2.444 3.379 4.6 3.419-2.07 1.623-4.678 2.348-7.29 2.04 2.179 1.397 4.768 2.212 7.548 2.212 9.142 0 14.307-7.721 13.995-14.646.962-.695 1.797-1.562 2.457-2.549z"/>
                    </svg>
                  </a>
                  <a
                    href="#"
                    class="w-10 h-10 bg-blue-800 rounded-lg flex items-center justify-center text-white hover:bg-blue-900 transition-colors"
                  >
                    <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
                      <path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.047-1.032-3.047-1.032 0-1.26 1.317-1.26 3.047v5.569h-3.555v-11h3.555v1.87c.872-1.024 2.488-1.7 4.1-1.7 3.4 0 4.02 2.33 4.02 5.746v6.084z"/>
                    </svg>
                  </a>
                  <a
                    href="#"
                    class="w-10 h-10 bg-dark-700 rounded-lg flex items-center justify-center text-white hover:bg-dark-600 transition-colors"
                  >
                    <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
                      <path d="M12 0c-6.626 0-12 5.373-12 12 0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 2.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576 4.765-1.589 8.199-6.086 8.199-11.386 0-6.627-5.373-12-12-12z"/>
                    </svg>
                  </a>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Articles liés -->
    <section v-if="relatedArticles && relatedArticles.length > 0" class="py-16 bg-dark-900">
      <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
        <h2 class="text-3xl font-bold text-white mb-12 text-center">
          Articles liés
        </h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
          <ArticleCard
            v-for="relatedArticle in relatedArticles"
            :key="relatedArticle.id"
            :article="relatedArticle"
          />
        </div>
      </div>
    </section>
  </div>

  <!-- Page 404 si article non trouvé -->
  <div v-else class="min-h-screen bg-dark-950 flex items-center justify-center">
    <div class="text-center">
      <h1 class="text-4xl font-bold text-white mb-4">Article non trouvé</h1>
      <p class="text-dark-300 mb-8">
        L'article que vous recherchez n'existe pas ou a été supprimé.
      </p>
      <NuxtLink to="/blog" class="btn-primary">
        Retour au blog
      </NuxtLink>
    </div>
  </div>
</template>

<script setup>
// Récupération du slug depuis l'URL
const route = useRoute()
const slug = route.params.slug

// Configuration SEO dynamique
useHead(() => ({
  title: article.value ? `${article.value.title} — Issa Kouyate` : 'Article non trouvé',
  meta: article.value ? [
    { name: 'description', content: article.value.excerpt },
    { name: 'keywords', content: article.value.tags?.join(', ') || '' }
  ] : []
}))

// Données mockées (à remplacer par Supabase)
const article = ref(null)
const relatedArticles = ref([])

// Simulation de récupération d'article
onMounted(async () => {
  // Simulation d'un délai de chargement
  await new Promise(resolve => setTimeout(resolve, 500))
  
  // Article mocké (à remplacer par appel API Supabase)
  article.value = {
    id: 1,
    title: 'Créer votre premier workflow n8n en 10 minutes',
    excerpt: 'Guide étape par étape pour créer votre premier workflow d\'automatisation avec n8n. Parfait pour débuter.',
    slug: 'creer-premier-workflow-n8n',
    category: 'workflows-n8n',
    categoryName: 'Workflows n8n',
    coverUrl: '/images/workflow-n8n.jpg',
    publishedAt: '2024-01-15',
    readingTime: 8,
    tags: ['n8n', 'workflow', 'débutant'],
    type: 'tutorial', // 'tutorial' ou 'article'
    intro: 'Dans ce tutoriel rapide, vous apprendrez à créer votre premier workflow n8n en moins de 10 minutes.',
    steps: [
      {
        title: 'Installer n8n',
        description: 'Téléchargez et installez n8n sur votre machine locale ou utilisez la version cloud.',
        code: 'npm install n8n -g'
      },
      {
        title: 'Créer un nouveau workflow',
        description: 'Ouvrez n8n et créez un nouveau workflow vide.',
        code: null
      },
      {
        title: 'Ajouter votre premier nœud',
        description: 'Ajoutez un nœud HTTP Request pour déclencher votre workflow.',
        code: null
      }
    ],
    videoUrl: 'https://youtube.com/watch?v=example',
    checklist: [
      'n8n installé et configuré',
      'Workflow créé avec succès',
      'Premier nœud ajouté',
      'Workflow testé et fonctionnel'
    ]
  }

  // Articles liés mockés
  relatedArticles.value = [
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
    }
  ]
})

// Table des matières générée automatiquement
const tableOfContents = computed(() => {
  if (!article.value) return []
  
  const headings = []
  
  if (article.value.type === 'tutorial') {
    if (article.value.intro) headings.push({ id: 'intro', text: 'Introduction', level: 2 })
    if (article.value.steps) headings.push({ id: 'steps', text: 'Étapes', level: 2 })
    if (article.value.videoUrl) headings.push({ id: 'video', text: 'Démonstration vidéo', level: 2 })
    headings.push({ id: 'summary', text: 'Résumé & Checklist', level: 2 })
  } else {
    if (article.value.intro) headings.push({ id: 'intro', text: 'Introduction', level: 2 })
    if (article.value.prerequisites) headings.push({ id: 'prerequisites', text: 'Pré-requis', level: 2 })
    headings.push({ id: 'content', text: 'Contenu principal', level: 2 })
    if (article.value.faq) headings.push({ id: 'faq', text: 'FAQ & Pièges courants', level: 2 })
  }
  
  return headings
})

// Formatage de la date
const formatDate = (dateString) => {
  const date = new Date(dateString)
  return date.toLocaleDateString('fr-FR', { 
    year: 'numeric', 
    month: 'long', 
    day: 'numeric' 
  })
}
</script>
