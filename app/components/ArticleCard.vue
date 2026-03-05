<template>
  <article class="card group hover:border-accent-500 transition-all duration-300 transform hover:-translate-y-1">
    <!-- Image de couverture -->
    <div class="relative mb-6 overflow-hidden rounded-lg">
      <img
        :src="article.coverUrl || '/images/placeholder.jpg'"
        :alt="article.title"
        class="w-full h-48 object-cover group-hover:scale-105 transition-transform duration-300"
      />
      <!-- Badge catégorie -->
      <div class="absolute top-3 left-3">
        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-accent-600 text-white">
          {{ article.categoryName }}
        </span>
      </div>
      <!-- Temps de lecture -->
      <div class="absolute top-3 right-3">
        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-dark-800 text-dark-300">
          <svg class="w-3 h-3 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          {{ article.readingTime }} min
        </span>
      </div>
    </div>

    <!-- Contenu -->
    <div class="flex-1">
      <!-- Tags -->
      <div class="flex flex-wrap gap-2 mb-3">
        <span
          v-for="tag in article.tags.slice(0, 3)"
          :key="tag"
          class="inline-flex items-center px-2 py-1 rounded-md text-xs font-medium bg-dark-700 text-dark-300"
        >
          {{ tag }}
        </span>
        <span v-if="article.tags.length > 3" class="text-xs text-dark-500">
          +{{ article.tags.length - 3 }}
        </span>
      </div>

      <!-- Titre -->
      <h3 class="text-xl font-bold text-white mb-3 group-hover:text-accent-400 transition-colors line-clamp-2">
        {{ article.title }}
      </h3>

      <!-- Extrait -->
      <p class="text-dark-300 mb-4 line-clamp-3">
        {{ article.excerpt }}
      </p>

      <!-- Métadonnées -->
      <div class="flex items-center justify-between text-sm text-dark-400">
        <time :datetime="article.publishedAt">
          {{ formatDate(article.publishedAt) }}
        </time>
        
        <!-- Bouton lire plus -->
        <NuxtLink
          :to="`/blog/${article.slug}`"
          class="inline-flex items-center text-accent-500 hover:text-accent-400 font-medium transition-colors group-hover:translate-x-1"
        >
          Lire plus
          <svg class="w-4 h-4 ml-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
          </svg>
        </NuxtLink>
      </div>
    </div>
  </article>
</template>

<script setup>
// Props
interface Article {
  id: number
  title: string
  excerpt: string
  slug: string
  category: string
  categoryName: string
  coverUrl?: string
  publishedAt: string
  readingTime: number
  tags: string[]
}

interface Props {
  article: Article
}

const props = defineProps<Props>()

// Formatage de la date
const formatDate = (dateString: string) => {
  const date = new Date(dateString)
  const now = new Date()
  const diffTime = Math.abs(now.getTime() - date.getTime())
  const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24))
  
  if (diffDays === 1) {
    return 'Hier'
  } else if (diffDays < 7) {
    return `Il y a ${diffDays} jours`
  } else if (diffDays < 30) {
    const weeks = Math.floor(diffDays / 7)
    return `Il y a ${weeks} semaine${weeks > 1 ? 's' : ''}`
  } else if (diffDays < 365) {
    const months = Math.floor(diffDays / 30)
    return `Il y a ${months} mois`
  } else {
    return date.toLocaleDateString('fr-FR', { 
      year: 'numeric', 
      month: 'long', 
      day: 'numeric' 
    })
  }
}
</script>

<style scoped>
.line-clamp-2 {
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.line-clamp-3 {
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
</style>
