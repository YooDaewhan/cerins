// Structured layouts for the About (Giới Thiệu) pages. Text comes from src/lib/aboutContent.ts.
import type { LocaleCode } from "@/src/lib/types";
import {
  ABOUT_IMAGES,
  ACCR_CARDS,
  COMPLIANCE_EMAIL,
  COMPLIANCE_HOTLINE,
  aboutContent,
} from "@/src/lib/aboutContent";
import { buildLocalizedPath } from "@/src/lib/i18n";
import { TIMELINE, timelineText } from "@/src/lib/companyTimeline";

/* ── Small icons (stroke, currentColor) ── */
const P = { fill: "none", stroke: "currentColor", strokeWidth: 2, strokeLinecap: "round", strokeLinejoin: "round" } as const;
function Icon({ name }: { name: string }) {
  const paths: Record<string, React.ReactNode> = {
    star: <path {...P} d="M12 2l2.9 6.3 6.9.7-5.2 4.6 1.5 6.8L12 17l-6.1 3.4 1.5-6.8L2.2 9l6.9-.7z" />,
    lock: (
      <>
        <rect {...P} x="5" y="11" width="14" height="10" rx="2" />
        <path {...P} d="M8 11V8a4 4 0 018 0v3" />
      </>
    ),
    clock: (
      <>
        <circle {...P} cx="12" cy="13" r="8" />
        <path {...P} d="M12 9v4l3 2M9 2h6" />
      </>
    ),
    scale: <path {...P} d="M12 3v18M5 21h14M6 7h12M6 7l-3 7a3 3 0 006 0zM18 7l-3 7a3 3 0 006 0z" />,
    shield: <path {...P} d="M12 3l7 3v5c0 4.5-3 8.3-7 10-4-1.7-7-5.5-7-10V6l7-3zM9 12l2 2 4-4" />,
    swap: <path {...P} d="M7 7h10M7 7l3-3M7 7l3 3M17 17H7M17 17l-3-3M17 17l-3 3" />,
    ban: (
      <>
        <circle {...P} cx="12" cy="12" r="9" />
        <path {...P} d="M5.6 5.6l12.8 12.8" />
      </>
    ),
    mega: <path {...P} d="M3 11v2l13 5V6L3 11zM16 9a3 3 0 010 6" />,
    helmet: <path {...P} d="M4 15a8 8 0 0116 0v2H4zM10 7V5h4v2" />,
  };
  return (
    <svg viewBox="0 0 24 24" className="ab-ico" aria-hidden>
      {paths[name]}
    </svg>
  );
}

/** Hồ sơ năng lực: catalog nằm ở tab Tài Liệu của trang Thư Viện (0087) – ở đây chỉ còn link. */
export function AboutDocsBox({ locale }: { locale: LocaleCode }) {
  const t = aboutContent(locale);
  return (
    <div className="ab-docs">
      <a href={buildLocalizedPath(locale, "/library") + "?tab=docs"} className="ab-docs-a ab-docs-link">
        <span>{t.docsTitle}</span>
        <span aria-hidden>›</span>
      </a>
    </div>
  );
}

export function AboutIntro({ locale }: { locale: LocaleCode }) {
  const t = aboutContent(locale);
  return (
    <div className="ab-txt">
      {t.intro.map((p, i) => (
        <p key={i} dangerouslySetInnerHTML={{ __html: p }} />
      ))}
      <CompanyTimeline locale={locale} />
    </div>
  );
}

/** 0094: dòng thời gian các mốc thành lập (vòng tròn vàng / xanh đậm nối bằng mũi tên). */
function CompanyTimeline({ locale }: { locale: LocaleCode }) {
  const t = timelineText(locale);
  return (
    <section className="ctl" aria-label={t.title}>
      <h2 className="ab-h2">{t.title}</h2>
      <ol className="ctl-list">
        {TIMELINE.map((m, i) => (
          <li key={m.key} className={i % 2 ? "ctl-b" : "ctl-a"}>
            <div className="ctl-ring">
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img src={`/flags/${m.flag}.svg`} alt="" width={60} height={40} />
            </div>
            <div className="ctl-tx">
              <b className="ctl-year">{m.year}</b>
              <span className="ctl-name">{t.names[m.key]}</span>
            </div>
          </li>
        ))}
      </ol>
    </section>
  );
}

