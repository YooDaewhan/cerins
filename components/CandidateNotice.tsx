import type { ConsentText } from "@/src/lib/candidateConsent";

// 0135: nội dung Thông Báo Xử Lý Dữ Liệu Cá Nhân Ứng Viên – dùng cho trang /careers/privacy và cửa sổ đồng ý.
export default function CandidateNotice({ t, compact = false }: { t: ConsentText; compact?: boolean }) {
  return (
    <div className={"pdn" + (compact ? " pdn-sm" : "")}>
      <p className="pdn-lead">{t.lead}</p>
      {t.sections.map((s, i) => {
        const bullets = s.body.filter((b) => b.startsWith("• "));
        const paras = s.body.filter((b) => !b.startsWith("• "));
        return (
          <section key={s.title}>
            <h2>
              <span>{i + 1}</span>
              {s.title}
            </h2>
            {paras.length > 0 && <p>{paras[0]}</p>}
            {bullets.length > 0 && (
              <ul>
                {bullets.map((b) => (
                  <li key={b}>{b.slice(2)}</li>
                ))}
              </ul>
            )}
            {s.consents && (
              <ul className="pdn-cons">
                {s.consents.map((c) => (
                  <li key={c.title}>
                    <b>{c.title}</b>
                    <em className={c.required ? "req" : "opt"}>{c.tag}</em>
                    <br />
                    {c.text}
                  </li>
                ))}
              </ul>
            )}
            {paras.slice(1).map((p) => (
              <p key={p}>{p}</p>
            ))}
            {s.box && <div className="pdn-box">{s.box}</div>}
          </section>
        );
      })}
      {t.effective && <p className="pdn-meta">{t.effective}</p>}
    </div>
  );
}
