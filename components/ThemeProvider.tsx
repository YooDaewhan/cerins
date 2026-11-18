"use client";

import { createContext, useContext, useEffect } from "react";

// The site is light only (dark mode retired 18/11/2026). The provider is kept so
// existing imports keep working; mode is always "light".
export type Mode = "light" | "dark";

const ThemeContext = createContext<{ mode: Mode; toggle: () => void }>({
  mode: "light",
  toggle: () => {},
});

export function useTheme() {
  return useContext(ThemeContext);
}

export default function ThemeProvider({ children }: { children: React.ReactNode }) {
  useEffect(() => {
    document.documentElement.setAttribute("data-mode", "light");
    document.documentElement.removeAttribute("data-theme");
  }, []);
  return <ThemeContext.Provider value={{ mode: "light", toggle: () => {} }}>{children}</ThemeContext.Provider>;
}
