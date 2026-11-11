"use client";

import { useTheme } from "./ThemeProvider";

/** Sun / moon switch for light and dark mode. */
export default function ThemeToggle({ labels }: { labels: { light: string; dark: string } }) {
  const { mode, toggle } = useTheme();
  const isDark = mode === "dark";
  return (
    <button
      type="button"
      onClick={toggle}
      aria-label={isDark ? labels.light : labels.dark}
      title={isDark ? labels.light : labels.dark}
      className="flex items-center gap-0.5 rounded-full border border-(--hdr-border) p-0.5 text-[11px] leading-none"
    >
      <span className={`rounded-full px-1.5 py-1 ${!isDark ? "bg-(--brand) text-white" : "opacity-70"}`} aria-hidden>
        ☀
      </span>
      <span className={`rounded-full px-1.5 py-1 ${isDark ? "bg-(--brand) text-white" : "opacity-70"}`} aria-hidden>
        ☾
      </span>
    </button>
  );
}
