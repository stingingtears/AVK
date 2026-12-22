f_and:
        andi    a0,a0,0xff
        ret
f_or:
        ori     a0,a0,1
        ret
f_shl:
        slliw   a0,a0,3
        ret
f_sar:
        srai    a0,a0,3
        ret
f_shr:
        srliw   a0,a0,3
        ret
f_xor:
        srliw   a5,a0,16
        xor     a0,a5,a0
        ret
f_and12:
        slli    a0,a0,52
        srli    a0,a0,52
        ret
f_shl8:
        slliw   a0,a0,8
        ret
f_shlv:
        sllw    a0,a0,a1
        ret
d7:
        li      a5,-1840701440
        addi    a5,a5,1171
        mul     a5,a0,a5
        sraiw   a4,a0,31
        srli    a5,a5,32
        addw    a0,a0,a5
        sraiw   a0,a0,2
        subw    a0,a0,a4
        ret
m7:
        li      a5,-1840701440
        addi    a5,a5,1171
        mul     a5,a0,a5
        sraiw   a4,a0,31
        srli    a5,a5,32
        addw    a5,a0,a5
        sraiw   a5,a5,2
        subw    a5,a5,a4
        slliw   a4,a5,3
        subw    a5,a4,a5
        subw    a0,a0,a5
        ret
dv:
        divw    a0,a0,a1
        ret
mv:
        remw    a0,a0,a1
        ret
swap3_xor:
        lw      a3,0(a1)
        lw      a4,0(a2)
        lw      a5,0(a0)
        sw      a3,0(a0)
        sw      a4,0(a1)
        sw      a5,0(a2)
        ret
swap3_add:
        lw      a3,0(a1)
        lw      a4,0(a2)
        lw      a5,0(a0)
        sw      a3,0(a0)
        sw      a4,0(a1)
        sw      a5,0(a2)
        ret
swap3_tmp:
        lw      a3,0(a1)
        lw      a4,0(a2)
        lw      a5,0(a0)
        sw      a3,0(a0)
        sw      a4,0(a1)
        sw      a5,0(a2)
        ret
