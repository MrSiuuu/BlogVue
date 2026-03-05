<template>
  <div class="min-h-screen bg-dark-950 text-dark-100">
    <!-- Navigation -->
    <nav class="bg-dark-900 border-b border-dark-800 sticky top-0 z-50">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center h-16">
          <!-- Logo -->
          <div class="flex items-center">
            <NuxtLink to="/" class="text-xl font-bold text-white hover:text-accent-400 transition-colors">
              Issa Kouyate
            </NuxtLink>
            <span class="ml-2 text-sm text-dark-400 hidden sm:block">
              — Automation & IA appliquée
            </span>
          </div>
          
          <!-- Navigation desktop -->
          <div class="hidden md:block">
            <div class="ml-10 flex items-baseline space-x-4">
              <NuxtLink 
                v-for="item in navigationItems" 
                :key="item.path"
                :to="item.path"
                class="text-dark-300 hover:text-white px-3 py-2 rounded-md text-sm font-medium transition-colors"
                active-class="text-accent-400"
              >
                {{ item.name }}
              </NuxtLink>
            </div>
          </div>
          
          <!-- Bouton mobile -->
          <div class="md:hidden">
            <button 
              @click="mobileMenuOpen = !mobileMenuOpen"
              class="text-dark-300 hover:text-white p-2"
            >
              <svg class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                <path v-if="!mobileMenuOpen" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
                <path v-else stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>
        </div>
      </div>
      
      <!-- Menu mobile -->
      <div v-if="mobileMenuOpen" class="md:hidden bg-dark-800 border-t border-dark-700">
        <div class="px-2 pt-2 pb-3 space-y-1">
          <NuxtLink 
            v-for="item in navigationItems" 
            :key="item.path"
            :to="item.path"
            @click="mobileMenuOpen = false"
            class="text-dark-300 hover:text-white block px-3 py-2 rounded-md text-base font-medium transition-colors"
            active-class="text-accent-400 bg-dark-700"
          >
            {{ item.name }}
          </NuxtLink>
        </div>
      </div>
    </nav>

    <!-- Contenu principal -->
    <main class="flex-1">
      <slot />
    </main>

    <!-- Footer -->
    <footer class="bg-dark-900 border-t border-dark-800 mt-20">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-8">
          <!-- Logo et description -->
          <div class="col-span-1 md:col-span-2">
            <h3 class="text-lg font-bold text-white mb-4">
              Issa Kouyate
            </h3>
            <p class="text-dark-400 mb-4 max-w-md">
              Construire des workflows intelligents avec n8n & l'IA. 
              Guides pratiques, tutoriels et démonstrations pour automatiser vos process.
            </p>
            <div class="flex space-x-4">
              <a href="#" class="text-dark-400 hover:text-accent-400 transition-colors">
                <span class="sr-only">LinkedIn</span>
                <svg class="h-6 w-6" fill="currentColor" viewBox="0 0 24 24">
                  <path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.047-1.032-3.047-1.032 0-1.26 1.317-1.26 3.047v5.569h-3.555v-11h3.555v1.87c.872-1.024 2.488-1.7 4.1-1.7 3.4 0 4.02 2.33 4.02 5.746v6.084z"/>
                </svg>
              </a>
              <a href="#" class="text-dark-400 hover:text-accent-400 transition-colors">
                <span class="sr-only">GitHub</span>
                <svg class="h-6 w-6" fill="currentColor" viewBox="0 0 24 24">
                  <path d="M12 0c-6.626 0-12 5.373-12 12 0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 2.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576 4.765-1.589 8.199-6.086 8.199-11.386 0-6.627-5.373-12-12-12z"/>
                </svg>
              </a>
            </div>
          </div>
          
          <!-- Liens rapides -->
          <div>
            <h4 class="text-sm font-semibold text-white uppercase tracking-wider mb-4">
              Navigation
            </h4>
            <ul class="space-y-2">
              <li>
                <NuxtLink to="/blog" class="text-dark-400 hover:text-accent-400 transition-colors">
                  Blog
                </NuxtLink>
              </li>
              <li>
                <NuxtLink to="/about" class="text-dark-400 hover:text-accent-400 transition-colors">
                  À propos
                </NuxtLink>
              </li>
              <li>
                <NuxtLink to="/contact" class="text-dark-400 hover:text-accent-400 transition-colors">
                  Contact
                </NuxtLink>
              </li>
            </ul>
          </div>
          
          <!-- Ressources -->
          <div>
            <h4 class="text-sm font-semibold text-white uppercase tracking-wider mb-4">
              Ressources
            </h4>
            <ul class="space-y-2">
              <li>
                <NuxtLink to="/outils" class="text-dark-400 hover:text-accent-400 transition-colors">
                  Outils
                </NuxtLink>
              </li>
              <li>
                <NuxtLink to="/glossaire" class="text-dark-400 hover:text-accent-400 transition-colors">
                  Glossaire
                </NuxtLink>
              </li>
              <li>
                <NuxtLink to="/partenaires" class="text-dark-400 hover:text-accent-400 transition-colors">
                  Partenaires
                </NuxtLink>
              </li>
            </ul>
          </div>
        </div>
        
        <div class="mt-8 pt-8 border-t border-dark-700">
          <p class="text-center text-dark-400 text-sm">
            © {{ new Date().getFullYear() }} Issa Kouyate. Tous droits réservés.
          </p>
        </div>
      </div>
    </footer>
  </div>
</template>

<script setup>
// État du menu mobile
const mobileMenuOpen = ref(false)

// Items de navigation
const navigationItems = [
  { name: 'Accueil', path: '/' },
  { name: 'Blog', path: '/blog' },
  { name: 'À propos', path: '/about' },
  { name: 'Contact', path: '/contact' },
  { name: 'Outils', path: '/outils' },
  { name: 'Glossaire', path: '/glossaire' },
  { name: 'Partenaires', path: '/partenaires' }
]
</script>
