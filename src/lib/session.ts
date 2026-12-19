import { createHmac, timingSafeEqual } from "node:crypto";
import { cookies } from "next/headers";

// 0182: the session cookie is signed. Value = "<userId>.<expiresAt>.<hmac>", HMAC-SHA256 with SESSION_SECRET (.env, >= 32 chars).
// Before 0182 the cookie held only the user id, so anyone could edit it and act as another user.
// Without a valid secret nobody is logged in (fail closed). Changing the secret logs everyone out.

const COOKIE_NAME = "cerins_uid";
const MAX_AGE = 60 * 60 * 24 * 7;

function isSecureCookie(): boolean {
  if (process.env.COOKIE_SECURE === "true") return true;
  if (process.env.COOKIE_SECURE === "false") return false;
  return process.env.NODE_ENV === "production";
}

function secret(): string | null {
  const s = process.env.SESSION_SECRET ?? "";
  if (s.length >= 32) return s;
  console.error("[session] SESSION_SECRET is missing or shorter than 32 characters – login disabled");
  return null;
}

function sign(payload: string, key: string): string {
  return createHmac("sha256", key).update(payload).digest("base64url");
}

export async function setSessionUserId(userId: number): Promise<void> {
  const key = secret();
  if (!key) throw new Error("SESSION_SECRET not configured");
  const exp = Math.floor(Date.now() / 1000) + MAX_AGE;
  const payload = `${userId}.${exp}`;
  const store = await cookies();
  store.set(COOKIE_NAME, `${payload}.${sign(payload, key)}`, {
    httpOnly: true,
    sameSite: "lax",
    secure: isSecureCookie(),
    path: "/",
    maxAge: MAX_AGE,
  });
}

export async function getSessionUserId(): Promise<number | null> {
  const store = await cookies();
  const raw = store.get(COOKIE_NAME)?.value;
  if (!raw) return null;
  const key = secret();
  if (!key) return null;
  const parts = raw.split(".");
  if (parts.length !== 3) return null;
  const [idStr, expStr, sig] = parts;
  const expected = Buffer.from(sign(`${idStr}.${expStr}`, key));
  const given = Buffer.from(sig);
  if (given.length !== expected.length || !timingSafeEqual(given, expected)) return null;
  const exp = Number(expStr);
  if (!Number.isFinite(exp) || exp < Math.floor(Date.now() / 1000)) return null;
  const id = Number(idStr);
  return Number.isInteger(id) && id > 0 ? id : null;
}

export async function clearSession(): Promise<void> {
  const store = await cookies();
  store.delete(COOKIE_NAME);
}
