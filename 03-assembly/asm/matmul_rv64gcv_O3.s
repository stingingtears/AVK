mul_ijk:
        lw      t0,.LANCHOR0
        ble     t0,zero,.L8
        slli    t4,t0,1
        add     t4,t4,t0
        slli    t4,t4,11
        lla     t3,a
        li      a1,8192
        add     t2,t3,t4
        addi    a1,a1,-2048
        lla     t6,c
.L3:
        mv      a7,t6
        mv      a6,t0
        lla     a0,b
.L6:
        vsetvli a4,a6,e8,mf8,ta,ma
        vsetvli t5,zero,e64,m1,ta,ma
        vmv.v.i v1,0
        slli    t1,a4,3
        add     a2,a0,t4
        mv      a3,t3
        mv      a5,a0
        vsetvli zero,a4,e64,m1,ta,ma
.L4:
        vle64.v v3,0(a5)
        fld     fa5,0(a3)
        add     a5,a5,a1
        addi    a3,a3,8
        vfmv.v.f        v2,fa5
        vfmacc.vv       v1,v3,v2
        bne     a2,a5,.L4
        vse64.v v1,0(a7)
        sub     a6,a6,a4
        add     a0,a0,t1
        add     a7,a7,t1
        bne     a6,zero,.L6
        add     t3,t3,a1
        add     t6,t6,a1
        bne     t3,t2,.L3
.L8:
        ret
mul_ikj:
        lw      t3,.LANCHOR0
        ble     t3,zero,.L29
        addi    sp,sp,-64
        addiw   t5,t3,-3
        sd      s1,48(sp)
        sd      s2,40(sp)
        andi    t5,t5,-2
        lla     s2,c
        lla     s1,a
        li      t4,8192
        sd      s0,56(sp)
        sd      s3,32(sp)
        sd      s4,24(sp)
        sd      s5,16(sp)
        sd      s6,8(sp)
        sd      s7,0(sp)
        addiw   t5,t5,2
        mv      t1,s2
        mv      t2,s1
        addi    t4,t4,-2048
        li      t0,0
        lla     s0,b
        li      s3,2
        li      t6,12288
.L12:
        lla     s5,b
        mv      s7,t5
        mv      s4,t2
        li      s6,0
        ble     t3,s3,.L32
.L13:
        fld     fa4,0(s4)
        fld     fa5,8(s4)
        vsetvli a5,zero,e64,m1,ta,ma
        vfmv.v.f        v4,fa4
        vfmv.v.f        v3,fa5
        mv      a7,t1
        mv      a6,s5
        add     a0,s5,t4
        mv      a1,t3
        mv      a2,t1
        mv      a3,t1
.L17:
        vsetvli a5,a1,e64,m1,ta,ma
        vle64.v v2,0(a7)
        vle64.v v1,0(a6)
        slli    a4,a5,3
        sub     a1,a1,a5
        add     a7,a7,a4
        add     a6,a6,a4
        vfmadd.vv       v1,v4,v2
        vse64.v v1,0(a3)
        add     a3,a3,a4
        vle64.v v2,0(a0)
        add     a0,a0,a4
        vfmacc.vv       v1,v2,v3
        vse64.v v1,0(a2)
        add     a2,a2,a4
        bne     a1,zero,.L17
        addiw   s6,s6,2
        addi    s4,s4,16
        add     s5,s5,t6
        bne     s6,t5,.L13
.L20:
        slli    a7,t0,1
        add     a7,a7,t0
        slli    a7,a7,11
        add     s4,s1,a7
        mv      a6,s7
        add     a7,s2,a7
.L15:
        slli    a5,a6,3
        add     a5,s4,a5
        fld     fa5,0(a5)
        slli    a2,a6,1
        vsetvli a5,zero,e64,m1,ta,ma
        add     a2,a2,a6
        vfmv.v.f        v3,fa5
        slli    a2,a2,11
        add     a2,a2,s0
        mv      a3,t3
        mv      a4,a7
        mv      a0,a7
.L14:
        vsetvli a5,a3,e64,m1,ta,ma
        vle64.v v2,0(a0)
        vle64.v v1,0(a2)
        slli    a1,a5,3
        sub     a3,a3,a5
        add     a0,a0,a1
        add     a2,a2,a1
        vfmadd.vv       v1,v3,v2
        vse64.v v1,0(a4)
        add     a4,a4,a1
        bne     a3,zero,.L14
        addi    a6,a6,1
        sext.w  a5,a6
        bgt     t3,a5,.L15
        addi    t0,t0,1
        add     t1,t1,t4
        add     t2,t2,t4
        bne     t3,t0,.L12
        ld      s0,56(sp)
        ld      s1,48(sp)
        ld      s2,40(sp)
        ld      s3,32(sp)
        ld      s4,24(sp)
        ld      s5,16(sp)
        ld      s6,8(sp)
        ld      s7,0(sp)
        addi    sp,sp,64
        jr      ra
.L32:
        li      s7,0
        j       .L20
.L29:
        ret
        .set    .LANCHOR0,. + 0
n:
        .zero   4
        .zero   4
c:
        .zero   4718592
b:
        .zero   4718592
a:
        .zero   4718592
