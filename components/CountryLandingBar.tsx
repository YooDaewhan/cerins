"use client";

import { openContact } from "@/components/ContactModal";

interface Props {
  sections: { id: string; label: string }[];
  phone?: string;
  quoteLabel: string;
  onThisPage: string;
  needAdvice: string;
}

/** Dưới banner trang nước dạng landing: thẻ điện thoại / báo giá + thanh "Trên trang này" bám khi cuộn. */
export default function CountryLandingBar({ sections, phone, quoteLabel, onThisPage, needAdvice }: Props) {
  return (
    <>
      <div className="cl-tabbar">
        <div className="cl-tab">
          {phone && (
            <>
              <a href={`tel:${phone.replace(/\s+/g, "")}`}>☎ {phone}</a>
              <span aria-hidden>|</span>
            </>
          )}
          <button type="button" onClick={() => openContact()}>
            ✉ {quoteLabel}
          </button>
        </div>
      </div>
      <nav className="cl-otp" aria-label={onThisPage}>
        <div className="cl-otp-in">
          <span className="cl-otp-label">{onThisPage}</span>
          <div className="cl-otp-links">
            {sections.map((s) => (
              <a key={s.id} href={`#${s.id}`}>
                {s.label}
              </a>
            ))}
          </div>
          <button type="button" className="cl-otp-cta" onClick={() => openContact()}>
            {needAdvice}
          </button>
        </div>
      </nav>
    </>
  );
}
