"use client";

import { useTheme } from "./ThemeProvider";

const Sun = () => (
  <svg className="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2} strokeLinecap="round" aria-hidden>
    <circle cx="12" cy="12" r="4" />
    <path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4" />
  </svg>
);
const Moon = () => (
  <svg className="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={2} strokeLinecap="round" strokeLinejoin="round" aria-hidden>
    <path d="M21 12.8A9 9 0 1111.2 3a7 7 0 009.8 9.8z" />
  </svg>
);

/** Sun / moon switch for light and dark mode. */
export default function ThemeToggle({ labels }: { labels: { light: string; dark: string } }) {
  const { mode, toggle } = useTheme();
  const isDark = mode === "dark";
  const seg = (on: boolean) =>
    `flex items-center justify-center w-7 h-6 rounded-full transition-colors ${
      on ? "bg-(--brand) text-white" : "opacity-60 hover:opacity-100"
    }`;
  return (
    <button
      type="button"
      onClick={toggle}
      aria-label={isDark ? labels.light : labels.dark}
      title={isDark ? labels.light : labels.dark}
      className="flex items-center gap-0.5 rounded-full border border-(--hdr-border) p-0.5"
    >
      <span className={seg(!isDark)}>
        <Sun />
      </span>
      <span className={seg(isDark)}>
        <Moon />
      </span>
    </button>
  );
}
