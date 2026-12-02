import { getDefaultHeroImage } from "@/src/lib/mockRepository";
import HeroSlides from "./HeroSlides";

interface PageHeroProps {
  title: string;
  subtitle?: string;
  breadcrumb?: string;
  image?: string | null;
  /** Show the title in capitals (certification country pages) */
  upper?: boolean;
}

export default async function PageHero({ title, subtitle, breadcrumb, image, upper }: PageHeroProps) {
  const bg = image && image.length > 0 ? image : await getDefaultHeroImage();
  // Several images separated by "|" (or new lines) = sliding banner.
  const slides = bg.split(/\s*\|\s*|\n+/).map((s) => s.trim()).filter(Boolean);

  return (
    <div
      className="relative flex items-center overflow-hidden"
      style={{ height: "20vh", minHeight: "140px" }}
    >
      {slides.length > 1 ? (
        <HeroSlides images={slides} />
      ) : (
        <div
          className="hero-zoom absolute inset-0 bg-cover bg-center"
          style={{ backgroundImage: `url('${slides[0] ?? bg}')` }}
        />
      )}
      {slides.length > 1 ? (
        // Sliding photos: soft dark shadow on the left only, so the photos keep their own colours.
        <div className="absolute inset-0 bg-gradient-to-r from-black/45 via-black/15 to-transparent" />
      ) : (
        <>
          <div className="absolute inset-0 bg-gradient-to-r from-(--brand)/95 via-(--brand)/60 to-(--brand)/15" />
          <div className="absolute left-0 top-0 bottom-0 w-1 bg-(--brand)" />
        </>
      )}

      <div className="relative z-10 max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 w-full">
        {breadcrumb && (
          <p className="rise-in text-xs text-(--brand) tracking-widest uppercase font-bold mb-2 flex items-center gap-2">
            <span className="line-grow w-5 h-0.5 bg-(--brand) inline-block" style={{ animationDelay: "0.3s" }} />
            {breadcrumb}
          </p>
        )}
        <h1 style={{ animationDelay: "0.15s", textShadow: slides.length > 1 ? "0 2px 10px rgba(0,0,0,.45)" : undefined }} className={`rise-in text-2xl sm:text-3xl lg:text-4xl font-bold text-white${upper ? " uppercase tracking-wide" : ""}`}>{title}</h1>
        {subtitle && <p className={`rise-in mt-2 ${upper ? "text-base sm:text-lg" : "text-sm"} ${slides.length > 1 ? "text-white/95" : "text-gray-300"}`} style={{ animationDelay: "0.3s", textShadow: slides.length > 1 ? "0 1px 6px rgba(0,0,0,.5)" : undefined }}>{subtitle}</p>}
      </div>
    </div>
  );
}
