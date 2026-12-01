script "Hello"
on preOpenStack
   set the title of me to "FOR OWNER | Hello opened: close this window, the exe should quit"
   set the rect of me to 0,0,320,120
   set the defaultStack to the short name of me
   if there is not a field "Msg" of card 1 of me then
      create field "Msg"
      set the rect of it to 8,8,312,112
      put "Hello: opened by the Script_Launcher copy beside it" into it
   end if
end preOpenStack
on closeStackRequest
   set the destroyStack of this stack to true
   close stack (the mainStack of this stack)
end closeStackRequest
