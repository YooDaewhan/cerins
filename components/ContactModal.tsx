"use client";

// Contact popup (no login). Opened from the header "Liên Hệ" button, the footer buttons
// and anywhere else via openContact(). Sends to /api/inquiries (→ CONTACT_TO_EMAIL, inquiry@cerins.net),
// with up to 5 attachments of 10 MB (PDF, Word, Excel, images).
// 0181: on desktop (>= 640px) the window can be dragged by its title bar; it re-centres on every open.

import Link from "next/link";
import { useEffect, useRef, useState } from "react";
import type { LocaleCode } from "@/src/lib/types";
import { buildLocalizedPath } from "@/src/lib/i18n";
import { CONTACT_DIRECTORY, OFFICE_NAMES, REGIONAL_OFFICES } from "@/src/lib/contactDirectory";
import { CHAT_CONTACTS } from "@/src/lib/social";

const EVENT = "cerins:contact";
export function openContact() {
  window.dispatchEvent(new CustomEvent(EVENT));
}

type L = {
  title: string; lead: string; name: string; company: string; email: string; phone: string;
  service: string; market: string; message: string; messagePh: string; attach: string; attachHint: string;
  send: string; sending: string; ok: string; fail: string; tooMany: string; tooBig: string; badType: string;
  account: string; accountLink: string; close: string; required: string;
  services: string[]; markets: string[];
};

