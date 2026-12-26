library(shiny)

data(mtcars)

# Build the prediction model
model <- lm(mpg ~ wt + hp + factor(cyl), data = mtcars)

shinyServer(function(input, output, session) {
  
  # Calculate prediction when button is clicked
  prediction_value <- eventReactive(input$predict, {
    
    new_vehicle <- data.frame(
      wt = input$weight,
      hp = input$horsepower,
      cyl = as.numeric(input$cylinders)
    )
    
    predict(model, newdata = new_vehicle)
  })
  
  # Display predicted MPG
  output$prediction <- renderText({
    
    req(input$predict > 0)
    
    paste(
      "Estimated fuel efficiency:",
      round(prediction_value(), 1),
      "MPG"
    )
  })
  
  # Display comparison chart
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
  
})