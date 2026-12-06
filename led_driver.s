    # set comparison registers
    # x5 used to compare current led color value to max possible value (255), color increments until reached
    # x0 is 0 register, so we use to compare it to current value for decrementing, color decrements until reached
    addi x5, x0, 255      
    addi x6, x0, 0         
    sb   x5, -2(x0)       
seg0:
    # increment green up to 255 to make yellow
    addi x6, x6, 1
    sb   x6, -3(x0)
    jal  x1, delay
    bne  x6, x5, seg0
seg1:
    # decrement red down to 0 to make green 
    addi x6, x6, -1
    sb   x6, -2(x0)      
    jal  x1, delay
    bne  x6, x0, seg1
seg2:
    # increment blue up to 255 to make cyan
    addi x6, x6, 1
    sb   x6, -4(x0)      
    jal  x1, delay
    bne  x6, x5, seg2
seg3:
    # decrement green down to 0 to make blue
    addi x6, x6, -1
    sb   x6, -3(x0)      
    jal  x1, delay
    bne  x6, x0, seg3
seg4:
    # increment red up to 255 to make magenta
    addi x6, x6, 1
    sb   x6, -2(x0)      
    jal  x1, delay
    bne  x6, x5, seg4
seg5:
    # decrement blue up to 0 to make red, return to first segment
    addi x6, x6, -1
    sb   x6, -4(x0)      
    jal  x1, delay
    bne  x6, x0, seg5
    jal x0, seg0


delay:
    # waits 4ms                   
    lw   x28, -8(x0)      
    addi x30, x0, 4
wait:
    lw   x29, -8(x0)
    sub  x29, x29, x28     
    bltu x29, x30, wait
    jalr x0, 0(x1)        