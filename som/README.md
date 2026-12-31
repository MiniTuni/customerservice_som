# SOMCS — SOM Validation System

Hệ thống đối chiếu **Raw PO** với **Master Data** cho bộ phận CS.

**Live:** https://somcs.csapp-abbott.workers.dev

---

## Giới thiệu

- Đối chiếu đơn hàng (Raw PO) từ Excel/PDF với Master Data
- Chạy bộ luật: Cửa hàng → Tin → Giá → Khuyến mãi
- Xuất kết quả Excel tô màu
- Cloudflare Worker + D1 + R2

## Dữ liệu Master

Thư mục `data/MasterData/` chứa các file Excel mẫu dùng làm nguồn tham chiếu.

## Migrations

Thư mục `migrations/` chứa lịch sử schema D1 (Drizzle ORM).
