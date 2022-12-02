start: 
addi $r5, $r0, 1 
addi $r1, $r0, 320
addi $r2, $r0, 240
addi $r3, $r1, 5
addi $r4, $r2, -5
donothingloop: 
nop 
bne $r11, $r0, a1 
j donothingloop 
a1:
addi $r29, $r0, 1 
blt $r1, $r29, notonleftwall 
j leftwall 
notonleftwall: 
addi $r29, $r0, 639
blt $r29, $r3, notonrightwall 
j rightwall 
notonrightwall: 
addi $r29, $r0, 1 
blt $r4, $r29, notonbottomwall 
j bottomwall 
notonbottomwall: 
addi $r29, $r0, 479
blt $r29, $r2, notontopwall 
j topwall 
notontopwall: 
add $r28, $r12, $r0
addi $r29, $r28, 40
addi $r27, $r13, 1
blt $r4, $r27, paddleint1 
j notonpaddle 
paddleint1: 
blt $r1, $r29, paddleint2 
j notonpaddle 
paddleint2: 
blt $r28, $r3, paddle 
j notonpaddle 
notonpaddle: 
bne $r14, $r0, brick 
movetheball: 
addi $r27, $r0, 1 
bne $r27, $r5, not1 
j isd1 
not1: 
addi $r27, $r0, 2 
bne $r27, $r5, not2 
j isd2 
not2: 
addi $r27, $r0, 3 
bne $r27, $r5, not3 
j isd3 
not3: 
j isd4 
isd1: 
addi $r1, $r1, -1
addi $r2, $r2, -1
addi $r3, $r3, -1
addi $r4, $r4, -1
j donothingloop: 
isd2: 
addi $r1, $r1, 1
addi $r2, $r2, -1
addi $r3, $r3, 1
addi $r4, $r4, -1
j donothingloop: 
isd3: 
addi $r1, $r1, -1
addi $r2, $r2, 1
addi $r3, $r3, -1
addi $r4, $r4, 1
j donothingloop: 
isd4: 
addi $r1, $r1, 1
addi $r2, $r2, 1
addi $r3, $r3, 1
addi $r4, $r4, 1
j donothingloop: 
leftwall: 
addi $r5, $r5, 1
j movetheball 
rightwall: 
addi $r5, $r5, -1
j movetheball 
topwall: 
addi $r5, $r5, -2 
j movetheball 
bottomwall:
addi $r22, $r22, -1
j start 
paddle: 
addi $r5, $r5, 2 
j movetheball 
brick: 
addi $r20, $r20, 1 
add $r29, $r15, $r0 
bne $r29, $r0, topbrickcoll 
add $r29, $r16, $r0
bne $r29, $r0, botbrickcoll 
add $r29, $r17, $r0
bne $r29, $r0, lefbrickcoll 
rigbrickcoll: 
addi $r5, $r5, 1 
j movetheball 
topbrickcoll: 
addi $r5, $r0, 2 
j movetheball 
botbrickcoll: 
addi $r5, $r0, -2 
j movetheball 
lefbrickcoll: 
addi $r5, $r5, -1 
j movetheball