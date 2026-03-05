<template>
  <div class="min-h-screen bg-dark-950 flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8">
    <div class="max-w-md w-full space-y-8">
      <!-- Logo/Titre -->
      <div class="text-center">
        <h1 class="text-3xl font-bold text-white mb-2">
          Administration
        </h1>
        <p class="text-dark-300">
          Connectez-vous pour gérer votre blog
        </p>
      </div>

      <!-- Formulaire de connexion -->
      <form class="mt-8 space-y-6" @submit.prevent="handleLogin">
        <div class="space-y-4">
          <!-- Email -->
          <div>
            <label for="email" class="block text-sm font-medium text-dark-300 mb-2">
              Adresse email
            </label>
            <input
              id="email"
              v-model="email"
              type="email"
              required
              class="input w-full"
              placeholder="votre@email.com"
              :disabled="loading"
            />
          </div>

          <!-- Mot de passe -->
          <div>
            <label for="password" class="block text-sm font-medium text-dark-300 mb-2">
              Mot de passe
            </label>
            <input
              id="password"
              v-model="password"
              type="password"
              required
              class="input w-full"
              placeholder="••••••••"
              :disabled="loading"
            />
          </div>
        </div>

        <!-- Bouton de connexion -->
        <div>
          <button
            type="submit"
            :disabled="loading"
            class="btn-primary w-full flex justify-center items-center"
          >
            <svg
              v-if="loading"
              class="animate-spin -ml-1 mr-3 h-5 w-5 text-white"
              xmlns="http://www.w3.org/2000/svg"
              fill="none"
              viewBox="0 0 24 24"
            >
              <circle
                class="opacity-25"
                cx="12"
                cy="12"
                r="10"
                stroke="currentColor"
                stroke-width="4"
              ></circle>
              <path
                class="opacity-75"
                fill="currentColor"
                d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
              ></path>
            </svg>
            {{ loading ? 'Connexion...' : 'Se connecter' }}
          </button>
        </div>

        <!-- Lien magic link -->
        <div class="text-center">
          <button
            type="button"
            @click="sendMagicLink"
            :disabled="magicLinkLoading"
            class="text-accent-400 hover:text-accent-300 text-sm font-medium transition-colors"
          >
            {{ magicLinkLoading ? 'Envoi...' : 'Connexion par email (magic link)' }}
          </button>
        </div>
      </form>

      <!-- Messages d'erreur/succès -->
      <div v-if="error" class="bg-red-900 border border-red-700 text-red-200 px-4 py-3 rounded-lg">
        {{ error }}
      </div>
      <div v-if="success" class="bg-green-900 border border-green-700 text-green-200 px-4 py-3 rounded-lg">
        {{ success }}
      </div>

      <!-- Retour au site -->
      <div class="text-center">
        <NuxtLink to="/" class="text-dark-400 hover:text-dark-300 text-sm transition-colors">
          ← Retour au site
        </NuxtLink>
      </div>
    </div>
  </div>
</template>

<script setup>
// Configuration SEO
useHead({
  title: 'Connexion Admin — Issa Kouyate',
  meta: [
    { name: 'robots', content: 'noindex, nofollow' }
  ]
})

// État local
const email = ref('')
const password = ref('')
const loading = ref(false)
const magicLinkLoading = ref(false)
const error = ref('')
const success = ref('')

// Client Supabase
const client = useSupabaseClient()
const user = useSupabaseUser()

// Redirection si déjà connecté
watchEffect(() => {
  if (user.value) {
    navigateTo('/admin')
  }
})

// Connexion par email/mot de passe
const handleLogin = async () => {
  if (!email.value || !password.value) {
    error.value = 'Veuillez remplir tous les champs'
    return
  }

  loading.value = true
  error.value = ''
  success.value = ''

  try {
    const { data, error: authError } = await client.auth.signInWithPassword({
      email: email.value,
      password: password.value
    })

    if (authError) {
      error.value = authError.message
    } else {
      success.value = 'Connexion réussie ! Redirection...'
      // Redirection automatique via Supabase
    }
  } catch (err) {
    error.value = 'Erreur de connexion. Veuillez réessayer.'
    console.error('Erreur de connexion:', err)
  } finally {
    loading.value = false
  }
}

// Envoi de magic link
const sendMagicLink = async () => {
  if (!email.value) {
    error.value = 'Veuillez saisir votre adresse email'
    return
  }

  magicLinkLoading.value = true
  error.value = ''
  success.value = ''

  try {
    const { error: magicLinkError } = await client.auth.signInWithOtp({
      email: email.value,
      options: {
        emailRedirectTo: `${window.location.origin}/admin`
      }
    })

    if (magicLinkError) {
      error.value = magicLinkError.message
    } else {
      success.value = 'Magic link envoyé ! Vérifiez votre email.'
    }
  } catch (err) {
    error.value = 'Erreur lors de l\'envoi du magic link. Veuillez réessayer.'
    console.error('Erreur magic link:', err)
  } finally {
    magicLinkLoading.value = false
  }
}
</script>
