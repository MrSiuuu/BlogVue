<template>
  <div class="min-h-screen bg-dark-950">
    <!-- Header -->
    <section class="bg-dark-900 py-20">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h1 class="text-4xl md:text-6xl font-bold text-white mb-6">
          À propos
        </h1>
        <p class="text-xl md:text-2xl text-dark-300 max-w-4xl mx-auto">
          Découvrez mon parcours, ma mission et ma vision de l'automatisation et de l'IA appliquée.
        </p>
      </div>
    </section>

    <!-- Contenu principal -->
    <section class="py-20">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <!-- Introduction -->
        <div class="mb-16">
          <h2 class="text-3xl font-bold text-white mb-6">
            Qui suis-je ?
          </h2>
          <div class="prose prose-lg prose-invert max-w-none">
            <p class="text-lg text-dark-300 leading-relaxed mb-6">
              Je suis <strong class="text-accent-400">Issa Kouyate</strong>, passionné d'automatisation et d'intelligence artificielle. 
              Mon parcours m'a conduit à explorer les technologies qui transforment la façon dont les entreprises 
              opèrent et interagissent avec leurs clients.
            </p>
            <p class="text-lg text-dark-300 leading-relaxed mb-6">
              Avec un Mastère 1 en informatique et plusieurs années d'expérience dans le développement et l'automatisation, 
              je me spécialise dans la création de workflows intelligents et l'intégration de solutions d'IA 
              dans des contextes business concrets.
            </p>
          </div>
        </div>

        <!-- Mission -->
        <div class="mb-16">
          <h2 class="text-3xl font-bold text-white mb-6">
            Ma mission
          </h2>
          <div class="bg-gradient-to-r from-accent-600 to-accent-700 rounded-2xl p-8 text-white">
            <h3 class="text-2xl font-bold mb-4">
              Démocratiser l'automatisation et l'IA
            </h3>
            <p class="text-lg leading-relaxed mb-6">
              Je crois que l'automatisation et l'intelligence artificielle ne doivent pas être réservées 
              aux grandes entreprises avec des budgets conséquents. Mon objectif est de rendre ces technologies 
              accessibles aux PME, startups et développeurs indépendants.
            </p>
            <p class="text-lg leading-relaxed">
              En partageant mon expertise à travers des tutoriels pratiques, des études de cas et des guides 
              étape par étape, j'aide les organisations à transformer leurs processus et à gagner en efficacité.
            </p>
          </div>
        </div>

        <!-- Expertise -->
        <div class="mb-16">
          <h2 class="text-3xl font-bold text-white mb-6">
            Mes domaines d'expertise
          </h2>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="card">
              <div class="flex items-start">
                <div class="w-12 h-12 bg-accent-600 rounded-lg flex items-center justify-center mr-4 flex-shrink-0">
                  <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10" />
                  </svg>
                </div>
                <div>
                  <h3 class="text-xl font-semibold text-white mb-2">
                    Workflows n8n
                  </h3>
                  <p class="text-dark-300">
                    Création de workflows automatisés complexes avec n8n, intégration d'APIs multiples, 
                    et optimisation des processus métier.
                  </p>
                </div>
              </div>
            </div>

            <div class="card">
              <div class="flex items-start">
                <div class="w-12 h-12 bg-accent-600 rounded-lg flex items-center justify-center mr-4 flex-shrink-0">
                  <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.663 17h4.673M12 3v1m6.364 1.636l-.707.707M21 12h-1M4 12H3m3.343-5.657l-.707-.707m2.828 9.9a5 5 0 117.072 0l-.548.547A3.374 3.374 0 0014 18.469V19a2 2 0 11-4 0v-.531c0-.895-.356-1.754-.988-2.386l-.548-.547z" />
                  </svg>
                </div>
                <div>
                  <h3 class="text-xl font-semibold text-white mb-2">
                    Agents IA & Chatbots
                  </h3>
                  <p class="text-dark-300">
                    Développement d'agents intelligents, chatbots conversationnels et systèmes d'IA 
                    pour l'automatisation des interactions client.
                  </p>
                </div>
              </div>
            </div>

            <div class="card">
              <div class="flex items-start">
                <div class="w-12 h-12 bg-accent-600 rounded-lg flex items-center justify-center mr-4 flex-shrink-0">
                  <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
                  </svg>
                </div>
                <div>
                  <h3 class="text-xl font-semibold text-white mb-2">
                    Intégrations CRM
                  </h3>
                  <p class="text-dark-300">
                    Automatisation des processus de vente et marketing, synchronisation des données, 
                    et optimisation des parcours client.
                  </p>
                </div>
              </div>
            </div>

            <div class="card">
              <div class="flex items-start">
                <div class="w-12 h-12 bg-accent-600 rounded-lg flex items-center justify-center mr-4 flex-shrink-0">
                  <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z" />
                  </svg>
                </div>
                <div>
                  <h3 class="text-xl font-semibold text-white mb-2">
                    Automatisation des process
                  </h3>
                  <p class="text-dark-300">
                    Analyse et optimisation des processus métier, mise en place de workflows automatisés, 
                    et mesure des gains de productivité.
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Vision géographique -->
        <div class="mb-16">
          <h2 class="text-3xl font-bold text-white mb-6">
            Vision géographique
          </h2>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
            <div class="card">
              <h3 class="text-xl font-semibold text-white mb-4">
                🌍 Afrique
              </h3>
              <p class="text-dark-300 leading-relaxed">
                Contribuer au développement technologique du continent africain en partageant 
                les meilleures pratiques d'automatisation et d'IA. Adapter les solutions aux 
                contextes locaux et aux défis spécifiques.
              </p>
            </div>
            <div class="card">
              <h3 class="text-xl font-semibold text-white mb-4">
                🇪🇺 Europe
              </h3>
              <p class="text-dark-300 leading-relaxed">
                Collaborer avec les entreprises européennes innovantes, participer aux écosystèmes 
                tech et contribuer aux standards de qualité dans l'automatisation et l'IA.
              </p>
            </div>
          </div>
        </div>

        <!-- CTA -->
        <div class="text-center">
          <h2 class="text-3xl font-bold text-white mb-6">
            Prêt à collaborer ?
          </h2>
          <p class="text-lg text-dark-300 mb-8 max-w-2xl mx-auto">
            Que vous soyez une entreprise cherchant à automatiser ses processus, 
            un développeur souhaitant monter en compétences, ou un partenaire 
            intéressé par une collaboration, n'hésitez pas à me contacter.
          </p>
          <div class="flex flex-col sm:flex-row gap-4 justify-center">
            <NuxtLink to="/blog" class="btn-primary">
              Découvrir mes articles
            </NuxtLink>
            <NuxtLink to="/contact" class="btn-outline">
              Me contacter
            </NuxtLink>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
// Configuration SEO
useHead({
  title: 'À propos — Issa Kouyate — Automation & IA appliquée',
  meta: [
    { name: 'description', content: 'Découvrez mon parcours, ma mission et ma vision de l\'automatisation et de l\'IA appliquée. Spécialiste n8n, agents IA et chatbots.' },
    { name: 'keywords', content: 'Issa Kouyate, automation, IA, intelligence artificielle, n8n, workflows, chatbots, agents IA, CRM' }
  ]
})
</script>
