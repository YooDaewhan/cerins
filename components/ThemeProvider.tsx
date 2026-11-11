"use client";

import { createContext, useContext, useEffect, useState } from "react";
import { usePathname } from "next/navigation";

// Light / dark mode. The initial value is set before paint by the inline
// script in app/layout.tsx (saved choice, else the visitor's OS setting).
// Admin pages always stay light.
export type Mode = "light" | "dark";

const ThemeContext = createContext<{ mode: Mode; toggle: () => void }>({
  mode: "light",
  toggle: () => {},
});

export function useTheme() {
  return useContext(ThemeContext);
}

function preferred(): Mode {
  try {
    const saved = localStorage.getItem("cerins-mode");
    if (saved === "light" || saved === "dark") return saved;
  } catch {}
  return window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
}

export default function ThemeProvider({ children }: { children: React.ReactNode }) {
  // null until mounted, so we never overwrite the pre-paint value with a default.
  const [mode, setMode] = useState<Mode | null>(null);
  const pathname = usePathname();
  const isAdmin = /(^|\/)admin(\/|$)/.test(pathname);

  useEffect(() => {
    setMode(preferred());
    // Older red/navy accent switch is retired.
    document.documentElement.removeAttribute("data-theme");

    // Follow OS changes until the visitor picks a mode themselves.
    const mq = window.matchMedia("(prefers-color-scheme: dark)");
    const onChange = () => setMode(preferred());
    mq.addEventListener("change", onChange);
    return () => mq.removeEventListener("change", onChange);
  }, []);

  useEffect(() => {
    if (!mode) return;
    document.documentElement.setAttribute("data-mode", isAdmin ? "light" : mode);
  }, [mode, isAdmin]);

  const toggle = () => {
    const next: Mode = mode === "dark" ? "light" : "dark";
    setMode(next);
    try {
      localStorage.setItem("cerins-mode", next);
    } catch {}
  };

  return <ThemeContext.Provider value={{ mode: mode ?? "light", toggle }}>{children}</ThemeContext.Provider>;
}
