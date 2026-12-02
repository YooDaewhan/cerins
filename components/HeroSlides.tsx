/**
 * Banner background: a strip of photos moving slowly from right to left, looping.
 * Each photo is shown whole at the banner height (scaled down, never enlarged), so it stays sharp.
 * Used by PageHero when hero_image holds more than one URL separated by "|".
 */
export default function HeroSlides({ images }: { images: string[] }) {
  const list = [...images, ...images]; // two copies so the loop has no gap
  return (
    <div className="absolute inset-0 overflow-hidden">
      <div
        className="hero-marquee flex h-full w-max"
        style={{ animationDuration: `${images.length * 14}s` }}
      >
        {list.map((src, k) => (
          // eslint-disable-next-line @next/next/no-img-element
          <img
            key={`${src}-${k}`}
            src={src}
            alt=""
            aria-hidden
            className="h-full w-auto max-w-none object-cover"
            loading={k < images.length ? "eager" : "lazy"}
          />
        ))}
      </div>
    </div>
  );
}
