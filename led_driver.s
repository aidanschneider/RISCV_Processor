    # start LED at full red, green at 0, 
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
    # todo
delay:
    # waits 4ms                   
    lw   x28, -8(x0)      
    addi x30, x0, 4
wait:
    lw   x29, -8(x0)
    sub  x29, x29, x28     
    bltu x29, x30, wait
    jalr x0, 0(x1)        