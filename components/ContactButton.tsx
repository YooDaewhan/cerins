"use client";

import { openContact } from "@/components/ContactModal";

/** Button that opens the contact popup (usable from server components). */
export default function ContactButton({ label, className }: { label: string; className?: string }) {
  return (
    <button type="button" onClick={openContact} className={className}>
      {label}
    </button>
  );
}
