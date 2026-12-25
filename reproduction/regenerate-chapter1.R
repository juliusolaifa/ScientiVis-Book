# From the textbook source root:
# Rscript reproduction/regenerate-chapter1.R [output-directory]
library(scientivis)
library(ggplot2)
stopifnot(packageVersion("scientivis")=="0.1.0")
args <- commandArgs(TRUE)
stopifnot(length(args) <= 1L)
output <- if (length(args)) args[[1]] else "regenerated-chapter1"
dir.create(output,showWarnings=FALSE,recursive=TRUE)
vehicle_model <- lm(mpg ~ wt,data=mtcars)
grid <- data.frame(wt=seq(min(mtcars$wt),max(mtcars$wt),length.out=100))
vehicle_predictions <- cbind(grid,as.data.frame(predict(vehicle_model,grid,interval="confidence",level=.95)))
ci <- confint(vehicle_model,"wt",level=.95)
integrity_result <- data.frame(parameter="Vehicle weight",estimate=unname(coef(vehicle_model)["wt"]),
                               lower=unname(ci[1,1]),upper=unname(ci[1,2]))
lines <- readLines("reproduction/chapter1-static-source.md")
starts <- grep("^\\x60{3}\\{r\\}$",lines)
ends <- grep("^\\x60{3}$",lines)
stopifnot(length(starts)==length(ends))
for (i in seq_along(starts)) {
  chunk <- lines[(starts[i]+1L):(ends[i]-1L)]
  option <- function(name) {
    x <- grep(paste0("^#\\| ",name,": "),chunk,value=TRUE)
    sub("^.*?: ","",x)
  }
  value <- eval(parse(text=chunk))
  name <- option("label")
  if (!length(name)) next
  stopifnot(inherits(value,"ggplot"))
  ggsave(file.path(output,paste0(name,"-1.png")),value,
         width=as.numeric(option("fig-width")),height=as.numeric(option("fig-height")),
         dpi=300,units="in")
}
stopifnot(length(list.files(output,pattern="^fig-.*-1\\.png$"))==11L)
