#' HSL-kleurenvector voor heatmaps (pheatmap, heatmap, ComplexHeatmap)
#'
#' Geeft een kleurenvector die direct bruikbaar is als \code{color}-argument
#' van \code{\link[pheatmap:pheatmap]{pheatmap::pheatmap}}, \code{stats::heatmap}
#' en andere heatmapfuncties die een vector met kleuren verwachten.
#'
#' @param palette Naam van het palet (zie \code{\link{HSLpalette}}).
#' @param n Aantal kleuren dat uit het palet wordt geïnterpoleerd.
#'   Standaard 256, zodat de gradiënt glad verloopt, zoals bij een continue
#'   schaal. Kies een kleiner getal voor een meer "trappen"-effect.
#' @param direction 1 = originele volgorde, -1 = omgekeerd.
#' @param ... Doorgegeven aan \code{\link[grDevices:colorRamp]{colorRampPalette}}.
#' @return Character-vector met \code{n} kleurcodes.
#' @export
#' @examples
#' \dontrun{
#' library(pheatmap)
#' set.seed(1)
#' m <- matrix(rnorm(200), 20)
#'
#' # Volledig palet als glad verloop:
#' pheatmap(m, color = HSLheat("hslheat1"))
#'
#' # Versimpeld palet:
#' pheatmap(m, color = HSLheat("hslheat2"))
#'
#' # Omgekeerde richting:
#' pheatmap(m, color = HSLheat("hslheat1", direction = -1))
#'
#' # Werkt ook met de overige paletten, bijv. een paarse gradiënt:
#' pheatmap(m, color = HSLheat("purples"))
#'
#' # En met de basis heatmap()-functie:
#' heatmap(m, col = HSLheat("hslheat1"))
#' }
HSLheat <- function(palette = "hslheat1", n = 256, direction = 1, ...) {
  pal <- palette_gen_c(palette = palette, direction = direction, ...)
  pal(n)
}