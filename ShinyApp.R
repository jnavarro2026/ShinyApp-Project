#This is how I create or set the working directory within Rstudio
setwd("/cloud/project")

#install.packages("shiny")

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
  tableOutput("emp_table"),
  hr(),
  h3("Average Salary by Department"),
  
  sliderInput(
    inputId = "salary_range",
    label = "Select Annual Salary Range:",
    min = min(employee_data$Annual_Salary, na.rm = TRUE),
    max = max(employee_data$Annual_Salary, na.rm = TRUE),
    value = c(
      min(employee_data$Annual_Salary, na.rm = TRUE),
      max(employee_data$Annual_Salary, na.rm = TRUE)
    )
  ), 
  

  plotOutput("salary_plot"),
  h3("Performance by Department"),
  
  
  sliderInput(
    
    inputId = "performance_range",
    
    label = "Select Performance Score Range:",
    
    min = min(employee_data$Performance_Score, na.rm = TRUE),
    
    max = max(employee_data$Performance_Score, na.rm = TRUE),
    
    value = c(
      
      min(employee_data$Performance_Score, na.rm = TRUE),
      
      max(employee_data$Performance_Score, na.rm = TRUE)
      
    )
    
  ),
  
  plotOutput("performance_plot")

)

server <- function(input, output) {
  output$emp_table <- renderTable({
    head(employee_data,10)
  })
  # Average salary by department
  output$salary_plot <- renderPlot({
    
    filtered_salary <- employee_data %>%
      filter(
        Annual_Salary >= input$salary_range[1],
        Annual_Salary <= input$salary_range[2]
      )
    
    ggplot(filtered_salary,
           aes(x = Department, y = Annual_Salary,
               fill = Department)) +
      stat_summary(fun = mean, geom = "bar") +
      labs(x = "Department", y = "Average Salary") +
      theme_minimal()
  })
  
 
  
  # Performance by department
  output$performance_plot <- renderPlot({
    
    filtered_performance <- employee_data %>%
      
      filter(
        
        Performance_Score >= input$performance_range[1],
        
        Performance_Score <= input$performance_range[2]
        
      )
    
    ggplot(filtered_performance,
           aes(x = Department, y = Performance_Score,
               fill = Department)) +
      geom_boxplot() +
      labs(x = "Department", y = "Performance Score") +
      theme_minimal()
  })
  
  
  
}
#Click here to run the Shiny App pop-up
shinyApp(ui=ui, server = server)
#End of the Shiny App code







#sliderInput(inputId = "num_sim", label = "Number of simulations:", min = 5, max = 500, value = 100),  
#textInput("hist_title", "Histogram title:", value = "Histogram"),
#selectInput("fill_color", "Choose bar color:", choices = c("Red", "Green", "Blue"), selected = "White"),

#dateInput("date", "Date:", value = Sys.Date()),



