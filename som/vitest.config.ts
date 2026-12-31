import { defineConfig } from 'vitest/config'

// Config riêng cho test (KHÔNG dùng @cloudflare/vite-plugin) — engine là code thuần chạy trên Node.
export default defineConfig({
  // `cloudflare:workers` chỉ có trong runtime Workers — `@cloudflare/containers` import nó ở cấp module.
  resolve: {
    alias: { 'cloudflare:workers': new URL('./src/server/__tests__/stubs/cloudflare-workers.ts', import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, '$1') },
  },
  test: {
    environment: 'node',
    include: ['src/**/*.test.ts'],
    testTimeout: 30000,
  },
})
