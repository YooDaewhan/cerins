"use client";

import { useState } from "react";
import { usePathname } from "next/navigation";
import type { LocaleCode } from "@/src/lib/types";
import { CHAT_CONTACTS, type ChatContact, type ChatKind } from "@/src/lib/social";

// Nút chat nổi góc phải dưới, có vòng sóng nhấp nháy. Chỉ biểu tượng, không có chữ.
// vi → Zalo + WhatsApp · en → WhatsApp · zh → WeChat (bấm để hiện số) · ngôn ngữ khác → không có nút.
const NAME: Record<ChatKind, string> = { zalo: "Zalo", whatsapp: "WhatsApp", wechat: "WeChat" };
const COLOR: Record<ChatKind, string> = { zalo: "#0068FF", whatsapp: "#25D366", wechat: "#07C160" };

function Icon({ kind }: { kind: ChatKind }) {
  if (kind === "zalo") return <span className="text-[15px] font-bold tracking-tight">Zalo</span>;
  if (kind === "whatsapp")
    return (
      <svg viewBox="0 0 24 24" className="h-7 w-7" fill="currentColor" aria-hidden>
        <path d="M12 2a10 10 0 00-8.6 15.1L2 22l5-1.3A10 10 0 1012 2zm0 18.2a8.2 8.2 0 01-4.2-1.2l-.3-.2-3 .8.8-2.9-.2-.3A8.2 8.2 0 1112 20.2zm4.5-6.1c-.2-.1-1.5-.7-1.7-.8s-.4-.1-.6.1-.6.8-.8 1-.3.2-.5.1a6.7 6.7 0 01-3.3-2.9c-.3-.4.3-.4.7-1.4.1-.2 0-.3 0-.4l-.8-1.8c-.2-.5-.4-.4-.6-.4h-.5a1 1 0 00-.7.3 3 3 0 00-.9 2.2 5.2 5.2 0 001.1 2.7 11.8 11.8 0 004.5 4c1.7.7 2.3.8 3.2.6a2.7 2.7 0 001.8-1.3 2.2 2.2 0 00.2-1.3c-.1-.1-.3-.2-.5-.3z" />
      </svg>
    );
  return (
    <svg viewBox="0 0 24 24" className="h-7 w-7" fill="currentColor" aria-hidden>
      <path d="M9 4C5.1 4 2 6.6 2 9.8c0 1.8 1 3.4 2.6 4.5L4 16.4l2.3-1.2c.8.2 1.7.4 2.7.4h.4a5.6 5.6 0 01-.2-1.5c0-3.2 3.1-5.8 6.9-5.8h.4C15.9 5.7 12.8 4 9 4zm-2.4 2.9a.9.9 0 110 1.8.9.9 0 010-1.8zm4.8 0a.9.9 0 110 1.8.9.9 0 010-1.8zM16.1 9.3c-3.3 0-6 2.2-6 4.9s2.7 4.9 6 4.9c.7 0 1.4-.1 2-.3l1.9 1-.5-1.7c1.4-.9 2.5-2.3 2.5-3.9 0-2.7-2.7-4.9-5.9-4.9zm-2 2.4a.8.8 0 110 1.6.8.8 0 010-1.6zm4 0a.8.8 0 110 1.6.8.8 0 010-1.6z" />
    </svg>
  );
}

