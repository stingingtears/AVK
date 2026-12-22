max2:
        max     a0,a1,a0
        ret
max3:
        max     a0,a0,a2
        max     a0,a0,a1
        ret
sum:
        ble     a1,zero,.L7
        slli    a1,a1,3
        mv      a5,a0
        add     a1,a0,a1
        li      a0,0
.L6:
        ld      a4,0(a5)
        addi    a5,a5,8
        add     a0,a0,a4
        bne     a5,a1,.L6
        ret
.L7:
        li      a0,0
        ret
f:
        ble     a0,zero,.L12
        li      a5,0
        li      a4,0
.L11:
        mul     a3,a5,a5
        addi    a5,a5,1
        add     a4,a4,a3
        bne     a0,a5,.L11
        mv      a0,a4
        ret
.L12:
        li      a4,0
        mv      a0,a4
        ret
