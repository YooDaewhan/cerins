"use client";

// 0259: danh sách Công Cụ Tra Cứu – tìm kiếm, lọc thị trường, xem kiểu Thẻ hoặc Bảng (Brian 30/12). Nhớ kiểu xem trong localStorage.
import { useEffect, useMemo, useState } from "react";
import Link from "next/link";
import ToolIcon from "@/components/ToolIcon";
import type { ToolIcon as IconKey, ToolMarket } from "@/src/lib/tools";

export interface ToolCardData {
  slug: string;
  href: string;
  icon: IconKey;
  market: ToolMarket;
  marketLabel: string;
  name: string;
  desc: string;
  updated: string;
  isNew: boolean;
}

interface Props {
  tools: ToolCardData[];
  markets: { key: ToolMarket; label: string }[];
  t: { search: string; all: string; cards: string; table: string; colTool: string; colMarket: string; colUpdated: string; updated: string; open: string; isNew: string; empty: string };
}

const KEY = "cerins-tools-view";
const norm = (s: string) => s.toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/đ/g, "d");

export default function ToolsBrowser({ tools, markets, t }: Props) {
  const [view, setView] = useState<"cards" | "table">("cards");
  const [q, setQ] = useState("");
  const [mk, setMk] = useState<ToolMarket | "">("");

  useEffect(() => {
    try {
      if (localStorage.getItem(KEY) === "table") setView("table");
    } catch {}
  }, []);
  const pick = (v: "cards" | "table") => {
    setView(v);
    try {
      localStorage.setItem(KEY, v);
    } catch {}
  };

  const list = useMemo(() => {
    const k = norm(q.trim());
    return tools.filter((x) => (!mk || x.market === mk) && (!k || norm(`${x.name} ${x.desc} ${x.marketLabel}`).includes(k)));
  }, [tools, q, mk]);

  const chip = (m: ToolMarket, label: string) => <span className={`ct-mk${m === "global" ? " g" : ""}`}>{label}</span>;
  const btn = (x: ToolCardData) => (
    <Link className="ct-btn" href={x.href}>
      {t.open} <span aria-hidden="true">›</span>
    </Link>
  );

  return (
    <>
      <div className="ct-bar">
        <label className="ct-search">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true">
            <circle cx="11" cy="11" r="7" />
            <path d="m20 20-3.5-3.5" />
          </svg>
          <input type="search" value={q} onChange={(e) => setQ(e.target.value)} placeholder={t.search} aria-label={t.search} />
        </label>
        {markets.length > 1 && (
          <div className="ct-chips">
            <button type="button" className={`ct-chip${mk === "" ? " on" : ""}`} aria-pressed={mk === ""} onClick={() => setMk("")}>
              {t.all}
            </button>
            {markets.map((m) => (
              <button key={m.key} type="button" className={`ct-chip${mk === m.key ? " on" : ""}`} aria-pressed={mk === m.key} onClick={() => setMk(m.key)}>
                {m.label}
              </button>
            ))}
          </div>
        )}
        <div className="ct-view" role="group">
          <button type="button" className={view === "cards" ? "on" : ""} aria-pressed={view === "cards"} onClick={() => pick("cards")}>
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" aria-hidden="true">
              <rect x="3" y="3" width="7" height="7" rx="1" />
              <rect x="14" y="3" width="7" height="7" rx="1" />
              <rect x="3" y="14" width="7" height="7" rx="1" />
              <rect x="14" y="14" width="7" height="7" rx="1" />
            </svg>
            {t.cards}
          </button>
          <button type="button" className={view === "table" ? "on" : ""} aria-pressed={view === "table"} onClick={() => pick("table")}>
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true">
              <path d="M8 6h13M8 12h13M8 18h13M3 6h.01M3 12h.01M3 18h.01" />
            </svg>
            {t.table}
          </button>
        </div>
      </div>

      {list.length === 0 ? (
        <p className="ct-empty">{t.empty}</p>
      ) : view === "cards" ? (
        <div className="ct-grid">
          {list.map((x) => (
            <div key={x.slug} className="ct-card">
              {x.isNew && <span className="ct-new">{t.isNew}</span>}
              <div className="ct-top">
                <div className="ct-ic">
                  <ToolIcon k={x.icon} />
                </div>
                {chip(x.market, x.marketLabel)}
              </div>
              <h2 className="ct-name">
                <Link href={x.href}>{x.name}</Link>
              </h2>
              <p className="ct-desc">{x.desc}</p>
              <div className="ct-foot">
                <span className="ct-date">
                  {t.updated}: {x.updated}
                </span>
                {btn(x)}
              </div>
            </div>
          ))}
        </div>
      ) : (
        <table className="ct-tbl">
          <thead>
            <tr>
              <th>{t.colTool}</th>
              <th>{t.colMarket}</th>
              <th>{t.colUpdated}</th>
              <th>
                <span className="sr-only">{t.open}</span>
              </th>
            </tr>
          </thead>
          <tbody>
            {list.map((x) => (
              <tr key={x.slug}>
                <td className="c1">
                  <div className="ct-tn">
                    <div className="ct-ic">
                      <ToolIcon k={x.icon} />
                    </div>
                    <div>
                      <b>
                        <Link href={x.href}>{x.name}</Link>
                        {x.isNew && <span className="ct-new ct-new-in">{t.isNew}</span>}
                      </b>
                      <small>{x.desc}</small>
                    </div>
                  </div>
                </td>
                <td className="c2">{chip(x.market, x.marketLabel)}</td>
                <td className="c3">
                  <span className="ct-date">{x.updated}</span>
                </td>
                <td className="c4">{btn(x)}</td>
              </tr>
            ))}
          </tbody>
        </table>
      )}
    </>
  );
}