function ChatButton({ contact }: { contact: ChatContact }) {
  const [open, setOpen] = useState(false);
  const [copied, setCopied] = useState(false);
  const { kind, phone, display } = contact;
  const href = kind === "zalo" ? `https://zalo.me/${phone}` : kind === "whatsapp" ? `https://wa.me/${phone}` : null;

  const button = (
    <span
      className="chat-float-btn relative flex h-14 w-14 items-center justify-center rounded-full text-white shadow-lg"
      style={{ background: COLOR[kind] }}
    >
      <Icon kind={kind} />
    </span>
  );

  return (
    <span className="relative h-14 w-14">
      {open && kind === "wechat" && (
        <div className="absolute bottom-16 right-0 w-56 rounded-lg border border-gray-200 bg-white p-4 text-sm text-gray-800 shadow-lg">
          <p className="font-semibold">WeChat</p>
          <p className="mt-1 text-[15px]">{display}</p>
          <button
            type="button"
            onClick={() => {
              navigator.clipboard?.writeText(display).then(() => setCopied(true)).catch(() => {});
            }}
            className="mt-3 w-full rounded border border-gray-300 px-3 py-1.5 text-[13px] hover:border-[#07C160]"
          >
            {copied ? "已复制" : "复制号码"}
          </button>
        </div>
      )}
      <span className="chat-float-ring absolute inset-0 rounded-full" style={{ background: COLOR[kind] }} />
      <span className="chat-float-ring chat-float-ring2 absolute inset-0 rounded-full" style={{ background: COLOR[kind] }} />
      {href ? (
        <a href={href} target="_blank" rel="noopener noreferrer" aria-label={NAME[kind]}>
          {button}
        </a>
      ) : (
        <button type="button" aria-label={NAME[kind]} onClick={() => setOpen((v) => !v)}>
          {button}
        </button>
      )}
    </span>
  );
}

// 0211 (Brian chọn B, 22/12): điện thoại (<768px) có từ 2 nút trở lên → gộp thành 1 nút chat tròn navy;
// bấm mở danh sách Zalo / WhatsApp, bấm × để đóng. Máy tính, máy tính bảng giữ các nút như cũ.
function MergedChat({ contacts }: { contacts: ChatContact[] }) {
  const [open, setOpen] = useState(false);
  return (
    <div className="chat-merge flex flex-col items-end gap-2">
      {open &&
        contacts.map((c) => {
          const href = c.kind === "zalo" ? `https://zalo.me/${c.phone}` : c.kind === "whatsapp" ? `https://wa.me/${c.phone}` : null;
          if (!href) return null;
          return (
            <a key={c.kind} href={href} target="_blank" rel="noopener noreferrer" className="chat-merge-item" onClick={() => setOpen(false)}>
              <span className="chat-merge-ic" style={{ background: COLOR[c.kind] }}>
                {c.kind === "zalo" ? <span className="text-[10px] font-bold">Zalo</span> : <Icon kind={c.kind} />}
              </span>
              {NAME[c.kind]}
            </a>
          );
        })}
      <button type="button" className="chat-merge-btn" aria-expanded={open} aria-label={contacts.map((c) => NAME[c.kind]).join(" / ")} onClick={() => setOpen((v) => !v)}>
        {open ? (
          <svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" strokeWidth={2.4} aria-hidden>
            <path d="M6 6l12 12M18 6L6 18" />
          </svg>
        ) : (
          <svg viewBox="0 0 24 24" width="22" height="22" fill="currentColor" aria-hidden>
            <path d="M4 4h16a2 2 0 012 2v10a2 2 0 01-2 2H9l-5 4v-4a2 2 0 01-2-2V6a2 2 0 012-2z" />
          </svg>
        )}
      </button>
    </div>
  );
}

export default function ChatFloat({ locale }: { locale: LocaleCode }) {
  const pathname = usePathname() ?? "";
  const contacts = CHAT_CONTACTS[locale] ?? [];
  if (/\/admin(\/|$)/.test(pathname) || contacts.length === 0) return null;
  const merge = contacts.length > 1 && contacts.every((c) => c.kind !== "wechat");

  return (
    <div className={`chat-float fixed bottom-6 right-5 z-[90] flex flex-col items-end gap-3${merge ? " has-merge" : ""}`}>
      <div className="chat-stack flex flex-col items-end gap-3">
        {contacts.map((c) => (
          <ChatButton key={c.kind} contact={c} />
        ))}
      </div>
      {merge && <MergedChat contacts={contacts} />}
    </div>
  );
}