const T: Record<LocaleCode, L> = {
  vi: {
    title: "Liên Hệ CERINS", lead: "Chúng tôi phản hồi trong vòng 1 ngày làm việc.",
    name: "Họ Tên", company: "Công Ty", email: "Email", phone: "Điện Thoại", service: "Dịch Vụ Quan Tâm", market: "Thị Trường",
    message: "Nội Dung", messagePh: "Mô tả hàng hóa, số lượng, thời gian dự kiến...", attach: "Đính Kèm Tài Liệu",
    attachHint: "PDF, Word, Excel, ảnh · tối đa 5 tệp, mỗi tệp 10 MB", send: "Gửi", sending: "Đang gửi...",
    ok: "Đã gửi. Chúng tôi sẽ liên hệ với bạn sớm.", fail: "Gửi không thành công. Vui lòng thử lại.",
    tooMany: "Tối đa 5 tệp.", tooBig: "Tệp quá 10 MB:", badType: "Định dạng không hỗ trợ:",
    account: "Đã có tài khoản?", accountLink: "Gửi yêu cầu chi tiết", close: "Đóng", required: "Vui lòng điền các ô bắt buộc (*).",
    services: ["Chứng Nhận", "Giám Định Bắt Buộc", "Giám Định Thương Mại", "Thử Nghiệm", "Đào Tạo", "Khác"],
    markets: ["Việt Nam", "Nga / EAEU", "Kazakhstan", "Trung Á", "Ấn Độ", "Trung Quốc", "Châu Âu", "Khác"],
  },
  en: {
    title: "Contact CERINS", lead: "We reply within 1 working day.",
    name: "Full Name", company: "Company", email: "Email", phone: "Phone", service: "Service", market: "Market",
    message: "Message", messagePh: "Goods, quantity, expected timing...", attach: "Attachments",
    attachHint: "PDF, Word, Excel, images · up to 5 files, 10 MB each", send: "Send", sending: "Sending...",
    ok: "Sent. We will contact you shortly.", fail: "Sending failed. Please try again.",
    tooMany: "Up to 5 files.", tooBig: "File over 10 MB:", badType: "File type not supported:",
    account: "Have an account?", accountLink: "Submit a detailed request", close: "Close", required: "Please fill in the required fields (*).",
    services: ["Certification", "Mandatory Inspection", "Commercial Inspection", "Testing", "Training", "Other"],
    markets: ["Vietnam", "Russia / EAEU", "Kazakhstan", "Central Asia", "India", "China", "Europe", "Other"],
  },
  ko: {
    title: "CERINS 문의", lead: "영업일 기준 1일 이내에 답변드립니다.",
    name: "성명", company: "회사", email: "이메일", phone: "전화번호", service: "관심 서비스", market: "시장",
    message: "내용", messagePh: "품목, 수량, 예정 일정 등...", attach: "첨부파일",
    attachHint: "PDF, Word, Excel, 이미지 · 최대 5개, 개당 10MB", send: "보내기", sending: "전송 중...",
    ok: "전송되었습니다. 곧 연락드리겠습니다.", fail: "전송에 실패했습니다. 다시 시도해 주세요.",
    tooMany: "최대 5개 파일입니다.", tooBig: "10MB 초과 파일:", badType: "지원하지 않는 형식:",
    account: "계정이 있으신가요?", accountLink: "상세 의뢰하기", close: "닫기", required: "필수 항목(*)을 입력해 주세요.",
    services: ["인증", "의무 검사", "상업 검사", "시험", "교육", "기타"],
    markets: ["베트남", "러시아 / EAEU", "카자흐스탄", "중앙아시아", "인도", "중국", "유럽", "기타"],
  },
  ru: {
    title: "Связаться с CERINS", lead: "Мы ответим в течение 1 рабочего дня.",
    name: "ФИО", company: "Компания", email: "Email", phone: "Телефон", service: "Услуга", market: "Рынок",
    message: "Сообщение", messagePh: "Товар, количество, ожидаемые сроки...", attach: "Вложения",
    attachHint: "PDF, Word, Excel, изображения · до 5 файлов по 10 МБ", send: "Отправить", sending: "Отправка...",
    ok: "Отправлено. Мы скоро свяжемся с вами.", fail: "Не удалось отправить. Попробуйте ещё раз.",
    tooMany: "Не более 5 файлов.", tooBig: "Файл больше 10 МБ:", badType: "Формат не поддерживается:",
    account: "Есть аккаунт?", accountLink: "Подать подробную заявку", close: "Закрыть", required: "Заполните обязательные поля (*).",
    services: ["Сертификация", "Обязательная инспекция", "Коммерческая инспекция", "Испытания", "Обучение", "Другое"],
    markets: ["Вьетнам", "Россия / ЕАЭС", "Казахстан", "Центральная Азия", "Индия", "Китай", "Европа", "Другое"],
  },
  kk: {
    title: "CERINS-ке хабарласу", lead: "1 жұмыс күні ішінде жауап береміз.",
    name: "Аты-жөні", company: "Компания", email: "Email", phone: "Телефон", service: "Қызмет", market: "Нарық",
    message: "Хабарлама", messagePh: "Тауар, саны, күтілетін мерзімі...", attach: "Тіркемелер",
    attachHint: "PDF, Word, Excel, суреттер · 5 файлға дейін, әрқайсысы 10 МБ", send: "Жіберу", sending: "Жіберілуде...",
    ok: "Жіберілді. Жақында хабарласамыз.", fail: "Жіберу сәтсіз. Қайталап көріңіз.",
    tooMany: "Ең көбі 5 файл.", tooBig: "10 МБ-тан асатын файл:", badType: "Қолдау көрсетілмейтін пішім:",
    account: "Тіркелгіңіз бар ма?", accountLink: "Толық өтінім жіберу", close: "Жабу", required: "Міндетті өрістерді (*) толтырыңыз.",
    services: ["Сертификаттау", "Міндетті инспекция", "Коммерциялық инспекция", "Сынақтар", "Оқыту", "Басқа"],
    markets: ["Вьетнам", "Ресей / ЕАЭО", "Қазақстан", "Орталық Азия", "Үндістан", "Қытай", "Еуропа", "Басқа"],
  },
  zh: {
    title: "联系 CERINS", lead: "我们将在1个工作日内回复。",
    name: "姓名", company: "公司", email: "电子邮箱", phone: "电话", service: "感兴趣的服务", market: "市场",
    message: "内容", messagePh: "货物、数量、预计时间……", attach: "附件",
    attachHint: "PDF、Word、Excel、图片 · 最多5个文件，每个10 MB", send: "发送", sending: "发送中……",
    ok: "已发送，我们会尽快与您联系。", fail: "发送失败，请重试。",
    tooMany: "最多5个文件。", tooBig: "文件超过10 MB：", badType: "不支持的格式：",
    account: "已有账户？", accountLink: "提交详细申请", close: "关闭", required: "请填写必填项（*）。",
    services: ["认证", "强制检验", "商业检验", "检测", "培训", "其他"],
    markets: ["越南", "俄罗斯 / 欧亚经济联盟", "哈萨克斯坦", "中亚", "印度", "中国", "欧洲", "其他"],
  },
  ja: {
    title: "CERINSへのお問い合わせ", lead: "1営業日以内にご返信します。",
    name: "氏名", company: "会社名", email: "メール", phone: "電話番号", service: "ご関心のサービス", market: "市場",
    message: "内容", messagePh: "品目、数量、予定時期など…", attach: "添付ファイル",
    attachHint: "PDF、Word、Excel、画像 · 最大5ファイル、各10 MB", send: "送信", sending: "送信中…",
    ok: "送信しました。追ってご連絡いたします。", fail: "送信できませんでした。もう一度お試しください。",
    tooMany: "最大5ファイルです。", tooBig: "10 MBを超えるファイル：", badType: "対応していない形式：",
    account: "アカウントをお持ちですか？", accountLink: "詳細な依頼を送る", close: "閉じる", required: "必須項目（*）を入力してください。",
    services: ["認証", "強制検査", "商業検査", "試験", "研修", "その他"],
    markets: ["ベトナム", "ロシア / EAEU", "カザフスタン", "中央アジア", "インド", "中国", "欧州", "その他"],
  },
};

