"use client";

import { useEffect } from "react";

// 0220: công cụ nhúng trong bài (iframe data-cerins-tool, cùng tên miền, /tools/...) gửi chiều cao qua postMessage
// → đặt chiều cao khung cho vừa, không có thanh cuộn bên trong. Script trong nội dung bài không chạy nên đặt ở đây.
export default function ToolFrameHeight() {
  useEffect(() => {
    const onMsg = (e: MessageEvent) => {
      if (e.origin !== window.location.origin || e.data?.type !== "cbam-tool-height") return;
      const h = Number(e.data.height);
      if (!Number.isFinite(h) || h <= 0 || h > 20000) return;
      document.querySelectorAll<HTMLIFrameElement>("iframe[data-cerins-tool]").forEach((f) => {
        if (e.source === f.contentWindow) f.style.height = h + "px";
      });
    };
    window.addEventListener("message", onMsg);
    // tải lại công cụ để nhận chiều cao, phòng khi iframe tải xong trước component
    document.querySelectorAll<HTMLIFrameElement>("iframe[data-cerins-tool]").forEach((f) => {
      f.src = f.src;
    });
    return () => window.removeEventListener("message", onMsg);
  }, []);
  return null;
}
