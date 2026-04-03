# --- User interface ---
ui <- navbarPage(
  
  # title --
  title = "LTER Animal Data Explorer",
  
  # (Page 1) intro tabPanel ---
  tabPanel(title = "About this App", 
           
           # Intro text fluidRow ---
           fluidRow(
             column(1), # add buffer 
             column(12, includeMarkdown("text/about.md")),
             column(1)
             
           ), # END intro text fluidRow
           
           hr(), 
           includeMarkdown("text/footer.md")
           
           ), # END (Page 1) intro tabPanel 
  
  # (Page 2) data tabPanel ---
  tabPanel(title = "Explore the Data", 
           
           # tabsetPanel to contain tabs for data viz ---
           tabsetPanel(
             # trout tabPanel ---
             tabPanel(title = "Trout", 
               
               # trout sidebarLayout ----
               sidebarLayout(
                 
                 # trout sidebarPanel ----
                 sidebarPanel(
                   
                 # channel type pickerInput ---
                   pickerInput(inputId = "channel_type_input", 
                               label = "Select channel types(s):", 
                               choices = unique(clean_trout$channel_type), 
                               selected = c("cascade", "pool"), 
                               multiple = TRUE, 
                               options = pickerOptions(actionsBox = TRUE)),  # END pickerInput  
                   # section checkboxGroupButtons ---
                   checkboxGroupButtons(
                     inputId = "section_input",
                     label = "Select a sampling section(s):",
                     choices = c("clear cut forest", "old growth forest"),
                     selected = c("clear cut forest", "old growth forest"),
                     justified = TRUE,
                     checkIcon = list(
                       yes = icon("check", lib = "font-awesome"),
                       no = icon("xmark", lib = "font-awesome")
                     )
                   )
                 ), # END trout sidebarPanel
                 
                 # trout mainPanel ----
                 mainPanel(
                   
                  plotOutput(outputId = "trout_scatterplot_output") %>% 
                    withSpinner(color = "forestgreen", type = 5, size = 2)
                   
                 ) # END trout mainPanel
                 
               ) # END trout sidebarLayout
               
             ), # END trout tabPanel 
             
           # penguin tabPanel ----
           tabPanel(title = "Penguins",
                    
                    # penguin sidebarLayout --
                    sidebarLayout(
                      
                      sidebarPanel(
                        pickerInput(inputId = "penguin_island_input", 
                                    label = "Select an island(s):", 
                                    choices = unique(penguins$island), 
                                    selected = c("Dream", "Biscoe"),
                                    multiple = TRUE, 
                                    options = pickerOptions(actionsBox = TRUE)),
                        # add slider 
                        sliderInput(inputId = "bin_num_input", 
                                    label = "Adjust histogram bins", 
                                    min = 1, max = 100, value = 25) 
                      ),  # END penguin sidebarPanel
                      # penguin mainPanel ---
                      mainPanel(
                        plotOutput(outputId = "penguins_histogram_output")%>% 
                          withSpinner(color = "royalblue", type = 5, size = 2)
                      ) # END penguin mainPanel 
                      
                    ) # END penguin sidebarLayout
                    
           ) # END tabsetPanel 
           ) # END (Page 2) data tabPanel 
  
) # END navbarPage 
)