export function AboutVision({ locale }: { locale: LocaleCode }) {
  const v = aboutContent(locale).vision;
  const mIcons = ["star", "lock", "clock", "scale"];
  return (
    <div className="ab-txt">
      <div className="ab-band" style={{ backgroundImage: `linear-gradient(90deg,rgba(40,40,30,.88),rgba(40,40,30,.45)),url(${ABOUT_IMAGES.vision})` }}>
        <div className="ab-band-label">{v.visionLabel}</div>
        <p className="ab-band-text">{v.vision}</p>
      </div>

      <h2 className="ab-h2">{v.missionTitle}</h2>
      <p className="ab-lead">{v.missionLead}</p>
      <div className="ab-grid2">
        {v.mission.map(([title, text], i) => (
          <div key={i} className="ab-card ab-card-row">
            <Icon name={mIcons[i]} />
            <div>
              <h3 className="ab-h3">{title}</h3>
              <p>{text}</p>
            </div>
          </div>
        ))}
      </div>

      <h2 className="ab-h2">{v.principlesTitle}</h2>
      <p className="ab-lead">{v.principlesLead}</p>
      <div className="ab-grid3">
        {v.principles.map(([title, text], i) => (
          <article key={i} className="ab-photo">
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img src={ABOUT_IMAGES.principles[i]} alt="" loading="lazy" />
            <h3 className="ab-h3 ab-bar">{title}</h3>
            <p>{text}</p>
          </article>
        ))}
      </div>

      <div className="ab-soft">
        <div className="ab-soft-label">{v.philosophyTitle}</div>
        <blockquote className="ab-quote">“{v.slogan}”</blockquote>
        <p>{v.philosophyLead}</p>
        <ol className="ab-num">
          {v.training.map(([title, text], i) => (
            <li key={i}>
              <i>{i + 1}</i>
              <span>
                <b>{title}:</b> {text}
              </span>
            </li>
          ))}
        </ol>
      </div>
    </div>
  );
}

export function AboutEthics({ locale }: { locale: LocaleCode }) {
  const e = aboutContent(locale).ethics;
  const icons = ["shield", "swap", "lock", "ban", "mega", "helmet"];
  return (
    <div className="ab-txt">
      <div className="ab-band ab-band-quote" style={{ backgroundImage: `linear-gradient(90deg,rgba(40,40,30,.92),rgba(40,40,30,.6)),url(${ABOUT_IMAGES.ethics})` }}>
        <p className="ab-band-text">{e.quote}</p>
      </div>

      <h2 className="ab-h2">{e.programTitle}</h2>
      <p>{e.programLead}</p>
      <div className="ab-grid3 ab-grid3-cards">
        {e.principles.map(([title, text], i) => (
          <div key={i} className="ab-card">
            <Icon name={icons[i]} />
            <h3 className="ab-h3">{title}</h3>
            <p>{text}</p>
          </div>
        ))}
      </div>
      <p>{e.programAfter}</p>

      <div className="ab-grid2 ab-mt">
        <div className="ab-soft">
          <h3 className="ab-h3 ab-soft-h">{e.committeeTitle}</h3>
          <p>{e.committeeLead}</p>
          <ul className="ab-ul">
            {e.committee.map((c, i) => (
              <li key={i}>{c}</li>
            ))}
          </ul>
        </div>
        <div className="ab-soft">
          <h3 className="ab-h3 ab-soft-h">{e.sanctionsTitle}</h3>
          {e.sanctions.map((s, i) => (
            <p key={i}>{s}</p>
          ))}
        </div>
      </div>

      <div className="ab-report">
        <div>
          <h3 className="ab-h3">{e.reportTitle}</h3>
          <p>{e.report}</p>
        </div>
        <div className="ab-report-btns">
          <a href={`mailto:${COMPLIANCE_EMAIL}`} className="ab-btn">✉ {COMPLIANCE_EMAIL}</a>
          <a href={`tel:${COMPLIANCE_HOTLINE.replace(/\s/g, "")}`} className="ab-btn ab-btn-o">
            ☎ {e.hotline}: {COMPLIANCE_HOTLINE}
          </a>
        </div>
      </div>
    </div>
  );
}

