"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import type { ConsentChannel, ConsentText } from "@/src/lib/candidateConsent";
import CandidateNotice from "./CandidateNotice";

// 0135: mọi link có data-consent="email|zalo|whatsapp" trên trang Tuyển Dụng (vi/en) phải qua cửa sổ đồng ý:
// cuộn đọc hết → tick (ô 1 bắt buộc, không tick sẵn – NĐ 356 Đ6.3) → ghi nhận (mã đồng ý) → mở kênh gửi CV kèm mã.
interface Pending {
  channel: ConsentChannel;
  href: string;
}

function withCode(p: Pending, code: string, t: ConsentText): string {
  if (p.channel === "email") {
    const [base, query = ""] = p.href.split("?");
    const params = new URLSearchParams(query);
    const subj = params.get("subject");
    params.set("subject", `${subj ? subj + " – " : ""}${t.mailSubject} ${code}`);
    return `${base}?${params.toString().replace(/\+/g, "%20")}`;
  }
  if (p.channel === "whatsapp") {
    const sep = p.href.includes("?") ? "&" : "?";
    return `${p.href}${sep}text=${encodeURIComponent(`${t.waText} ${code}`)}`;
  }
  return p.href; // Zalo không hỗ trợ điền sẵn tin nhắn
}

export default function CandidateConsentGate({ t, locale }: { t: ConsentText; locale: string }) {
  const [pending, setPending] = useState<Pending | null>(null);
  const [readAll, setReadAll] = useState(false);
  const [agree, setAgree] = useState<[boolean, boolean, boolean]>([false, false, false]);
  const [busy, setBusy] = useState(false);
  const [err, setErr] = useState(false);
  const [code, setCode] = useState<string | null>(null);
  const [copied, setCopied] = useState(false);
  const bodyRef = useRef<HTMLDivElement>(null);

  // Chặn mọi click vào link data-consent trên trang.
  useEffect(() => {
    const onClick = (e: MouseEvent) => {
      const a = (e.target as HTMLElement | null)?.closest?.("a[data-consent]") as HTMLAnchorElement | null;
      if (!a) return;
      e.preventDefault();
      setPending({ channel: a.dataset.consent as ConsentChannel, href: a.getAttribute("href") ?? "" });
      setReadAll(false);
      setAgree([false, false, false]);
      setErr(false);
      setCode(null);
      setCopied(false);
    };
    document.addEventListener("click", onClick, true);
    return () => document.removeEventListener("click", onClick, true);
  }, []);

  const checkEnd = useCallback(() => {
    const b = bodyRef.current;
    if (b && b.scrollTop + b.clientHeight >= b.scrollHeight - 8) setReadAll(true);
  }, []);

  useEffect(() => {
    if (!pending) return;
    document.body.style.overflow = "hidden";
    if (bodyRef.current) bodyRef.current.scrollTop = 0;
    checkEnd();
    const onKey = (e: KeyboardEvent) => e.key === "Escape" && setPending(null);
    window.addEventListener("keydown", onKey);
    return () => {
      document.body.style.overflow = "";
      window.removeEventListener("keydown", onKey);
    };
  }, [pending, checkEnd]);

  if (!pending) return null;

  const submit = async () => {
    if (!agree[0] || busy) return;
    setBusy(true);
    setErr(false);
    try {
      const r = await fetch("/api/candidate-consent", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ locale, channel: pending.channel, review: agree[0], keep: agree[1], transfer: agree[2] }),
      });
      const j = (await r.json()) as { code?: string };
      if (!r.ok || !j.code) throw new Error("fail");
      setCode(j.code);
    } catch {
      setErr(true);
    } finally {
      setBusy(false);
    }
  };

  const copy = async () => {
    if (!code) return;
    try {
      await navigator.clipboard.writeText(code);
      setCopied(true);
    } catch {
      /* trình duyệt chặn – người dùng tự chép mã */
    }
  };

  const toggle = (i: 0 | 1 | 2) => setAgree((a) => a.map((v, k) => (k === i ? !v : v)) as [boolean, boolean, boolean]);

  return (
    <div className="cs-ov" onClick={(e) => e.target === e.currentTarget && setPending(null)}>
      <div className="cs-box" role="dialog" aria-modal="true" aria-labelledby="cs-title">
        <div className="cs-hd">
          <b id="cs-title">{code ? t.doneTitle : t.modalTitle}</b>
          <button type="button" onClick={() => setPending(null)} aria-label={t.close}>
            ×
          </button>
        </div>
        {code ? (
          <div className="cs-done">
            <p>{t.doneText}</p>
            <div className="cs-code">
              <small>{t.codeLabel}</small>
              <strong>{code}</strong>
              <button type="button" onClick={copy}>
                {copied ? t.copied : t.copy}
              </button>
            </div>
            {pending.channel === "zalo" && <p className="cs-note">{t.zaloNote}</p>}
            <a
              className={"cs-go " + pending.channel}
              href={withCode(pending, code, t)}
              target={pending.channel === "email" ? undefined : "_blank"}
              rel="noopener noreferrer"
            >
              {t.open[pending.channel]}
            </a>
          </div>
        ) : (
          <>
            <div className="cs-body" ref={bodyRef} onScroll={checkEnd}>
              <CandidateNotice t={t} compact />
            </div>
            {!readAll && <div className="cs-hint">{t.scrollHint}</div>}
            <div className={"cs-ft" + (readAll ? "" : " locked")}>
              {t.agree.map((label, i) => (
                <label key={label}>
                  <input type="checkbox" checked={agree[i]} disabled={!readAll} onChange={() => toggle(i as 0 | 1 | 2)} />
                  <span>
                    {i === 0 ? <b>{label}</b> : label} <small>{i === 0 ? t.required : t.optional}</small>
                  </span>
                </label>
              ))}
              {err && <p className="cs-err">{t.error}</p>}
              <div className="cs-row">
                <button type="button" className="cs-no" onClick={() => setPending(null)}>
                  {t.btnNo}
                </button>
                <button type="button" className="cs-yes" disabled={!readAll || !agree[0] || busy} onClick={submit}>
                  {busy ? t.sending : t.btnYes}
                </button>
              </div>
            </div>
          </>
        )}
      </div>
    </div>
  );
}
