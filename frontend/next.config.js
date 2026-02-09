/** @type {import('next').NextConfig} */
const nextConfig = {
  // Remove static export to allow server-side rendering
  trailingSlash: false, // Change to false for dynamic routing
  images: {
    unoptimized: false, // Allow image optimization
  },
  env: {
    NEXT_PUBLIC_BACKEND_URL: process.env.NEXT_PUBLIC_BACKEND_URL,
  },
  webpack: (config, { isServer }) => {
    // Don't polyfill node globals in server environment
    if (!isServer) {
      config.resolve.fallback = {
        ...config.resolve.fallback,
        fs: false,
      };
    }

    return config;
  },
};

module.exports = nextConfig;