import { site } from "@/lib/site";
import { DownloadButton } from "./download-button";

/**
 * The top of the page: name, promise, CTA. Deliberately plain — the interesting
 * hero is the one you build for your own app (an interactive demo of the thing
 * it does beats a screenshot). Replace this wholesale when you have one.
 */
export function Hero() {
  return (
    <section className="mx-auto w-full max-w-3xl px-6 pt-28 pb-20 text-center sm:pt-36">
      <h1 className="text-balance font-display text-5xl italic leading-[1.05] sm:text-7xl">
        {site.name}
      </h1>

      <p className="mx-auto mt-7 max-w-xl text-pretty text-lg leading-relaxed text-subtle">
        {site.tagline}
      </p>

      <div className="mt-10 flex justify-center">
        <DownloadButton />
      </div>
    </section>
  );
}
