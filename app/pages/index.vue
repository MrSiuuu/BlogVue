<template>
  <div>
    <!-- Hero Section -->
    <section class="relative bg-gradient-to-br from-dark-900 to-dark-950 py-20 lg:py-32">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h1 class="text-4xl md:text-6xl font-bold text-white mb-6 leading-tight">
          Construire des workflows intelligents avec 
          <span class="text-accent-400">n8n & l'IA</span>
        </h1>
        <p class="text-xl md:text-2xl text-dark-300 mb-10 max-w-4xl mx-auto leading-relaxed">
          Guides pratiques, tutoriels et démonstrations pour automatiser vos process et intégrer l'intelligence artificielle.
        </p>
        <div class="flex flex-col sm:flex-row gap-4 justify-center">
          <NuxtLink to="/blog" class="btn-primary">
            Lire le Blog
          </NuxtLink>
          <a href="#" class="btn-outline">
            Suivez-moi sur LinkedIn
          </a>
        </div>
      </div>
    </section>

    <!-- Catégories Section -->
    <section class="py-20 bg-dark-900">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center mb-16">
          <h2 class="text-3xl md:text-4xl font-bold text-white mb-4">
            Explorez nos contenus
          </h2>
          <p class="text-xl text-dark-300 max-w-2xl mx-auto">
            Découvrez nos articles organisés par thématiques pour vous accompagner dans vos projets d'automatisation.
          </p>
        </div>
        
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
          <NuxtLink 
            v-for="category in categories" 
            :key="category.slug"
            :to="`/blog?category=${category.slug}`"
            class="card group hover:border-accent-500 transition-all duration-300 transform hover:-translate-y-1"
          >
            <div class="text-center">
              <div class="w-16 h-16 bg-accent-600 rounded-full flex items-center justify-center mx-auto mb-4 group-hover:bg-accent-500 transition-colors">
                <component :is="category.icon" class="w-8 h-8 text-white" />
              </div>
              <h3 class="text-xl font-semibold text-white mb-2">
                {{ category.name }}
              </h3>
              <p class="text-dark-400">
                {{ category.description }}
              </p>
            </div>
          </NuxtLink>
        </div>
      </div>
    </section>

    <!-- À propos teaser -->
    <section class="py-20 bg-dark-950">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-12 items-center">
          <div>
            <h2 class="text-3xl md:text-4xl font-bold text-white mb-6">
              Qui suis-je ?
            </h2>
            <p class="text-lg text-dark-300 mb-6 leading-relaxed">
              Je suis Issa Kouyate, passionné d'automatisation et d'intelligence artificielle. 
              Mon objectif est de démocratiser l'utilisation de ces technologies pour les entreprises 
              et les développeurs.
            </p>
            <p class="text-lg text-dark-300 mb-8 leading-relaxed">
              Spécialisé dans n8n, les agents IA et les chatbots, je partage mon expertise 
              à travers des tutoriels pratiques et des études de cas concrets.
            </p>
            <NuxtLink to="/about" class="btn-primary">
              En savoir plus
            </NuxtLink>
          </div>
          
          <div class="relative">
            <div class="bg-gradient-to-br from-accent-600 to-accent-700 rounded-2xl p-8 text-white">
              <h3 class="text-2xl font-bold mb-4">Expertise</h3>
              <ul class="space-y-3">
                <li class="flex items-center">
                  <svg class="w-5 h-5 mr-3 text-accent-200" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                  </svg>
                  Workflows n8n avancés
                </li>
                <li class="flex items-center">
                  <svg class="w-5 h-5 mr-3 text-accent-200" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                  </svg>
                  Agents IA et chatbots
                </li>
                <li class="flex items-center">
                  <svg class="w-5 h-5 mr-3 text-accent-200" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                  </svg>
                  Intégrations CRM
                </li>
                <li class="flex items-center">
                  <svg class="w-5 h-5 mr-3 text-accent-200" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                  </svg>
                  Automatisation des process
                </li>
              </ul>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- CTA Section -->
    <section class="py-20 bg-accent-600">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h2 class="text-3xl md:text-4xl font-bold text-white mb-6">
          Prêt à automatiser vos workflows ?
        </h2>
        <p class="text-xl text-accent-100 mb-8 max-w-2xl mx-auto">
          Commencez par explorer nos tutoriels et guides pratiques pour transformer vos processus métier.
        </p>
        <div class="flex flex-col sm:flex-row gap-4 justify-center">
          <NuxtLink to="/blog" class="bg-white text-accent-600 hover:bg-accent-50 font-medium py-3 px-8 rounded-lg transition-colors">
            Découvrir nos articles
          </NuxtLink>
          <a href="#" class="border-2 border-white text-white hover:bg-white hover:text-accent-600 font-medium py-3 px-8 rounded-lg transition-all">
            Me contacter
          </a>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
// Configuration SEO
useHead({
  title: 'Issa Kouyate — Automation & IA appliquée',
  meta: [
    { name: 'description', content: 'Construire des workflows intelligents avec n8n & l\'IA. Guides pratiques, tutoriels et démonstrations pour automatiser vos process.' },
    { name: 'keywords', content: 'n8n, automation, IA, intelligence artificielle, workflows, chatbots, agents IA' }
  ]
})

// Catégories du blog
const categories = [
  {
    name: 'Workflows n8n',
    slug: 'workflows-n8n',
    description: 'Tutoriels et guides pour créer des workflows automatisés avec n8n',
    icon: 'IconWorkflow'
  },
  {
    name: 'IA appliquée',
    slug: 'ia-appliquee',
    description: 'Intégration de l\'intelligence artificielle dans vos applications',
    icon: 'IconAI'
  },
  {
    name: 'Études de cas',
    slug: 'etudes-de-cas',
    description: 'Exemples concrets d\'automatisation réussie en entreprise',
    icon: 'IconCase'
  },
  {
    name: 'Benchmarks',
    slug: 'benchmarks',
    description: 'Comparaisons et analyses d\'outils d\'automatisation',
    icon: 'IconBenchmark'
  },
  {
    name: 'Tutoriels rapides',
    slug: 'tutoriels-rapides',
    description: 'Guides étape par étape pour des tâches spécifiques',
    icon: 'IconTutorial'
  },
  {
    name: 'Outils & Ressources',
    slug: 'outils-ressources',
    description: 'Découverte d\'outils et ressources pour l\'automatisation',
    icon: 'IconTools'
  }
]
</script>
