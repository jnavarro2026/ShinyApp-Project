#This is how I create or set the working directory within Rstudio
setwd("/cloud/project")

install.packages("shiny")

library(shiny)
library(tidyverse)

employee_data <- read.csv("Group3_Employee_Analytics.csv", stringsAsFactors = FALSE)
employee_data$Department <- factor(str_trim(employee_data$Department))

#my first shiny app. Here begins the code that affects the Shiny App
ui <- fluidPage(
  titlePanel("Employee Analytics Dashboard (Group 3)"),
  h4("Business Question: How do pay and performance vary by department?"),
  p("This dashboard explores a synthetic sample dataset of employee records (Group3_Employee_Analytics.csv)."),
  hr(),
tableOutput("emp_table")

)

server <- function(input, output) {
  output$emp_table <- renderTable({
    head(employee_data,10)
  })
  
  
  
}
#Click here to run the Shiny App pop-up
shinyApp(ui=ui, server = server)
#End of the Shiny App code







#sliderInput(inputId = "num_sim", label = "Number of simulations:", min = 5, max = 500, value = 100),  
#textInput("hist_title", "Histogram title:", value = "Histogram"),
#selectInput("fill_color", "Choose bar color:", choices = c("Red", "Green", "Blue"), selected = "White"),

#dateInput("date", "Date:", value = Sys.Date()),



