<template>
  <div class="min-h-screen bg-dark-950">
    <!-- Header -->
    <section class="bg-dark-900 py-20">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <h1 class="text-4xl md:text-6xl font-bold text-white mb-6">
          Contact
        </h1>
        <p class="text-xl md:text-2xl text-dark-300 max-w-4xl mx-auto">
          Prêt à automatiser vos workflows ? Discutons de vos projets et de la façon 
          dont je peux vous aider à transformer vos processus.
        </p>
      </div>
    </section>

    <!-- Contenu principal -->
    <section class="py-20">
      <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-16">
          <!-- Formulaire de contact -->
          <div>
            <h2 class="text-3xl font-bold text-white mb-8">
              Envoyez-moi un message
            </h2>
            
            <form @submit.prevent="handleSubmit" class="space-y-6">
              <!-- Nom -->
              <div>
                <label for="name" class="block text-sm font-medium text-dark-300 mb-2">
                  Nom complet *
                </label>
                <input
                  id="name"
                  v-model="form.name"
                  type="text"
                  required
                  class="input w-full"
                  placeholder="Votre nom complet"
                />
              </div>

              <!-- Email -->
              <div>
                <label for="email" class="block text-sm font-medium text-dark-300 mb-2">
                  Email *
                </label>
                <input
                  id="email"
                  v-model="form.email"
                  type="email"
                  required
                  class="input w-full"
                  placeholder="votre@email.com"
                />
              </div>

              <!-- Sujet -->
              <div>
                <label for="subject" class="block text-sm font-medium text-dark-300 mb-2">
                  Sujet *
                </label>
                <select
                  id="subject"
                  v-model="form.subject"
                  required
                  class="input w-full"
                >
                  <option value="">Sélectionnez un sujet</option>
                  <option value="consultation">Consultation en automatisation</option>
                  <option value="formation">Formation n8n ou IA</option>
                  <option value="projet">Projet de développement</option>
                  <option value="partenariat">Partenariat</option>
                  <option value="autre">Autre</option>
                </select>
              </div>

              <!-- Message -->
              <div>
                <label for="message" class="block text-sm font-medium text-dark-300 mb-2">
                  Message *
                </label>
                <textarea
                  id="message"
                  v-model="form.message"
                  rows="6"
                  required
                  class="input w-full resize-none"
                  placeholder="Décrivez votre projet ou votre demande..."
                ></textarea>
              </div>

              <!-- Bouton d'envoi -->
              <button
                type="submit"
                :disabled="isSubmitting"
                class="btn-primary w-full disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <span v-if="isSubmitting" class="flex items-center justify-center">
                  <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                    <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                  </svg>
                  Envoi en cours...
                </span>
                <span v-else>Envoyer le message</span>
              </button>
            </form>

            <!-- Message de succès/erreur -->
            <div v-if="submitStatus" class="mt-6 p-4 rounded-lg" :class="submitStatus.type === 'success' ? 'bg-green-900 text-green-100' : 'bg-red-900 text-red-100'">
              {{ submitStatus.message }}
            </div>
          </div>

          <!-- Informations de contact -->
          <div>
            <h2 class="text-3xl font-bold text-white mb-8">
              Autres moyens de me contacter
            </h2>
            
            <div class="space-y-8">
              <!-- LinkedIn -->
              <div class="card">
                <div class="flex items-start">
                  <div class="w-12 h-12 bg-blue-600 rounded-lg flex items-center justify-center mr-4 flex-shrink-0">
                    <svg class="w-6 h-6 text-white" fill="currentColor" viewBox="0 0 24 24">
                      <path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.047-1.032-3.047-1.032 0-1.26 1.317-1.26 3.047v5.569h-3.555v-11h3.555v1.87c.872-1.024 2.488-1.7 4.1-1.7 3.4 0 4.02 2.33 4.02 5.746v6.084z"/>
                    </svg>
                  </div>
                  <div>
                    <h3 class="text-xl font-semibold text-white mb-2">
                      LinkedIn
                    </h3>
                    <p class="text-dark-300 mb-3">
                      Suivez-moi pour des actualités sur l'automatisation et l'IA, 
                      et n'hésitez pas à me contacter directement.
                    </p>
                    <a 
                      href="#" 
                      target="_blank" 
                      rel="noopener noreferrer"
                      class="inline-flex items-center text-accent-500 hover:text-accent-400 font-medium transition-colors"
                    >
                      Me suivre sur LinkedIn
                      <svg class="w-4 h-4 ml-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                      </svg>
                    </a>
                  </div>
                </div>
              </div>

              <!-- GitHub -->
              <div class="card">
                <div class="flex items-start">
                  <div class="w-12 h-12 bg-dark-700 rounded-lg flex items-center justify-center mr-4 flex-shrink-0">
                    <svg class="w-6 h-6 text-white" fill="currentColor" viewBox="0 0 24 24">
                      <path d="M12 0c-6.626 0-12 5.373-12 12 0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 2.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576 4.765-1.589 8.199-6.086 8.199-11.386 0-6.627-5.373-12-12-12z"/>
                    </svg>
                  </div>
                  <div>
                    <h3 class="text-xl font-semibold text-white mb-2">
                      GitHub
                    </h3>
                    <p class="text-dark-300 mb-3">
                      Découvrez mes projets open source et contributions 
                      dans le domaine de l'automatisation et de l'IA.
                    </p>
                    <a 
                      href="#" 
                      target="_blank" 
                      rel="noopener noreferrer"
                      class="inline-flex items-center text-accent-500 hover:text-accent-400 font-medium transition-colors"
                    >
                      Voir mes projets
                      <svg class="w-4 h-4 ml-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                      </svg>
                    </a>
                  </div>
                </div>
              </div>

              <!-- Collaboration -->
              <div class="bg-gradient-to-r from-accent-600 to-accent-700 rounded-2xl p-8 text-white">
                <h3 class="text-2xl font-bold mb-4">
                  Let's collaborate !
                </h3>
                <p class="text-lg leading-relaxed mb-6">
                  Vous avez un projet d'automatisation ou d'IA ? 
                  Discutons de la façon dont nous pouvons travailler ensemble 
                  pour le concrétiser.
                </p>
                <a 
                  href="#" 
                  target="_blank" 
                  rel="noopener noreferrer"
                  class="inline-flex items-center bg-white text-accent-600 hover:bg-accent-50 font-medium py-3 px-6 rounded-lg transition-colors"
                >
                  Suivez-moi sur LinkedIn
                  <svg class="w-4 h-4 ml-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
