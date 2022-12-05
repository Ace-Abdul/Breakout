start:
addi $r5, $r0, 3
addi $r1, $r0, 150
addi $r2, $r0, 240
addi $r3, $r1, 5
addi $r4, $r2, 5
donothingloop:
bne $r11, $r0, left
j donothingloop
nop
nop
nop
nop
nop
left:
addi $r29, $r0, 0
blt $r29, $r1, notonleftwall
j leftwall 
nop
nop
nop
notonleftwall:
addi $r29, $r0, 639
blt $r3, $r29, notonrightwall 
j rightwall
nop
nop
nop
notonrightwall:
addi $r29, $r0, 479
blt $r4, $r29, notonbottomwall 
j bottomwall
nop
nop
nop
notonbottomwall:
j movetheball
nop
nop
nop
leftwall:
addi $r27, $r0, 2
blt $r5, $r27, left1
nop
nop
nop
addi $r27, $r0, 3
blt $r5, $r27, movetheball
nop
nop
nop
addi $r27, $r0, 4
blt $r5, $r27, left1
nop
nop
nop
j movetheball
nop
nop
nop
left1:
addi $r5, $r5, 1
j movetheball
nop
nop
nop
rightwall:
addi $r27, $r0, 2
blt $r5, $r27, movetheball
nop
nop
nop
addi $r27, $r0, 3
blt $r5, $r27, right1
nop
nop
nop
addi $r27, $r0, 4
blt $r5, $r27, movetheball
nop
nop
nop
j right1
nop
nop
nop
right1:
addi $r5, $r5, -1
j movetheball
nop
nop
nop
bottomwall:
addi $r27, $r0, 2
blt $r5, $r27, bottom1
nop
nop
nop
addi $r27, $r0, 3
blt $r5, $r27, bottom1
nop
nop
nop
addi $r27, $r0, 4
blt $r5, $r27, movetheball
nop
nop
nop
j movetheball
nop
nop
nop
bottom1:
addi $r5, $r5, 2
j movetheball
nop
nop
nop

movetheball: 
addi $r27, $r0, 2
blt $r5, $r27, isd1
nop
nop
nop
addi $r27, $r0, 3
blt $r5, $r27, isd2 
nop
nop
nop
addi $r27, $r0, 4 
blt $r5, $r27, isd3
nop
nop
nop
j isd4
nop
nop
nop
isd1: 
addi $r1, $r1, -1
addi $r2, $r2, 1
addi $r3, $r3, -1
addi $r4, $r4, 1
j donothingloop
nop
nop
nop
isd2:
addi $r1, $r1, 1
addi $r2, $r2, 1
addi $r3, $r3, 1
addi $r4, $r4, 1
j donothingloop
nop
nop
nop
isd3:
addi $r1, $r1, -1
addi $r2, $r2, -1
addi $r3, $r3, -1
addi $r4, $r4, -1
j donothingloop
nop
nop
nop
isd4:
addi $r1, $r1, 1
addi $r2, $r2, -1
addi $r3, $r3, 1
addi $r4, $r4, -1
j donothingloop