const ALLOWED = [".pdf", ".doc", ".docx", ".xls", ".xlsx", ".jpg", ".jpeg", ".png", ".webp", ".heic"];
const MAX_BYTES = 10 * 1024 * 1024;

export default function ContactModal({ locale }: { locale: LocaleCode }) {
  const t = T[locale] ?? T.en;
  const [open, setOpen] = useState(false);
  const [files, setFiles] = useState<File[]>([]);
  const [msg, setMsg] = useState<{ ok: boolean; text: string } | null>(null);
  const [sending, setSending] = useState(false);
  const formRef = useRef<HTMLFormElement>(null);
  const fileRef = useRef<HTMLInputElement>(null);
  const [pos, setPos] = useState({ x: 0, y: 0 });
  const drag = useRef<{ sx: number; sy: number; ox: number; oy: number; moved: boolean } | null>(null);
  const justDragged = useRef(false);

  useEffect(() => {
    const on = () => {
      setOpen(true);
      setMsg(null);
      setPos({ x: 0, y: 0 });
    };
    window.addEventListener(EVENT, on);
    // 0271: công cụ nhúng (iframe cùng tên miền, /tools/...) gửi {type:"cerins-open-contact"} để mở popup này
    const onMsg = (e: MessageEvent) => {
      if (e.origin === window.location.origin && e.data?.type === "cerins-open-contact") on();
    };
    window.addEventListener("message", onMsg);
    return () => {
      window.removeEventListener(EVENT, on);
      window.removeEventListener("message", onMsg);
    };
  }, []);

  useEffect(() => {
    if (!open) return;
    const onKey = (e: KeyboardEvent) => e.key === "Escape" && setOpen(false);
    document.addEventListener("keydown", onKey);
    document.body.style.overflow = "hidden";
    return () => {
      document.removeEventListener("keydown", onKey);
      document.body.style.overflow = "";
    };
  }, [open]);

  const addFiles = (list: FileList | null) => {
    if (!list) return;
    const next = [...files];
    for (const f of Array.from(list)) {
      const ext = f.name.slice(f.name.lastIndexOf(".")).toLowerCase();
      if (!ALLOWED.includes(ext)) return setMsg({ ok: false, text: `${t.badType} ${f.name}` });
      if (f.size > MAX_BYTES) return setMsg({ ok: false, text: `${t.tooBig} ${f.name}` });
      next.push(f);
    }
    if (next.length > 5) return setMsg({ ok: false, text: t.tooMany });
    setMsg(null);
    setFiles(next);
  };

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    const form = formRef.current!;
    const fd = new FormData(form);
    for (const k of ["name", "email", "phone", "message"]) {
      if (!String(fd.get(k) ?? "").trim()) return setMsg({ ok: false, text: t.required });
    }
    fd.delete("files");
    files.forEach((f) => fd.append("files", f));
    fd.set("category", "요청사항");
    setSending(true);
    setMsg(null);
    try {
      const res = await fetch("/api/inquiries", { method: "POST", body: fd });
      if (!res.ok) throw new Error(String(res.status));
      setMsg({ ok: true, text: t.ok });
      form.reset();
      setFiles([]);
    } catch {
      setMsg({ ok: false, text: t.fail });
    } finally {
      setSending(false);
    }
  };

  const onDragStart = (e: React.PointerEvent<HTMLDivElement>) => {
    if (window.innerWidth < 640 || e.button !== 0) return;
    if ((e.target as HTMLElement).closest("button")) return;
    e.currentTarget.setPointerCapture(e.pointerId);
    drag.current = { sx: e.clientX, sy: e.clientY, ox: pos.x, oy: pos.y, moved: false };
  };
  const onDragMove = (e: React.PointerEvent<HTMLDivElement>) => {
    const d = drag.current;
    if (!d) return;
    const dx = e.clientX - d.sx, dy = e.clientY - d.sy;
    if (Math.abs(dx) + Math.abs(dy) > 3) d.moved = true;
    // keep the title bar on screen
    const form = formRef.current;
    const r = form?.getBoundingClientRect();
    let x = d.ox + dx, y = d.oy + dy;
    if (r) {
      const baseL = r.left - pos.x, baseT = r.top - pos.y;
      x = Math.min(Math.max(x, 80 - baseL - r.width), window.innerWidth - 80 - baseL);
      y = Math.min(Math.max(y, -baseT), window.innerHeight - 60 - baseT);
    }
    setPos({ x, y });
  };
  const onDragEnd = () => {
    if (drag.current?.moved) {
      justDragged.current = true;
      setTimeout(() => (justDragged.current = false), 0);
    }
    drag.current = null;
  };

  if (!open) return null;

  const input =
    "w-full rounded-md border border-gray-300 bg-white px-3 py-2 text-sm text-gray-800 focus:border-(--brand) focus:outline-none";
  const label = "mb-1 block text-xs font-semibold text-gray-500";

  return (
    <div
      className="fixed inset-0 z-[300] flex items-center justify-center bg-black/50 p-3"
      onClick={() => !justDragged.current && setOpen(false)}
      role="dialog"
      aria-modal="true"
      aria-label={t.title}
    >
      <form
        ref={formRef}
        onSubmit={submit}
        onClick={(e) => e.stopPropagation()}
        style={pos.x || pos.y ? { transform: `translate(${pos.x}px, ${pos.y}px)` } : undefined}
        className="max-h-[92vh] w-full max-w-[560px] overflow-y-auto rounded-xl bg-white p-5 shadow-2xl sm:p-6"
      >
        <div
          className="-mx-5 -mt-5 mb-1 flex items-center justify-between px-5 pt-5 select-none sm:-mx-6 sm:-mt-6 sm:cursor-move sm:px-6 sm:pt-6"
          onPointerDown={onDragStart}
          onPointerMove={onDragMove}
          onPointerUp={onDragEnd}
          onPointerCancel={onDragEnd}
        >
          <h2 className="text-lg font-bold text-(--brand)">{t.title}</h2>
          <button type="button" aria-label={t.close} onClick={() => setOpen(false)} className="h-8 w-8 rounded-full text-xl leading-none text-gray-400 hover:bg-gray-100 hover:text-gray-700">
            ×
          </button>
        </div>
        <p className="mb-4 text-sm text-gray-500">{t.lead}</p>

        {/* honeypot */}
        <input type="text" name="website" tabIndex={-1} autoComplete="off" className="hidden" aria-hidden />

        <div className="mb-3 grid grid-cols-1 gap-3 sm:grid-cols-2">
          <div><label className={label}>{t.name} *</label><input name="name" className={input} autoComplete="name" /></div>
          <div><label className={label}>{t.company}</label><input name="company" className={input} autoComplete="organization" /></div>
          <div><label className={label}>{t.email} *</label><input name="email" type="email" className={input} autoComplete="email" /></div>
          <div><label className={label}>{t.phone} *</label><input name="phone" className={input} autoComplete="tel" /></div>
          <div>
            <label className={label}>{t.service}</label>
            <select name="service" className={input}>{t.services.map((s) => <option key={s}>{s}</option>)}</select>
          </div>
          <div>
            <label className={label}>{t.market}</label>
            <select name="market" className={input}>{t.markets.map((s) => <option key={s}>{s}</option>)}</select>
          </div>
        </div>
        <div className="mb-3">
          <label className={label}>{t.message} *</label>
          <textarea name="message" rows={4} placeholder={t.messagePh} className={input} />
        </div>

        <label className={label}>{t.attach}</label>
        <button
          type="button"
          onClick={() => fileRef.current?.click()}
          onDragOver={(e) => e.preventDefault()}
          onDrop={(e) => {
            e.preventDefault();
            addFiles(e.dataTransfer.files);
          }}
          className="w-full rounded-md border border-dashed border-gray-300 px-3 py-4 text-center text-sm text-gray-500 hover:border-(--brand)"
        >
          📎 {t.attach}
          <span className="mt-0.5 block text-[11px] text-gray-400">{t.attachHint}</span>
        </button>
        <input ref={fileRef} type="file" multiple accept={ALLOWED.join(",")} className="hidden" onChange={(e) => { addFiles(e.target.files); e.target.value = ""; }} />
        {files.length > 0 && (
          <ul className="mt-2 space-y-1">
            {files.map((f, i) => (
              <li key={i} className="flex items-center justify-between rounded bg-gray-50 px-3 py-1.5 text-xs text-gray-600">
                <span className="truncate">{f.name}</span>
                <span className="ml-2 flex shrink-0 items-center gap-2 text-gray-400">
                  {(f.size / 1024 / 1024).toFixed(1)} MB
                  <button type="button" aria-label="Remove" onClick={() => setFiles(files.filter((_, j) => j !== i))} className="text-gray-400 hover:text-red-600">✕</button>
                </span>
              </li>
            ))}
          </ul>
        )}

        {msg && <p className={`mt-3 text-sm ${msg.ok ? "text-green-700" : "text-red-600"}`}>{msg.text}</p>}

        <div className="mt-4 flex flex-wrap items-center justify-between gap-3">
          <span className="text-xs text-gray-500">
            {t.account}{" "}
            <Link href={buildLocalizedPath(locale, "/requests")} onClick={() => setOpen(false)} className="font-semibold text-(--brand) underline">
              {t.accountLink}
            </Link>
          </span>
          <button type="submit" disabled={sending} className="rounded-md bg-(--brand) px-6 py-2 text-sm font-bold text-white hover:opacity-90 disabled:opacity-60">
            {sending ? t.sending : t.send}
          </button>
        </div>

        {/* 0271 (Brian 31/12): thông tin liên hệ cuối popup – email chung, số chat theo ngôn ngữ, 7 văn phòng (theo trang Liên Hệ) */}
        <div className="-mx-5 -mb-5 mt-5 rounded-b-xl border-t border-gray-200 bg-gray-50 px-5 pt-3.5 pb-4 sm:-mx-6 sm:-mb-6 sm:px-6">
          <p className="mb-2 text-[11px] font-bold uppercase tracking-wider text-gray-400">{REGIONAL_OFFICES[locale] ?? REGIONAL_OFFICES.en}</p>
          <div className="mb-2.5 flex flex-wrap items-center gap-x-3 gap-y-1 text-[13px] text-[#0a1f44]">
            <a href="mailto:inquiry@cerins.net" className="font-semibold hover:text-(--brand)">✉ inquiry@cerins.net</a>
            {(CHAT_CONTACTS[locale] ?? []).map((c) => (
              <span key={c.kind}>
                <b className="font-semibold">{c.kind === "zalo" ? "Zalo" : c.kind === "whatsapp" ? "WhatsApp" : "WeChat"}</b> {c.display}
              </span>
            ))}
          </div>
          <div className="grid grid-cols-2 gap-x-3 gap-y-2 sm:grid-cols-4">
            {CONTACT_DIRECTORY.map((o, i) => (
              <div key={o.tel} className="min-w-0">
                <div className="truncate text-xs font-semibold text-(--brand)">{(OFFICE_NAMES[locale] ?? OFFICE_NAMES.en)[i]}</div>
                <a href={`tel:${o.tel.replace(/\s/g, "")}`} className="whitespace-nowrap text-xs text-gray-500 hover:text-(--brand)">
                  {o.tel}
                </a>
              </div>
            ))}
          </div>
        </div>
      </form>
    </div>
  );
}
