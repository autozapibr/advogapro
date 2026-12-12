/**
 * BrandLogo — padrão oficial do Ecossistema AutoZapi (SPEC 27/11/2026).
 *
 * Fonte da verdade: skill `autozapi-design` → references/style_autozapi.md §6.
 * Montagem: [ícone] {App} Zapi
 * - tile VERDE #25D366, raio 22%, glifo branco a 58%
 * - nome do app: BRANCO no dark, PRETO no light
 * - "Zapi": #25D366 no dark, #15803D no light (verde claro não tem contraste sobre branco)
 * - fonte: Inter 700 (só no logo)
 *
 * Uso: <BrandLogo appName="Social" icon={<Users />} size="md" />
 */
import type { ReactNode } from "react";

const DIMS = {
  sm: { tile: 32, icon: 0.58, text: "text-base" },   // sidebar / compacto
  md: { tile: 44, icon: 0.58, text: "text-xl" },     // header
  lg: { tile: 56, icon: 0.58, text: "text-3xl" },    // auth
};

export function BrandLogo({
  appName,
  icon,
  size = "md",
  subtitle,
  className = "",
}: {
  appName: string;
  icon: ReactNode;
  size?: "sm" | "md" | "lg";
  subtitle?: string;
  className?: string;
}) {
  const dims = DIMS[size];

  return (
    <div className={"flex items-center gap-2 md:gap-3 " + className}>
      <span
        aria-hidden="true"
        className="inline-flex items-center justify-center shrink-0"
        style={{
          width: dims.tile,
          height: dims.tile,
          borderRadius: "22%",
          background: "#25D366",
          boxShadow: "inset 0 1px 0 hsl(0 0% 100% / .22)",
        }}
      >
        <span
          className="inline-flex items-center justify-center text-white [&>svg]:block [&>svg]:w-full [&>svg]:h-full"
          style={{ width: dims.tile * dims.icon, height: dims.tile * dims.icon }}
        >
          {icon}
        </span>
      </span>
      <span className="flex flex-col leading-none">
        <span
          className={"font-bold tracking-[-0.02em] text-foreground dark:text-white " + dims.text}
          style={{ fontFamily: "Inter, system-ui, sans-serif" }}
        >
          {appName}{" "}
          <span className="text-[#15803d] dark:text-[#25d366]">Zapi</span>
        </span>
        {subtitle && <span className="text-xs text-muted-foreground mt-1">{subtitle}</span>}
      </span>
    </div>
  );
}
