
library(shiny)

shinyUI(
  fluidPage(
    
    titlePanel("Car Performance Predictor"),
    
    sidebarLayout(
      
      sidebarPanel(
        
        h3("Customize Your Vehicle"),
        
        p("Enter your vehicle characteristics below."),
        
        sliderInput(
          "weight",
          "Vehicle Weight (1000 lbs):",
          min = 1.5,
          max = 5.5,
          value = 3.0,
          step = 0.1
        ),
        
        numericInput(
          "horsepower",
          "Horsepower:",
          value = 150,
          min = 40,
          max = 500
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
        
        p("1. Adjust the vehicle weight."),
        p("2. Enter the horsepower."),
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
        
        p("This application uses a linear regression model trained on the built-in mtcars dataset in R."),
        
        p("The model estimates miles per gallon (MPG) based on vehicle weight, horsepower, and cylinder count."),
        
        p("Predictions are educational estimates and should not be interpreted as actual vehicle fuel economy ratings.")
        
      )
    )
  )
)
