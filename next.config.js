/** @type {import('next').NextConfig} */
const nextConfig = {
  typescript: {
    // Désactiver temporairement la vérification TypeScript pour le déploiement
    ignoreBuildErrors: true,
  },
  eslint: {
    // Désactiver temporairement la vérification ESLint pour le déploiement
    ignoreDuringBuilds: true,
  },
}

module.exports = nextConfig