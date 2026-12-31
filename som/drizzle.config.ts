import { defineConfig } from 'drizzle-kit'

// Chỉ dùng để SINH file SQL migration vào ./migrations.
// Việc ÁP DỤNG migration do `wrangler d1 migrations apply somcs-db` đảm nhiệm
// (đọc thẳng thư mục ./migrations, quản lý bảng d1_migrations riêng).
export default defineConfig({
  dialect: 'sqlite',
  schema: './src/db/schema.ts',
  out: './migrations',
})
