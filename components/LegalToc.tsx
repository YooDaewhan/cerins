"use client";
import { useEffect, useRef, useState } from "react";

// 0184: mục lục trang pháp lý – máy tính: cố định bên trái, tô mục đang đọc; điện thoại (< 1024px): ô bấm mở.
export default function LegalToc({ label, items }: { label: string; items: { n: string; title: string }[] }) {
  const [active, setActive] = useState(1);
  const ref = useRef<HTMLDetailsElement>(null);
  const lockUntil = useRef(0); // 0184b: sau khi bấm mục lục, giữ mục đã bấm (mục gần cuối trang không cuộn lên đầu được)

  useEffect(() => {
    if (ref.current && window.innerWidth >= 1024) ref.current.open = true;
    const secs = items.map((_, i) => document.getElementById(`muc-${i + 1}`)).filter(Boolean) as HTMLElement[];
    const onScroll = () => {
      if (Date.now() < lockUntil.current) return;
      let cur = 1;
      secs.forEach((s, i) => {
        if (s.getBoundingClientRect().top < 220) cur = i + 1;
      });
      if (window.innerHeight + window.scrollY >= document.body.scrollHeight - 4) cur = secs.length;
      setActive(cur);
    };
    onScroll();
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => window.removeEventListener("scroll", onScroll);
  }, [items]);

  return (
    <details ref={ref} className="lg-toc">
      <summary>{label}</summary>
      <ol>
        {items.map((it, i) => (
          <li key={it.n}>
            <a
              href={`#muc-${i + 1}`}
              className={active === i + 1 ? "on" : undefined}
              onClick={() => {
                setActive(i + 1);
                lockUntil.current = Date.now() + 1200;
                if (window.innerWidth < 1024 && ref.current) ref.current.open = false;
              }}
            >
              <span>{it.n}</span>
              <em dangerouslySetInnerHTML={{ __html: it.title }} />
            </a>
          </li>
        ))}
      </ol>
    </details>
  );
}
