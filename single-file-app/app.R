# --- Load packages ---
library(shiny)
library(tidyverse)
library(palmerpenguins)
library(DT)

# -- User interface (ui) --
# This is what the users see
ui <- fluidPage(
  # app title 
    # tags = types of headers 
  tags$h1("My App Title"), 
  # app subtitle 
    # strong = bold 
  h2(strong("Exploring Antarctic Penguin Data")), 
  
  # --- body mass slider widget ---
  # ---- INPUT ----
    # see ?sliderInput for more information 
  sliderInput(inputId = "body_mass_input",
              label = "Select a range of body masses(g)", 
              min = 2700, max = 6300, value = c(3000, 4000)), 
  # ---- OUTPUT ----
  plotOutput(outputId = "body_mass_scatterplot_output"),
  
  # Interactive Datatable
  # years checkbox -- Input
  checkboxGroupInput(inputId = "year_input", 
                     label = "Select year(s)", 
                     choices = unique(penguins$year), 
                     selected = c(2007, 2008)), 
  # years output 
  DT::dataTableOutput(outputId = "penguins_DT_output", 
                      width = "100%" , 
                      height = "auto", 
                      fill = TRUE)
)

# --- Server ---
server <- function(input, output){
  
  # filter body masses 
  body_mass_df <- reactive({
    penguins %>% 
      filter(body_mass_g %in% c(input$body_mass_input[1]:input$body_mass_input[2])) # [1] lower slider and upper [2]
  })
  
  output$body_mass_scatterplot_output <- renderPlot({
    
    # Code to generate plot goes here
    # create scatterplot ----
    ggplot(na.omit(body_mass_df()), # df() = reactive df  
           aes(x = flipper_length_mm, y = bill_length_mm, 
               color = species, shape = species)) +
      geom_point() +
      scale_color_manual(values = c("Adelie" = "darkorange", "Chinstrap" = "purple", "Gentoo" = "cyan4")) +
      scale_shape_manual(values = c("Adelie" = 19, "Chinstrap" = 17, "Gentoo" = 15)) +
      labs(x = "Flipper length (mm)", y = "Bill length (mm)", 
           color = "Penguin species", shape = "Penguin species") +
      guides(color = guide_legend(position = "inside"),
             size = guide_legend(position = "inside")) +
      theme_minimal() +
      theme(legend.position.inside = c(0.85, 0.2), 
            legend.background = element_rect(color = "white"))
    
  })
  
  # Prepare dataframe
  years_df <- penguins %>% 
    filter(year %in% c(input$year_input[1]:input$year_input[2]))
  
  # Render the DT:: table
  # output dataframe
  output$penguin_DT_output<- DT::renderDataTable({
    DT::datable(years_df())
  })
  
}

# --- Combine ui and server into an app ---
shinyApp(ui = ui, server = server)
