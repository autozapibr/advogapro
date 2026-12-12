import { Gavel } from "lucide-react";

type Size = "sm" | "sidebar" | "md" | "lg";

const DIMS: Record<Size, { tile: string; text: string }> = {
  sm: { tile: "w-8 h-8", text: "text-base" },
  sidebar: { tile: "w-10 h-10", text: "text-base" },
  md: { tile: "w-11 h-11", text: "text-xl" },
  lg: { tile: "w-14 h-14", text: "text-3xl" },
};

const TILE_BG =
  "linear-gradient(135deg, hsl(26 100% 52%) 0%, hsl(20 92% 55%) 46%, hsl(10 72% 61%) 68%, hsl(250 14% 83%) 100%)";

const TILE_SHADOW =
  "inset 0 1px 0 hsl(0 0% 100% / .30), inset 0 -1px 0 hsl(0 0% 0% / .06), 0 10px 22px -12px hsl(24 100% 50% / .55)";

interface BrandLogoProps {
  size?: Size;
  iconOnly?: boolean;
  className?: string;
}

/**
 * Marca oficial do ecossistema: [ícone] [Nome do app] [Zapi].
 * Tile squircle 22% com gradiente laranja→lavanda e glifo branco a 58%.
 */
export function BrandLogo({ size = "md", iconOnly = false, className = "" }: BrandLogoProps) {
  const dims = DIMS[size];

  return (
    <span className={"inline-flex items-center gap-3 " + className}>
      <span
        className={dims.tile + " inline-flex items-center justify-center rounded-[22%] shrink-0"}
        style={{ background: TILE_BG, boxShadow: TILE_SHADOW }}
      >
        <span className="w-[58%] h-[58%] text-white [&>svg]:w-full [&>svg]:h-full">
          <Gavel strokeWidth={1.7} strokeLinecap="round" strokeLinejoin="round" />
        </span>
      </span>
      {!iconOnly && (
        <span
          className={
            "font-bold tracking-[-0.02em] text-sky-700 dark:text-foreground " + dims.text
          }
          style={{ fontFamily: "Inter, system-ui, sans-serif" }}
        >
          Advoga <span className="text-primary">Zapi</span>
        </span>
      )}
    </span>
  );
}

export default BrandLogo;
