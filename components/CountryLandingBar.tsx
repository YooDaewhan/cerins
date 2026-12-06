"use client";

import { openContact } from "@/components/ContactModal";

interface Props {
  sections: { id: string; label: string }[];
  phone?: string;
  quoteLabel: string;
  title: string;
  needAdvice: string;
  ready: string;
  tagline: string;
}

/** Trang nước dạng landing: dải đỏ "Sẵn sàng bắt đầu?" ngay dưới banner (thay dải cuối trang),
 *  thanh bám khi cuộn (tên nước + các mục) và nút "Cần Tư Vấn?" nổi cạnh Zalo/WhatsApp. */
export default function CountryLandingBar({ sections, phone, quoteLabel, title, needAdvice, ready, tagline }: Props) {
  return (
    <>
      <div className="cl-cta">
        <div className="cl-cta-in">
          <div>
            <span className="k">{ready}</span>
            <b>
              {tagline} <span>CERINS</span>
            </b>
          </div>
          <div className="cl-cta-act">
            {phone && (
              <a className="cl-cta-tel" href={`tel:${phone.replace(/\s+/g, "")}`}>
                ☎ {phone}
              </a>
            )}
            <button type="button" className="cl-cta-q" onClick={() => openContact()}>
              {quoteLabel}
            </button>
          </div>
        </div>
      </div>
      <nav className="cl-otp" aria-label={title}>
        <div className="cl-otp-in">
          <span className="cl-otp-label">{title}</span>
          <div className="cl-otp-links">
            {sections.map((s) => (
              <a key={s.id} href={`#${s.id}`}>
                {s.label}
              </a>
            ))}
          </div>
        </div>
      </nav>
      <button type="button" className="cl-float" onClick={() => openContact()}>
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" aria-hidden>
          <path d="M21 12a8 8 0 0 1-11.6 7.1L4 20l1-4.6A8 8 0 1 1 21 12z" />
        </svg>
        {needAdvice}
      </button>
    </>
  );
}
