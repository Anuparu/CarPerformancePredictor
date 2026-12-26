library(shiny)

data(mtcars)

model <- lm(mpg ~ wt + hp + factor(cyl), data = mtcars)

ui <- fluidPage(
  
  titlePanel("Car Performance Predictor"),
  
  sidebarLayout(
    
    sidebarPanel(
      h3("Customize Your Vehicle"),
      
      p("Enter your vehicle characteristics below."),
      
      sliderInput(
        "weight",
        "Vehicle Weight (1000 lbs):",
        min = 1.5, max = 5.5,
        value = 3.0, step = 0.1
      ),
      
      numericInput(
        "horsepower",
        "Horsepower:",
        value = 150, min = 40, max = 335
      ),
      
      selectInput(
        "cylinders",
        "Number of Cylinders:",
        choices = c(4, 6, 8),
        selected = 6
      ),
      
      actionButton("predict", "Predict Fuel Efficiency"),
      
      hr(),
      
      h4("How to use this application"),
      p("1. Adjust vehicle weight."),
      p("2. Enter horsepower."),
      p("3. Select the number of cylinders."),
      p("4. Click Predict Fuel Efficiency."),
      p("5. Review your estimated MPG and chart.")
    ),
    
    mainPanel(
      h2("Prediction Results"),
      h3("Estimated Fuel Efficiency"),
      textOutput("prediction"),
      plotOutput("comparisonPlot"),
      
      hr(),
      
      h4("About the Model"),
      p("This application uses a linear regression model trained on the built-in mtcars dataset."),
      p("It estimates MPG based on vehicle weight, horsepower, and cylinder count."),
      p("Predictions are educational estimates, not actual vehicle ratings.")
    )
  )
)

server <- function(input, output, session) {
  
  prediction_value <- eventReactive(input$predict, {
    
    new_vehicle <- data.frame(
      wt = input$weight,
      hp = input$horsepower,
      cyl = as.numeric(input$cylinders)
    )
    
    predict(model, newdata = new_vehicle)
  })
  
  output$prediction <- renderText({
    req(input$predict > 0)
    
    paste(
      "Estimated fuel efficiency:",
      round(prediction_value(), 1),
      "MPG"
    )
  })
  
  output$comparisonPlot <- renderPlot({
    req(input$predict > 0)
    
    predicted_mpg <- prediction_value()
    
    hist(
      mtcars$mpg,
      breaks = 10,
      col = "lightblue",
      border = "white",
      main = "Predicted MPG Compared with Real Cars",
      xlab = "Miles per Gallon"
    )
    
    abline(v = predicted_mpg, col = "red", lwd = 3)
    
    legend(
      "topright",
      legend = "Your predicted MPG",
      col = "red",
      lwd = 3,
      bty = "n"
    )
  })
}

shinyApp(ui = ui, server = server)