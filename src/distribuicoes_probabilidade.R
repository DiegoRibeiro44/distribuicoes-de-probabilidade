output_dir <- file.path("outputs")
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

# Gera um grafico da normal padrao com a area de interesse destacada.
plot_normal_area <- function(filename, lower, upper, label) {
  x <- seq(-5, 5, length.out = 1000)
  density_x <- dnorm(x, mean = 0, sd = 1)
  shaded_x <- x[x >= lower & x <= upper]
  shaded_y <- dnorm(shaded_x, mean = 0, sd = 1)

  png(filename = file.path(output_dir, filename), width = 900, height = 600)
  plot(x, density_x, type = "l", lwd = 2, col = "firebrick",
       xlab = "z", ylab = "densidade", main = label)
  polygon(c(lower, shaded_x, upper), c(0, shaded_y, 0),
          col = "gray80", border = NA)
  lines(x, density_x, lwd = 2, col = "firebrick")
  dev.off()
}

# Consolida os principais exemplos numericos do material de distribuicoes.
results <- data.frame(
  scenario = c(
    "binomial_p_x_3_n_5_p_2_3",
    "binomial_p_x_maior_que_zero_n_3_p_1_2",
    "poisson_p_x_2_lambda_1_5",
    "poisson_p_x_2_lambda_9",
    "poisson_p_x_maior_ou_igual_2_lambda_3",
    "poisson_p_x_0_lambda_1_5",
    "normal_p_95_a_135_media_120_dp_10",
    "normal_p_maior_148_media_120_dp_10",
    "normal_p_ate_140_media_120_dp_10",
    "exponencial_p_ate_12_taxa_0_1",
    "exponencial_p_maior_7_taxa_0_1",
    "exponencial_p_entre_7_e_12_taxa_0_1",
    "binomial_com_chegada_exponencial_5_itens_40_min"
  ),
  value = c(
    dbinom(3, size = 5, prob = 2 / 3),
    1 - dbinom(0, size = 3, prob = 1 / 2),
    dpois(2, lambda = 1.5),
    dpois(2, lambda = 9),
    1 - (dpois(0, lambda = 3) + dpois(1, lambda = 3)),
    dpois(0, lambda = 1.5),
    (0.5 - pnorm(95, mean = 120, sd = 10)) + (pnorm(135, mean = 120, sd = 10) - 0.5),
    1 - pnorm(148, mean = 120, sd = 10),
    pnorm(140, mean = 120, sd = 10),
    pexp(12, rate = 0.1),
    1 - pexp(7, rate = 0.1),
    pexp(12, rate = 0.1) - pexp(7, rate = 0.1),
    1 - dbinom(0, size = 5, prob = pexp(40, rate = 0.0125))
  )
)

write.csv(results, file.path(output_dir, "probability_examples.csv"), row.names = FALSE)

# Recria as tres visualizacoes da distribuicao normal presentes nos exemplos.
plot_normal_area("normal_area_95_135.png", lower = -2.5, upper = 1.5,
                 label = "Area sombreada: valores padronizados entre -2.5 e 1.5")
plot_normal_area("normal_area_acima_148.png", lower = 2.8, upper = 5,
                 label = "Area sombreada: valores padronizados acima de 2.8")
plot_normal_area("normal_area_ate_140.png", lower = -5, upper = 2,
                 label = "Area sombreada: valores padronizados ate 2")

message("Arquivos gerados em: ", normalizePath(output_dir, winslash = "/"))
