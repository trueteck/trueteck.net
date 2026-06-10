// @ts-check
import { defineConfig } from "astro/config"

// https://astro.build/config
export default defineConfig({
  outDir: "build",
  vite: {
    resolve: {
      alias: {
        "@": "./src",
      },
    },
  },
})