// Biểu tượng tạm cho ô chưa có logo (0097) – thay bằng ảnh khi có.
const ACCR_ICON: Record<string, React.ReactNode> = {
  "GOST UZ": <><path d="M12 3l7 3v5c0 4.5-3 8.3-7 10-4-1.7-7-5.5-7-10V6z" /><path d="M8.5 12l2.5 2.5 4.5-5" /></>,
  LAB: <><path d="M9 3h6M10 3v6L4.5 19a1.5 1.5 0 0 0 1.3 2h12.4a1.5 1.5 0 0 0 1.3-2L14 9V3" /><path d="M7 15h10" /></>,
  ISE: <><path d="M4 18h16M6 18v-2a6 6 0 0 1 12 0v2" /><path d="M10 10V6h4v4" /></>,
};

export function AboutAccreditation({ locale }: { locale: LocaleCode }) {
  const a = aboutContent(locale).accr;
  const cards = ACCR_CARDS.map((c, i) => ({ ...c, i }));
  const group = (g: "cert" | "insp") => (
    <div className={`ab-grid2 acc-sec-${g}`}>
      {cards
        .filter((c) => c.group === g)
        .map((c) => {
          const std = a.stds[c.i] ?? c.std;
          return (
            <div key={c.i} className="ab-card ab-card-row">
              {(() => {
                const inner = c.logo ? (
                  // eslint-disable-next-line @next/next/no-img-element
                  <img src={c.logo} alt="" loading="lazy" />
                ) : (
                  <>
                    {c.badge && ACCR_ICON[c.badge] && (
                      <svg viewBox="0 0 24 24" aria-hidden>{ACCR_ICON[c.badge]}</svg>
                    )}
                    <span>{c.badge}</span>
                  </>
                );
                return c.site ? (
                  <a href={c.site} target="_blank" rel="noopener noreferrer" className="ab-logo">{inner}</a>
                ) : (
                  <div className="ab-logo">{inner}</div>
                );
              })()}
              <div>
                <h3 className="ab-h3">{a.names[c.i]}</h3>
                {std && <div className="ab-std">{std}</div>}
                <p>{a.scopes[c.i]}</p>
                {c.countries.length > 0 && (
                  <div className="ab-tags">
                    {c.countries.map((k) => (
                      <span key={k}>{a.countries[k]}</span>
                    ))}
                  </div>
                )}
                {c.site && (
                  <a href={c.site} target="_blank" rel="noopener noreferrer" className="ab-more">
                    {c.site.replace(/^https?:\/\/(www\.)?/, "")} ↗
                  </a>
                )}
                {c.certificate && (
                  <a href={c.certificate} target="_blank" rel="noopener" className="ab-more">
                    PDF ↗
                  </a>
                )}
              </div>
            </div>
          );
        })}
    </div>
  );
  return (
    <div className="ab-txt acc">
      <p>{a.intro}</p>
      <h2 className="ab-h2 acc-sec-cert">{a.certTitle}</h2>
      {group("cert")}
      <h2 className="ab-h2 acc-sec-insp">{a.inspTitle}</h2>
      {group("insp")}
      <div className="ab-commit">{a.commitment}</div>
    </div>
  );
}
