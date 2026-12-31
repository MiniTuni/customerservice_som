import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import { cloudflare } from '@cloudflare/vite-plugin'

// @cloudflare/vite-plugin đọc cấu hình Worker + bindings từ wrangler.jsonc.
// `vite` (dev) phục vụ cả SPA (HMR) lẫn Worker cho /api/*.
export default defineConfig(({ command }) => ({
  plugins: [react(), cloudflare()],
  // Mốc build cho chữ ký cache của trang (`server/services/trangCache.ts`): deploy bản mới ⇒ cache của mã cũ hết hiệu lực.
  define: { __BAN_DUNG__: JSON.stringify(command === 'build' ? Date.now().toString(36) : 'dev') },
  // Mặc định 5173; đặt PORT=... để chạy song song nhiều dev server trên cùng máy.
  server: { port: Number(process.env.PORT) || 5173 },
  // ⚠️ KHÔNG dùng manualChunks tách react/react-dom/antd: từng thử nhưng tách react-dom khỏi react core làm
  // React KHÔNG mount (build pass, RUNTIME hỏng — #root rỗng). Lazy-route (App.tsx) đã tự tách MỖI TRANG thành
  // chunk riêng (win chính, an toàn) nên không cần vendor-split thủ công. Chỉ nới ngưỡng cảnh báo cho gọn log.
  build: { chunkSizeWarningLimit: 1200 },
  // Worker (môi trường `somcs` của @cloudflare/vite-plugin) mặc định KHÔNG minify ⇒ 3,68 MB phải parse ở mỗi lần
  // khởi động lạnh (đo 14/11/2026). Bật minify cho riêng Worker; client giữ mặc định của Vite.
  environments: { somcs: { build: { minify: true } } },
}))
