"use client";

// Trang Chứng Nhận Sản Phẩm: thanh lọc theo thị trường + lưới thẻ chứng nhận.
import Link from "next/link";
import { useState } from "react";
import type { PcRegion } from "@/src/lib/productCert";

export interface PcCardView {
  id: string;
  code: string;
  region: PcRegion;
  role: string | null;
  roleCert: boolean;
  name: string;
  markets: string;
  desc: string;
  links: { label: string; href: string }[];
}

export default function ProductCertGrid({
  cards,
  all,
  regions,
  roleCert,
  roleConsult,
  roleSupport,
}: {
  cards: PcCardView[];
  all: string;
  regions: Record<PcRegion, string>;
  roleCert: string;
  roleConsult: string;
  roleSupport: string;
}) {
  const [f, setF] = useState<PcRegion | "all">("all");
  const opts: (PcRegion | "all")[] = ["all", "cis", "eu", "asia"];
  return (
    <>
      <nav className="pc-filter">
        <div className="pc-w">
          {opts.map((o) => (
            <button key={o} type="button" className={f === o ? "on" : ""} onClick={() => setF(o)}>
              {o === "all" ? all : regions[o]}
            </button>
          ))}
          <span className="pc-legend">
            <span className="pc-role cert">{roleCert}</span>
            <span className="pc-role">{roleConsult}</span>
            <span className="pc-role">{roleSupport}</span>
          </span>
        </div>
      </nav>
      <section className="pc-sec">
        <div className="pc-w">
          <div className="pc-grid">
            {cards
              .filter((c) => f === "all" || c.region === f)
              .map((c) => (
                <article key={c.id} id={c.id} className="pc-card">
                  <div className="pc-top">
                    <b className="pc-code">{c.code}</b>
                    {c.role && <span className={`pc-role${c.roleCert ? " cert" : ""}`}>{c.role}</span>}
                  </div>
                  <h3>{c.name}</h3>
                  <p className="pc-mk">{c.markets}</p>
                  <p className="pc-d">{c.desc}</p>
                  <div className="pc-ln">
                    {c.links.map((l) => (
                      <Link key={l.href} href={l.href}>
                        {l.label} ›
                      </Link>
                    ))}
                  </div>
                </article>
              ))}
          </div>
        </div>
      </section>
    </>
  );
}
