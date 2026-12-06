"use client";

// Trang Thư Viện: tab Video (video rộng hết khung, chú thích nhỏ) và tab Tài Liệu (catalog công ty, xem dạng sách lật).
// Tab Hình Ảnh chưa có nội dung nên chưa hiện.
import { useRef, useState } from "react";
import type { LocaleCode } from "@/src/lib/types";
import type { LibraryText } from "@/src/lib/libraryText";
import { BrochureInline } from "@/components/BrochureFlipbook";

export interface LibraryVideo {
  id: string;
  src: string;
  title: string;
}

function VideoItem({ v, fullscreen }: { v: LibraryVideo; fullscreen: string }) {
  const ref = useRef<HTMLVideoElement>(null);
  const [playing, setPlaying] = useState(false);
  const toggle = () => {
    const el = ref.current;
    if (!el) return;
    if (el.paused) {
      el.muted = false;
      el.play();
    } else el.pause();
  };
  const full = () => {
    const el = ref.current;
    if (!el) return;
    el.muted = false;
    el.play();
    el.requestFullscreen?.();
  };
  return (
    <figure className="lb-item">
      <div className="lb-player">
        <video
          ref={ref}
          src={v.src}
          playsInline
          preload="metadata"
          controls={playing}
          onPlay={() => setPlaying(true)}
          onPause={() => setPlaying(false)}
        />
        {!playing && (
          <button type="button" className="lb-play" onClick={toggle} aria-label={v.title}>
            <span>
              <svg width="28" height="28" viewBox="0 0 24 24" fill="#fff" aria-hidden>
                <path d="M8 5v14l11-7z" />
              </svg>
            </span>
          </button>
        )}
      </div>
      <figcaption className="lb-cap">
        <b>{v.title}</b>
        <button type="button" onClick={full}>
          ⤢ {fullscreen}
        </button>
      </figcaption>
    </figure>
  );
}

export default function LibraryClient({
  locale,
  t,
  videos,
  initialTab,
}: {
  locale: LocaleCode;
  t: LibraryText;
  videos: LibraryVideo[];
  initialTab: "video" | "docs";
}) {
  const [tab, setTab] = useState(initialTab);
  const tabs: { k: "video" | "docs"; label: string }[] = [
    ...(videos.length ? [{ k: "video" as const, label: t.tabVideo }] : []),
    { k: "docs", label: t.tabDocs },
  ];
  return (
    <div className="lb" lang={locale}>
      <section className="lb-hero">
        <div className="lb-w">
          <h1>{t.title}</h1>
          <p>{t.intro}</p>
          <nav className="lb-tabs" role="tablist">
            {tabs.map((x) => (
              <button
                key={x.k}
                type="button"
                role="tab"
                aria-selected={tab === x.k}
                className={tab === x.k ? "on" : ""}
                onClick={() => {
                  setTab(x.k);
                  history.replaceState(null, "", x.k === "docs" ? "?tab=docs" : location.pathname);
                }}
              >
                {x.label}
              </button>
            ))}
          </nav>
        </div>
      </section>
      <section className="lb-sec">
        <div className="lb-w">
          {tab === "video" ? (
            <div className="lb-videos">
              {videos.map((v) => (
                <VideoItem key={v.id} v={v} fullscreen={t.fullscreen} />
              ))}
            </div>
          ) : (
            <div className="lb-docs">
              <BrochureInline locale={locale} />
            </div>
          )}
        </div>
      </section>
    </div>
  );
}
