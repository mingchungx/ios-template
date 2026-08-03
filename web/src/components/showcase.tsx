import Image from "next/image";

/**
 * Screenshots and feature cards.
 *
 * Drop your App Store screenshots into `web/public/` and list them here — the
 * grid renders only when there is something in `shots`, so the section stays
 * presentable before you have art. Sizes are the 6.7" screenshot dimensions;
 * `next/image` needs them because a static export has no optimization server.
 */
const shots: { src: string; alt: string }[] = [
  // { src: "/screenshot_1.png", alt: "…" },
  // { src: "/screenshot_2.png", alt: "…" },
  // { src: "/screenshot_3.png", alt: "…" },
];

const features = [
  {
    title: "First thing it does",
    body: "One or two sentences, in the user's language, about what this gets them. Concrete beats clever.",
  },
  {
    title: "Second thing",
    body: "Cut this card if the app really only does one thing. Three is a rhythm, not a requirement.",
  },
  {
    title: "Third thing",
    body: "The one that makes someone who was on the fence download it.",
  },
];

export function Showcase() {
  return (
    <section id="how" className="mx-auto w-full max-w-6xl px-6 py-20 md:py-28">
      <h2 className="text-balance text-center font-display text-4xl italic leading-tight sm:text-5xl">
        A headline for the middle of the page.
      </h2>
      <p className="mx-auto mt-5 max-w-lg text-pretty text-center text-base text-subtle">
        A sentence expanding on it. What the screenshots below are showing, and
        why it matters.
      </p>

      {shots.length > 0 && (
        <div className="mt-16 grid items-start gap-8 sm:grid-cols-3">
          {shots.map((shot, index) => (
            <div
              key={shot.src}
              className={`overflow-hidden rounded-[var(--radius-card)] leading-none shadow-2xl shadow-ink/15 transition duration-500 hover:-translate-y-1.5 ${
                index === 1 ? "sm:mt-10" : ""
              }`}
            >
              <Image
                src={shot.src}
                alt={shot.alt}
                width={1284}
                height={2778}
                className="h-auto w-full"
                priority={index === 0}
              />
            </div>
          ))}
        </div>
      )}

      <div
        className={`grid gap-6 md:grid-cols-3 ${
          shots.length > 0 ? "mt-24" : "mt-16"
        }`}
      >
        {features.map((feature) => (
          <div
            key={feature.title}
            className="glass rounded-[var(--radius-card)] p-7"
          >
            <h3 className="font-display text-2xl italic">{feature.title}</h3>
            <p className="mt-3 text-sm leading-relaxed text-subtle">
              {feature.body}
            </p>
          </div>
        ))}
      </div>
    </section>
  );
}