// Configuration SEO
useHead({
  title: 'Contact — Issa Kouyate — Automation & IA appliquée',
  meta: [
    { name: 'description', content: 'Contactez-moi pour discuter de vos projets d\'automatisation et d\'IA. Consultation, formation, développement et partenariats.' },
    { name: 'keywords', content: 'contact, consultation, formation, automatisation, IA, n8n, workflows, chatbots' }
  ]
})

// État du formulaire
const form = ref({
  name: '',
  email: '',
  subject: '',
  message: ''
})

const isSubmitting = ref(false)
const submitStatus = ref(null)

// Gestion de la soumission
const handleSubmit = async () => {
  isSubmitting.value = true
  submitStatus.value = null

  try {
    // Simulation d'envoi (à remplacer par l'API Supabase)
    await new Promise(resolve => setTimeout(resolve, 2000))
    
    // Succès
    submitStatus.value = {
      type: 'success',
      message: 'Votre message a été envoyé avec succès ! Je vous répondrai dans les plus brefs délais.'
    }
    
    // Reset du formulaire
    form.value = {
      name: '',
      email: '',
      subject: '',
      message: ''
    }
  } catch (error) {
    // Erreur
    submitStatus.value = {
      type: 'error',
      message: 'Une erreur est survenue lors de l\'envoi. Veuillez réessayer ou me contacter directement sur LinkedIn.'
    }
  } finally {
    isSubmitting.value = false
  }
}
</script>
