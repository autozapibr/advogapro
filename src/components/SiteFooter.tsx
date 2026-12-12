/**
 * Footer canônico do Ecossistema AutoZapi (styles_autozapi.md §5).
 * Sempre último filho de uma coluna — nunca dentro de flex em linha.
 */
export function SiteFooter({ compact = false }: { compact?: boolean }) {
  return (
    <footer
      className={
        "mt-auto w-full border-t border-border/60 px-4 text-center text-xs text-muted-foreground " +
        (compact ? "py-4" : "py-6")
      }
      style={{ paddingBottom: "calc(env(safe-area-inset-bottom) + 12px)" }}
    >
      <p>Ecossistema AutoZapi ® 2026 Todos os direitos reservados.</p>
      <p className="mt-1">
        Feito com ❤️ por{" "}
        <a
          href="https://levelupconsultor.com.br"
          target="_blank"
          rel="noopener noreferrer"
          className="font-medium text-primary hover:underline"
        >
          LevelUP
        </a>{" "}
        AI, Automações e Desenvolvimento
      </p>
    </footer>
  );
}

export default SiteFooter;
