max2:
        mv      a5,a1
        bge     a1,a0,.L2
        mv      a5,a0
.L2:
        sext.w  a0,a5
        ret
max3:
        mv      a5,a0
        bge     a0,a2,.L5
        mv      a5,a2
.L5:
        sext.w  a5,a5
        mv      a0,a5
        bge     a5,a1,.L6
        sext.w  a0,a1
.L6:
        ret
sum:
        ble     a1,zero,.L10
        slli    a1,a1,3
        mv      a5,a0
        add     a1,a0,a1
        li      a0,0
.L9:
        ld      a4,0(a5)
        addi    a5,a5,8
        add     a0,a0,a4
        bne     a5,a1,.L9
        ret
.L10:
        li      a0,0
        ret
f:
        ble     a0,zero,.L15
        li      a5,0
        li      a4,0
.L14:
        mul     a3,a5,a5
        addi    a5,a5,1
        add     a4,a4,a3
        bne     a0,a5,.L14
        mv      a0,a4
        ret
.L15:
        li      a4,0
        mv      a0,a4
        ret
