import path from "path";
import { fileURLToPath } from "url";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

/** @type {import('next').NextConfig} */
const nextConfig = {
  transpilePackages: ["pdfjs-dist"],
  async redirects() {
    return [];
  },
  experimental: {
    serverActions: {
      bodySizeLimit: "2mb",
      allowedOrigins: [
        "localhost:3000",
        "http://localhost:3000",
        "cursor-popup-portal.onrender.com",
        "https://cursor-popup-portal.onrender.com",
      ],
    },
  },
  images: {
    unoptimized: true,
    remotePatterns: [
      {
        protocol: "https",
        hostname: "*.supabase.co",
        pathname: "/storage/v1/object/public/**",
      },
    ],
  },
  webpack: (config) => {
    config.resolve.alias = {
      ...config.resolve.alias,
      "@": path.resolve(__dirname, "./src"),
    };
    if (process.env.NEXT_PUBLIC_USE_MOCK_DATA === "true") {
      config.resolve.alias["@/lib/supabase/queries"] = path.resolve(
        __dirname,
        "./src/lib/mock/queries.ts"
      );
    }
    return config;
  },
};

export default nextConfig;
