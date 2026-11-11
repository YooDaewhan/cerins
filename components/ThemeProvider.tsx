"use client";

import { createContext, useContext, useEffect, useState } from "react";

// Light / dark mode. The initial value is set before paint by the inline
// script in app/layout.tsx (saved choice, else the visitor's OS setting).
export type Mode = "light" | "dark";

const ThemeContext = createContext<{ mode: Mode; toggle: () => void }>({
  mode: "light",
  toggle: () => {},
});

export function useTheme() {
  return useContext(ThemeContext);
}

export default function ThemeProvider({ children }: { children: React.ReactNode }) {
  const [mode, setMode] = useState<Mode>("light");

  useEffect(() => {
    const current = document.documentElement.getAttribute("data-mode");
    setMode(current === "dark" ? "dark" : "light");
    // Older red/navy accent switch is retired.
    document.documentElement.removeAttribute("data-theme");

    // Follow OS changes until the visitor picks a mode themselves.
    const mq = window.matchMedia("(prefers-color-scheme: dark)");
    const onChange = (e: MediaQueryListEvent) => {
      let saved: string | null = null;
      try {
        saved = localStorage.getItem("cerins-mode");
      } catch {}
      if (saved === "light" || saved === "dark") return;
      const next: Mode = e.matches ? "dark" : "light";
      document.documentElement.setAttribute("data-mode", next);
      setMode(next);
    };
    mq.addEventListener("change", onChange);
    return () => mq.removeEventListener("change", onChange);
  }, []);

  const toggle = () => {
    const next: Mode = mode === "dark" ? "light" : "dark";
    setMode(next);
    document.documentElement.setAttribute("data-mode", next);
    try {
      localStorage.setItem("cerins-mode", next);
    } catch {}
  };

  return <ThemeContext.Provider value={{ mode, toggle }}>{children}</ThemeContext.Provider>;
}
