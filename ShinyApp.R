#This is how I create or set the working directory within Rstudio
setwd("/cloud/project")

install.packages("shiny")

library(shiny)

runExample("01_hello")

runExample("02_text")

runExample("05_sliders")

runExample("07_widgets")




#my first shiny app 

ui <- fluidPage(

  sliderInput(inputId = "num_sim", label = "Number of simulations:", min = 5, max = 500, value = 100),  
textInput("hist_title", "Histogram title:", value = "Histogram"),
selectInput("fill_color", "Choose bar color:", choices = c("Red", "Green", "Blue"), selected = "White"),

dateInput("date", "Date:", value = Sys.Date()),
)

server <- function(input, output) {
  
  
  
}

#shinyApp(ui=ui, server = server)


