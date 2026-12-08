"use client";

import { useCallback, useEffect, useState } from "react";

// 0135: tra mã đồng ý ứng viên (CV-XXXXXX) – HR đối chiếu mã trong email/tin nhắn gửi CV.
interface Row {
  code: string;
  locale: string;
  channel: string;
  agree_review: number;
  agree_keep: number;
  agree_transfer: number;
  notice_version: string;
  created_at: string;
}

const yn = (v: number) => (v ? "Có" : "Không");

export default function ConsentsAdminClient() {
  const [q, setQ] = useState("");
  const [rows, setRows] = useState<Row[] | null>(null);
  const [err, setErr] = useState(false);

  const load = useCallback(async (query: string) => {
    setErr(false);
    try {
      const r = await fetch(`/api/admin/candidate-consents${query ? `?q=${encodeURIComponent(query)}` : ""}`, { cache: "no-store" });
      if (!r.ok) throw new Error();
      setRows(((await r.json()) as { rows: Row[] }).rows);
    } catch {
      setErr(true);
    }
  }, []);

  useEffect(() => {
    void load("");
  }, [load]);

  return (
    <div className="mt-10 rounded-lg border border-gray-200 bg-white p-5">
      <h3 className="text-base font-semibold text-gray-800">Đồng Ý Xử Lý Dữ Liệu Của Ứng Viên</h3>
      <p className="mt-1 text-sm text-gray-500">
        Mỗi dòng = một lần ứng viên bấm đồng ý trên trang Tuyển Dụng. Tìm mã ghi trong email/tin nhắn gửi CV. Không có mã hợp lệ → hỏi lại ứng viên, chưa xem CV.
      </p>
      <form
        className="mt-3 flex gap-2"
        onSubmit={(e) => {
          e.preventDefault();
          void load(q);
        }}
      >
        <input value={q} onChange={(e) => setQ(e.target.value)} placeholder="CV-XXXXXX" className="w-56 rounded border border-gray-300 px-3 py-1.5 text-sm font-mono" />
        <button className="rounded bg-(--brand) px-4 py-1.5 text-sm font-semibold text-white">Tìm</button>
      </form>
      {err && <p className="mt-3 text-sm text-red-600">Không tải được danh sách.</p>}
      {rows && (
        <div className="mt-4 overflow-x-auto">
          <table className="w-full text-sm">
            <thead>
              <tr className="border-b text-left text-gray-500">
                <th className="py-2 pr-4">Mã</th>
                <th className="py-2 pr-4">Thời điểm</th>
                <th className="py-2 pr-4">Kênh</th>
                <th className="py-2 pr-4">Xem xét CV</th>
                <th className="py-2 pr-4">Lưu 12 tháng</th>
                <th className="py-2 pr-4">Chuyển Hàn Quốc</th>
                <th className="py-2 pr-4">Ngôn ngữ / bản</th>
              </tr>
            </thead>
            <tbody>
              {rows.length === 0 && (
                <tr>
                  <td colSpan={7} className="py-3 text-gray-400">
                    Chưa có.
                  </td>
                </tr>
              )}
              {rows.map((r) => (
                <tr key={r.code} className="border-b last:border-0">
                  <td className="py-2 pr-4 font-mono font-semibold">{r.code}</td>
                  <td className="py-2 pr-4">{r.created_at}</td>
                  <td className="py-2 pr-4">{r.channel}</td>
                  <td className="py-2 pr-4">{yn(r.agree_review)}</td>
                  <td className="py-2 pr-4">{yn(r.agree_keep)}</td>
                  <td className="py-2 pr-4">{yn(r.agree_transfer)}</td>
                  <td className="py-2 pr-4 text-gray-500">
                    {r.locale} / {r.notice_version}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </div>
  );
}
