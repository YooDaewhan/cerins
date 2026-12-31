// 0259: biểu tượng công cụ (Công Cụ Tra Cứu)
import type { ToolIcon as IconKey } from "@/src/lib/tools";

export default function ToolIcon({ k }: { k: IconKey }) {
  const p = { viewBox: "0 0 24 24", fill: "none", stroke: "currentColor", strokeWidth: 1.8, strokeLinecap: "round" as const, strokeLinejoin: "round" as const, "aria-hidden": true };
  switch (k) {
    case "cbam":
      return (
        <svg {...p}>
          <path d="M3 21h18" />
          <path d="M5 21V10l5 3V10l5 3V6l4-2v17" />
        </svg>
      );
    case "cost":
      return (
        <svg {...p}>
          <rect x="4" y="3" width="16" height="18" rx="2" />
          <path d="M8 7h8M8 11h2M14 11h2M8 15h2M14 15h2" />
        </svg>
      );
    case "eudr":
      return (
        <svg {...p}>
          <path d="M12 21s-7-6.2-7-11a7 7 0 0 1 14 0c0 4.8-7 11-7 11z" />
          <circle cx="12" cy="10" r="2.5" />
        </svg>
      );
    case "container":
      return (
        <svg {...p}>
          <rect x="2" y="6" width="20" height="12" rx="1" />
          <path d="M6 9v6M10 9v6M14 9v6M18 9v6" />
        </svg>
      );
    case "risk":
      return (
        <svg {...p}>
          <path d="M12 3l8 3v6c0 4.5-3.4 8.2-8 9-4.6-.8-8-4.5-8-9V6l8-3z" />
          <path d="M12 8v5M12 16.5v.01" />
        </svg>
      );
    case "furniture":
      return (
        <svg {...p}>
          <path d="M7 3v9h9" />
          <path d="M7 12l-1 9M16 12l1 9M7 16h9" />
        </svg>
      );
  }
}
