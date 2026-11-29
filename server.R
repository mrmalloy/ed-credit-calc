
library(shiny)

# Define server logic required to draw a histogram
function(input, output, session) {

tot_exp_aoc <- eventReactive(input$enter_aoc, {
  
  input$box1_aoc + input$otherExp_aoc
  
})
    
option1_exp_aoc <- eventReactive(input$enter_aoc, {
  
  if(tot_exp_aoc() - input$box5_aoc > 4000) {
    
    4000
    
  } else if (tot_exp_aoc() < input$box5_aoc) {
    
    0
  
  } else {
    
   tot_exp_aoc() - input$box5_aoc
    
  }

                            })


option1_taxschol_aoc <- eventReactive(input$enter_aoc, {
  
  if (tot_exp_aoc() > input$box5_aoc) {
    
    0  ## If expenses > scholarship, not applicable
    
  } else {
    
    input$box5_aoc - tot_exp_aoc()  ## otherwise total difference is taxable
    
  }
  
                                })

option1_nontaxschol_aoc <- eventReactive(input$enter_aoc, {
  
  if(input$box5_aoc == 0) {
    
    0
    
  } else if (tot_exp_aoc() > input$box5_aoc) {
    
    input$box5_aoc  ## if expenses are greater than schol, all nontaxable
    
  } else if (input$box5_aoc > tot_exp_aoc()) {
    
    tot_exp_aoc()   ## Portion of schol. offset by tuition = nontaxable
    
  }
  
                                    })

option2_exp_aoc <- eventReactive(input$enter_aoc, {
  
  if(tot_exp_aoc() < 4000) {
    
    tot_exp_aoc()
    
    } else {
    
   4000
    
  }
  
                              })

option2_taxschol_aoc <- eventReactive(input$enter_aoc, {

  if(tot_exp_aoc() < 4000) {

    input$box5_aoc
    
  } else {
    
    input$box5_aoc - tot_exp_aoc() + 4000
    
  }
                                              })


option2_nontaxschol_aoc <- eventReactive(input$enter_aoc, {
  
  if(option2_taxschol_aoc() == input$box5_aoc) {
    
    0
    
  } else {
    
    input$box5_aoc - option2_taxschol_aoc()
    
          }
  
                                  })

option3_exp_aoc <- eventReactive(input$enter_aoc, {
  
  
  round((option1_exp_aoc() + option2_exp_aoc())/2, 0)
  
  
})

option3_taxschol_aoc <- eventReactive(input$enter_aoc, {
  
  round((option1_taxschol_aoc() + option2_taxschol_aoc())/2, 0)

  
})

option3_nontaxschol_aoc <- eventReactive(input$enter_aoc, {
  
  input$box5_aoc - option3_taxschol_aoc()
  
})



observeEvent(input$enter_aoc, {
  
  output$option1_aoc <- renderUI({
    
    if(input$studentType_aoc == "dependent") {
      
      HTML(
        sprintf("<h5><b><p>Taxpayer's Return</b></p></h5>
              <h5><p><b>Eligible Expenses:</b> $%s</p></h5>
              <h5><p><b>Taxable Scholarship:</b> N/A</p></h5>
              <h5><p><b>Nontaxable Scholarship:</b> N/A</p></h5>
              <h5><p><b>Dependent's Return</b></p></h5>
              <h5><p><b>Eligible Expenses:</b> N/A</p></h5>
              <h5><p><b>Taxable Scholarship:</b> $%s</p></h5>
              <h5><p><b>Nontaxable Scholarship:</b> $%s</p></h5>",
                as.character(option1_exp_aoc()),
                as.character(option1_taxschol_aoc()),
                as.character(option1_nontaxschol_aoc())
                
                
                )
            )
      
      
    } else {
      
      HTML(
        sprintf("<h5><p><b>Eligible Expenses:</b> $%s</p></h5>
              <h5><p><b>Taxable Scholarship:</b> $%s</p></h5>
              <h5><p><b>Nontaxable Scholarship:</b> $%s</p></h5>",
                as.character(option1_exp_aoc()),
                as.character(option1_taxschol_aoc()),
                as.character(option1_nontaxschol_aoc())
                
        )
      )
      
      
    }
 
  })
    
   output$option2_aoc <- renderUI({
     
    if (option1_exp_aoc() >= 4000)  {
       
       HTML(
         sprintf(
           "<h5><span style=\"color:red\">Expenses already maximized - use option 1</span></h5>"
                )
            )
       
     }  else if (input$box5_aoc == 0) {
       
       HTML(
         sprintf(
           "<h5><span style=\"color:red\">No scholarship to reclassify - use option 1</span></h5>"
                )
            )
       
     } else if(input$studentType_aoc == "dependent") {
       
       
       HTML(
         sprintf("<h5><b><p>Taxpayer's Return</b></p></h5>
              <h5><p><b>Eligible Expenses:</b> $%s</p></h5>
              <h5><p><b>Taxable Scholarship:</b> N/A</p></h5>
              <h5><p><b>Nontaxable Scholarship:</b> N/A</p></h5>
              <h5><p><b>Dependent's Return</b></p></h5>
              <h5><p><b>Eligible Expenses:</b> N/A</p></h5>
              <h5><p><b>Taxable Scholarship:</b> $%s</p></h5>
              <h5><p><b>Nontaxable Scholarship:</b> $%s</p></h5>",
                 as.character(option2_exp_aoc()),
                 as.character(option2_taxschol_aoc()),
                 as.character(option2_nontaxschol_aoc())
                 
                 
         )
       )
       
     } else {
       
       HTML(
         sprintf("<h5><p><b>Eligible Expenses:</b> $%s</p></h5>
                  <h5><p><b>Taxable Scholarship:</b> $%s</p></h5>
                  <h5><p><b>Nontaxable Scholarship:</b> $%s</p></h5>",
                  as.character(option2_exp_aoc()),
                  as.character(option2_taxschol_aoc()),
                  as.character(option2_nontaxschol_aoc())
                 
                 )
            )
       
           }
     
       })
   
   output$option3_aoc <- renderUI({
     
     if (option1_exp_aoc() >= 4000)  {
       
       HTML(
         sprintf(
           "<h5><span style=\"color:red\">Expenses already maximized - use option 1</span></h5>"
                 )
             )
       
     }  else if (input$box5_aoc == 0) {
       
       HTML(
         sprintf(
           "<h5><span style=\"color:red\">No scholarship to reclassify - use option 1</span></h5>"
                 )
           )
       
     # } else if(input$otherCredits == 'No') {
     #   
     #   HTML(
     #     sprintf(
     #       "<span style=\"color:red\">The taxpayer's credits will not be impacted by maximizing expenses. Do not complete Part 3.</span>"
     #            )
     #      )
     #   
     } else if(input$studentType_aoc == "dependent") {
     
       HTML(
              "<h5>Option 3 Not Applicable When Student Is Dependent.</h5>"
            )
    }  else { 
       
       HTML(
         sprintf("<h5><p><b>Eligible Expenses:</b> $%s</p></h5>
                  <h5><p><b>Taxable Scholarship:</b> $%s</p></h5>
                  <h5><p><b>Nontaxable Scholarship:</b> $%s</p></h5>",
                  as.character(option3_exp_aoc()),
                  as.character(option3_taxschol_aoc()),
                  as.character(option3_nontaxschol_aoc())
                )
            )
       
     }
     
                        })
   
   
   
   output$opt1_result_aoc <- renderUI({
     
     if(is.na(opt1_sum_aoc())) {
       
     } else if (opt1_sum_aoc() >= 0) {
       
       HTML(sprintf("<h5>If option 1 values are used, the taxpayer(s) will receive a net refund of $%s.</h5>",
                    opt1_sum_aoc())
       )
       
     } else {
       
       HTML(sprintf("<h5>If option 1 values are used, the taxpayer(s) will owe $%s.</h5>",
                    abs(opt1_sum_aoc()))
       )
       
     }  # end if/then
     
   })  # end renderUI
   
   output$opt2_result_aoc <- renderUI({
     
     if (tot_exp_aoc() - input$box5_aoc > 4000) {
       
       
     } else if(is.na(opt2_sum_aoc())) {
       
       
     } else if (opt2_sum_aoc() >= 0) {
       
       HTML(sprintf("<h5>If option 2 values are used, the taxpayer(s) will receive a net refund of $%s.</h5>",
                    opt2_sum_aoc())
       )
       
     } else {
       
       HTML(sprintf("<h5>If option 2 values are used, the taxpayer(s) will owe $%s.</h5>",
                    abs(opt2_sum_aoc()))
       )
       
     }  # end if/then
     
   })  # end renderUI
   
   
   output$opt3_result_aoc <- renderUI({
     
     if (tot_exp_aoc() - input$box5_aoc > 4000) {
       
       
  #   } else if(input$otherCredits=="No") {
       
       
     } else if(is.na(opt3_sum_aoc())) {
     
         
     } else if(opt3_sum_aoc() >= 0) {
       
       HTML(sprintf("<h5>If option 3 values are used, the taxpayer(s) will receive a net refund of $%s.</h5>",
                    opt3_sum_aoc())
       )
       
     } else if (opt3_sum_aoc() < 0){
       
       HTML(sprintf("<h5>If option 3 values are used, the taxpayer(s) will owe $%s.</h5>",
                    abs(opt3_sum_aoc()))
       )
       
     } else {
       
     }  # end if/then
     
   })  # end renderUI
   
   
   output$opt1_best_aoc <- renderUI({
     
     if (is.na(opt1_sum_aoc())|is.na(opt2_sum_aoc())) {
       
       
       
     } else if (!is.na(opt1_sum_aoc()) &
                 !is.na(opt2_sum_aoc()) &
                 (!is.na(opt3_sum_aoc()) | input$studentType_aoc == "dependent") &
                 opt1_sum_aoc() > opt2_sum_aoc() &
                 (opt1_sum_aoc() > opt3_sum_aoc() | input$studentType_aoc == "dependent")) {
       
       HTML("<h5>Option 1 is most advantageous for the taxpayer(s). Use these values on the return.</h5>")
       
     } 
     #  else if (!is.na(opt1_sum()) &
     #            !is.na(opt2_sum()) &
     #            opt1_sum() > opt2_sum()) {
     #   
     #   "Option 1 is most advantageous for the taxpayer. Use these values on the return."
     #   
     # } 
      else {
       
       
       
     }
     
   })
   
   output$opt2_best_aoc <- renderUI({
     
     if (is.na(opt1_sum_aoc())|is.na(opt2_sum_aoc())) {
       
       
       
     }  else if (tot_exp_aoc() - input$box5_aoc > 4000) {
       
       
       
     }  else if(!is.na(opt1_sum_aoc()) &
                !is.na(opt2_sum_aoc()) &
                (!is.na(opt3_sum_aoc() | input$studentType_aoc == "dependent")) &
                opt2_sum_aoc() >= opt1_sum_aoc() &
                (opt2_sum_aoc() >= opt3_sum_aoc() | input$studentType_aoc == "dependent")) {
         
         HTML("<h5>Option 2 is most advantageous for the taxpayer(s). Use these values on the return.</h5>")
         
       } 
       #    else if (!is.na(opt1_sum()) &
       #            !is.na(opt2_sum()) &
       #             opt2_sum() > opt1_sum()) {
       #   
       #   "Option 2 is most advantageous for the taxpayer. Use these values on the return."
       #   
       # } 
            else {
         
        
         
       }
     
   })
   
   
   output$opt3_best_aoc <- renderUI({
     
     # if (input$otherCredits=="No") {
     #   
     #   
     #   
     # }  else 
       
    if (tot_exp_aoc() - input$box5_aoc > 4000) {
       
       
     }  else if(input$studentType_aoc == "dependent") {
       
       
     }  else if(!is.na(opt1_sum_aoc()) &
                !is.na(opt2_sum_aoc()) &
                !is.na(opt3_sum_aoc()) &
                opt3_sum_aoc() >= opt1_sum_aoc() &
                opt3_sum_aoc() >= opt2_sum_aoc()) {
       
       HTML("<h5>Option 3 is most advantageous for the taxpayer(s). Use these values on the return.</h5>")
       
     } else {
       
       
       
     }
     
   })
   
})  # end observe


opt1_sum_aoc <- reactive({
  
  input$opt1_fed_aoc + input$opt1_m1_aoc + input$opt1_dep_fed_aoc + input$opt1_dep_m1_aoc
  
})


opt2_sum_aoc <- reactive({
  
  input$opt2_fed_aoc + input$opt2_m1_aoc + input$opt2_dep_fed_aoc + input$opt2_dep_m1_aoc
  
})


opt3_sum_aoc <- reactive({
  
  # if(input$otherCredits == 'No') {
  #   
  #   NA
  #   
  # } else {
    
    input$opt3_fed_aoc + input$opt3_m1_aoc + input$opt3_dep_fed_aoc + input$opt3_dep_m1_aoc
    
  # }
  
})




} ## end server 
