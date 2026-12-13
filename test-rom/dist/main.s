	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_zmmul1p0"
	.file	"main.c"
	.text
	.globl	Random                          # -- Begin function Random
	.p2align	2
	.type	Random,@function
Random:                                 # @Random
.Lfunc_begin0:
	.file	1 "C:/Users/Ludde/Desktop/ProjectHydro2" "test-rom\\src\\main.c"
	.loc	1 16 0                          # test-rom\src\main.c:16:0
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
.Ltmp0:
	.loc	1 17 17 prologue_end            # test-rom\src\main.c:17:17
	lui	a1, %hi(randomSeed)
	lw	a0, %lo(randomSeed)(a1)
	.loc	1 17 28 is_stmt 0               # test-rom\src\main.c:17:28
	slli	a2, a0, 13
	.loc	1 17 14                         # test-rom\src\main.c:17:14
	xor	a0, a2, a0
	.loc	1 18 28 is_stmt 1               # test-rom\src\main.c:18:28
	srli	a2, a0, 17
	.loc	1 18 14 is_stmt 0               # test-rom\src\main.c:18:14
	xor	a0, a2, a0
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28
	slli	a2, a0, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14
	xor	a0, a2, a0
	sw	a0, %lo(randomSeed)(a1)
	.cfi_def_cfa sp, 16
	.loc	1 20 3 epilogue_begin is_stmt 1 # test-rom\src\main.c:20:3
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
.Ltmp1:
.Lfunc_end0:
	.size	Random, .Lfunc_end0-Random
	.cfi_endproc
                                        # -- End function
	.globl	Draw                            # -- Begin function Draw
	.p2align	2
	.type	Draw,@function
Draw:                                   # @Draw
.Lfunc_begin1:
	.loc	1 29 0                          # test-rom\src\main.c:29:0
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
	lw	t0, 0(s0)
.Ltmp2:
	.loc	1 34 41 prologue_end            # test-rom\src\main.c:34:41
	slli	a0, a0, 16
	lui	t1, 16
	addi	t1, t1, -1
	.loc	1 34 50 is_stmt 0               # test-rom\src\main.c:34:50
	and	a1, a1, t1
	.loc	1 35 50                         # test-rom\src\main.c:35:50
	and	a3, a3, t1
	.loc	1 36 50                         # test-rom\src\main.c:36:50
	and	a5, a5, t1
	.loc	1 37 50                         # test-rom\src\main.c:37:50
	and	a7, a7, t1
	lui	t1, 720896
	.loc	1 35 41                         # test-rom\src\main.c:35:41
	slli	a2, a2, 16
	.loc	1 36 41                         # test-rom\src\main.c:36:41
	slli	a4, a4, 16
	.loc	1 37 41                         # test-rom\src\main.c:37:41
	slli	a6, a6, 16
	.loc	1 34 47                         # test-rom\src\main.c:34:47
	or	a0, a0, a1
	.loc	1 35 47                         # test-rom\src\main.c:35:47
	or	a2, a2, a3
	.loc	1 36 47                         # test-rom\src\main.c:36:47
	or	a4, a4, a5
	.loc	1 37 47                         # test-rom\src\main.c:37:47
	or	a1, a6, a7
	.loc	1 34 20 is_stmt 1               # test-rom\src\main.c:34:20
	sw	a0, 0(t1)
	.loc	1 35 20                         # test-rom\src\main.c:35:20
	sw	a2, 0(t1)
	.loc	1 36 20                         # test-rom\src\main.c:36:20
	sw	a4, 0(t1)
	.loc	1 37 20                         # test-rom\src\main.c:37:20
	sw	a1, 0(t1)
	.loc	1 38 20                         # test-rom\src\main.c:38:20
	sw	t0, 0(t1)
	.cfi_def_cfa sp, 16
	.loc	1 39 1 epilogue_begin           # test-rom\src\main.c:39:1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
.Ltmp3:
.Lfunc_end1:
	.size	Draw, .Lfunc_end1-Draw
	.cfi_endproc
                                        # -- End function
	.globl	DrawRectangle                   # -- Begin function DrawRectangle
	.p2align	2
	.type	DrawRectangle,@function
DrawRectangle:                          # @DrawRectangle
.Lfunc_begin2:
	.loc	1 41 0                          # test-rom\src\main.c:41:0
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
.Ltmp4:
	.loc	1 44 7 prologue_end             # test-rom\src\main.c:44:7
	add	a2, a2, a0
	.loc	1 45 18 is_stmt 0               # test-rom\src\main.c:45:18
	add	a3, a3, a1
.Ltmp5:
	.loc	1 34 41                         # test-rom\src\main.c:34:41 @[ test-rom\src\main.c:42:3 ]
	slli	a0, a0, 16
	lui	a5, 16
	lui	a6, 720896
	addi	a5, a5, -1
	.loc	1 35 41                         # test-rom\src\main.c:35:41 @[ test-rom\src\main.c:42:3 ]
	slli	a2, a2, 16
	.loc	1 34 50                         # test-rom\src\main.c:34:50 @[ test-rom\src\main.c:42:3 ]
	and	a1, a1, a5
	.loc	1 36 50                         # test-rom\src\main.c:36:50 @[ test-rom\src\main.c:42:3 ]
	and	a3, a3, a5
	.loc	1 34 47                         # test-rom\src\main.c:34:47 @[ test-rom\src\main.c:42:3 ]
	or	a5, a0, a1
	.loc	1 35 47                         # test-rom\src\main.c:35:47 @[ test-rom\src\main.c:42:3 ]
	or	a1, a2, a1
	.loc	1 36 47                         # test-rom\src\main.c:36:47 @[ test-rom\src\main.c:42:3 ]
	or	a2, a2, a3
	.loc	1 37 47                         # test-rom\src\main.c:37:47 @[ test-rom\src\main.c:42:3 ]
	or	a0, a0, a3
	.loc	1 34 20 is_stmt 1               # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:42:3 ]
	sw	a5, 0(a6)
	.loc	1 35 20                         # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 ]
	sw	a1, 0(a6)
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 ]
	sw	a2, 0(a6)
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:42:3 ]
	sw	a0, 0(a6)
	.loc	1 38 20                         # test-rom\src\main.c:38:20 @[ test-rom\src\main.c:42:3 ]
	sw	a4, 0(a6)
.Ltmp6:
	.cfi_def_cfa sp, 16
	.loc	1 49 1 epilogue_begin           # test-rom\src\main.c:49:1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
.Ltmp7:
.Lfunc_end2:
	.size	DrawRectangle, .Lfunc_end2-DrawRectangle
	.cfi_endproc
                                        # -- End function
	.globl	createStar                      # -- Begin function createStar
	.p2align	2
	.type	createStar,@function
createStar:                             # @createStar
.Lfunc_begin3:
	.loc	1 71 0                          # test-rom\src\main.c:71:0
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
.Ltmp8:
	.loc	1 17 17 prologue_end            # test-rom\src\main.c:17:17 @[ test-rom\src\main.c:72:13 ]
	lui	a1, %hi(randomSeed)
	lui	a2, 142785
	lw	a3, %lo(randomSeed)(a1)
	li	a4, 940
	lui	a5, 59919
	addi	a2, a2, -749
	.loc	1 17 28 is_stmt 0               # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:72:13 ]
	slli	a6, a3, 13
	.loc	1 17 14                         # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:72:13 ]
	xor	a3, a6, a3
	.loc	1 18 28 is_stmt 1               # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:72:13 ]
	srli	a6, a3, 17
	.loc	1 18 14 is_stmt 0               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:72:13 ]
	xor	a3, a6, a3
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:72:13 ]
	slli	a6, a3, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:72:13 ]
	xor	a3, a6, a3
.Ltmp9:
	.loc	1 72 22                         # test-rom\src\main.c:72:22
	srli	a6, a3, 2
	mulhu	a2, a6, a2
.Ltmp10:
	.loc	1 17 28 is_stmt 1               # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:73:13 ]
	slli	a6, a3, 13
	.loc	1 17 14 is_stmt 0               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:73:13 ]
	xor	a6, a6, a3
.Ltmp11:
	.loc	1 72 22                         # test-rom\src\main.c:72:22
	srli	a2, a2, 5
	mul	a2, a2, a4
.Ltmp12:
	.loc	1 18 28 is_stmt 1               # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:73:13 ]
	srli	a4, a6, 17
	.loc	1 18 14 is_stmt 0               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:73:13 ]
	xor	a4, a4, a6
	li	a6, 560
	addi	a5, a5, -1521
.Ltmp13:
	.loc	1 72 22                         # test-rom\src\main.c:72:22
	sub	a3, a3, a2
.Ltmp14:
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:73:13 ]
	slli	a2, a4, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:73:13 ]
	xor	a2, a2, a4
.Ltmp15:
	.loc	1 73 22                         # test-rom\src\main.c:73:22
	srli	a4, a2, 4
	mulhu	a4, a4, a5
.Ltmp16:
	.loc	1 17 28 is_stmt 1               # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:74:18 ]
	slli	a5, a2, 13
	.loc	1 17 14 is_stmt 0               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:74:18 ]
	xor	a5, a5, a2
.Ltmp17:
	.loc	1 73 22                         # test-rom\src\main.c:73:22
	srli	a4, a4, 1
	mul	a4, a4, a6
.Ltmp18:
	.loc	1 18 28 is_stmt 1               # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:74:18 ]
	srli	a6, a5, 17
	.loc	1 18 14 is_stmt 0               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:74:18 ]
	xor	a5, a6, a5
.Ltmp19:
	.loc	1 73 22                         # test-rom\src\main.c:73:22
	sub	a2, a2, a4
	lui	a4, 559241
	addi	a4, a4, -1911
	.loc	1 72 11 is_stmt 1               # test-rom\src\main.c:72:11
	sw	a3, 0(a0)
.Ltmp20:
	.loc	1 19 28                         # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:74:18 ]
	slli	a3, a5, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:74:18 ]
	xor	a3, a3, a5
.Ltmp21:
	.loc	1 74 27                         # test-rom\src\main.c:74:27
	mulhu	a4, a3, a4
.Ltmp22:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:75:17 ]
	slli	a5, a3, 13
.Ltmp23:
	.loc	1 74 27                         # test-rom\src\main.c:74:27
	srli	a4, a4, 3
.Ltmp24:
	.loc	1 17 14 is_stmt 1               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:75:17 ]
	xor	a5, a5, a3
.Ltmp25:
	.loc	1 74 27 is_stmt 0               # test-rom\src\main.c:74:27
	add	a3, a3, a4
	slli	a4, a4, 4
	sub	a3, a3, a4
.Ltmp26:
	.loc	1 18 28 is_stmt 1               # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:75:17 ]
	srli	a4, a5, 17
	.loc	1 18 14 is_stmt 0               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:75:17 ]
	xor	a4, a4, a5
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:75:17 ]
	slli	a5, a4, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:75:17 ]
	xor	a4, a5, a4
	lui	a5, 699051
	addi	a5, a5, -1365
	sw	a4, %lo(randomSeed)(a1)
.Ltmp27:
	.loc	1 75 26                         # test-rom\src\main.c:75:26
	mulhu	a1, a4, a5
	andi	a5, a1, -4
	sub	a4, a4, a5
	.loc	1 74 33                         # test-rom\src\main.c:74:33
	addi	a3, a3, 3
	.loc	1 75 26                         # test-rom\src\main.c:75:26
	srli	a1, a1, 2
	slli	a1, a1, 1
	sub	a4, a4, a1
	.loc	1 75 31                         # test-rom\src\main.c:75:31
	addi	a4, a4, 1
	.loc	1 73 11 is_stmt 1               # test-rom\src\main.c:73:11
	sw	a2, 4(a0)
	.loc	1 74 15                         # test-rom\src\main.c:74:15
	sw	a3, 8(a0)
	.loc	1 75 14                         # test-rom\src\main.c:75:14
	sw	a4, 12(a0)
	.cfi_def_cfa sp, 16
	.loc	1 76 1 epilogue_begin           # test-rom\src\main.c:76:1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
.Ltmp28:
.Lfunc_end3:
	.size	createStar, .Lfunc_end3-createStar
	.cfi_endproc
                                        # -- End function
	.globl	init                            # -- Begin function init
	.p2align	2
	.type	init,@function
init:                                   # @init
.Lfunc_begin4:
	.loc	1 78 0                          # test-rom\src\main.c:78:0
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
	lui	a3, 720896
	li	a7, 470
	li	t0, 280
	li	t1, 200
	li	a4, 300
	li	a5, 1
	lui	t2, %hi(randomSeed)
.Ltmp29:
	.loc	1 88 3 prologue_end             # test-rom\src\main.c:88:3
	addi	a1, a0, 36
	lui	a6, 12
	lui	t3, 142785
	li	a2, 940
	lui	t4, 59919
	.loc	1 79 30 is_stmt 0               # test-rom\src\main.c:79:30
	lw	t5, 4(a3)
	.loc	1 85 17 is_stmt 1               # test-rom\src\main.c:85:17
	sw	a4, 16(a0)
	.loc	1 86 25                         # test-rom\src\main.c:86:25
	sw	a5, 20(a0)
	li	a3, 560
	addi	a6, a6, -1116
	addi	a4, t3, -749
	addi	a5, t4, -1521
	.loc	1 88 3                          # test-rom\src\main.c:88:3
	add	a6, a0, a6
	.loc	1 79 28                         # test-rom\src\main.c:79:28
	sw	t5, 0(a0)
	.loc	1 81 18                         # test-rom\src\main.c:81:18
	sw	a7, 4(a0)
	.loc	1 82 18                         # test-rom\src\main.c:82:18
	sw	t0, 8(a0)
	.loc	1 84 17                         # test-rom\src\main.c:84:17
	sw	t1, 12(a0)
	lw	t0, %lo(randomSeed)(t2)
	lui	a0, 559241
	addi	a0, a0, -1911
	lui	a7, 699051
	addi	a7, a7, -1365
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
.Ltmp30:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 ] ]
	slli	t1, t0, 13
	.loc	1 17 14 is_stmt 0               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 ] ]
	xor	t0, t1, t0
	.loc	1 18 28 is_stmt 1               # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 ] ]
	srli	t1, t0, 17
	.loc	1 18 14 is_stmt 0               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 ] ]
	xor	t0, t1, t0
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 ] ]
	slli	t1, t0, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 ] ]
	xor	t0, t1, t0
.Ltmp31:
	.loc	1 72 22                         # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:89:5 ]
	srli	t1, t0, 2
.Ltmp32:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 ] ]
	slli	t2, t0, 13
.Ltmp33:
	.loc	1 72 22                         # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:89:5 ]
	mulhu	t1, t1, a4
.Ltmp34:
	.loc	1 17 14 is_stmt 1               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 ] ]
	xor	t2, t2, t0
.Ltmp35:
	.loc	1 72 22 is_stmt 0               # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:89:5 ]
	srli	t1, t1, 5
.Ltmp36:
	.loc	1 18 28                         # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 ] ]
	srli	t3, t2, 17
.Ltmp37:
	.loc	1 72 22                         # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:89:5 ]
	mul	t1, t1, a2
.Ltmp38:
	.loc	1 18 14 is_stmt 1               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 ] ]
	xor	t2, t3, t2
.Ltmp39:
	.loc	1 72 22 is_stmt 0               # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:89:5 ]
	sub	t1, t0, t1
.Ltmp40:
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 ] ]
	slli	t0, t2, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 ] ]
	xor	t0, t0, t2
.Ltmp41:
	.loc	1 73 22                         # test-rom\src\main.c:73:22 @[ test-rom\src\main.c:89:5 ]
	srli	t2, t0, 4
.Ltmp42:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 ] ]
	slli	t3, t0, 13
.Ltmp43:
	.loc	1 73 22                         # test-rom\src\main.c:73:22 @[ test-rom\src\main.c:89:5 ]
	mulhu	t2, t2, a5
.Ltmp44:
	.loc	1 17 14 is_stmt 1               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 ] ]
	xor	t3, t3, t0
.Ltmp45:
	.loc	1 73 22 is_stmt 0               # test-rom\src\main.c:73:22 @[ test-rom\src\main.c:89:5 ]
	srli	t2, t2, 1
.Ltmp46:
	.loc	1 18 28                         # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 ] ]
	srli	t4, t3, 17
.Ltmp47:
	.loc	1 73 22                         # test-rom\src\main.c:73:22 @[ test-rom\src\main.c:89:5 ]
	mul	t2, t2, a3
.Ltmp48:
	.loc	1 18 14 is_stmt 1               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 ] ]
	xor	t3, t4, t3
.Ltmp49:
	.loc	1 73 22 is_stmt 0               # test-rom\src\main.c:73:22 @[ test-rom\src\main.c:89:5 ]
	sub	t2, t0, t2
.Ltmp50:
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 ] ]
	slli	t0, t3, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 ] ]
	xor	t0, t0, t3
.Ltmp51:
	.loc	1 74 27                         # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:89:5 ]
	mulhu	t3, t0, a0
.Ltmp52:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 ] ]
	slli	t4, t0, 13
.Ltmp53:
	.loc	1 74 27                         # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:89:5 ]
	srli	t3, t3, 3
.Ltmp54:
	.loc	1 17 14 is_stmt 1               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 ] ]
	xor	t4, t4, t0
.Ltmp55:
	.loc	1 74 27 is_stmt 0               # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:89:5 ]
	slli	t5, t3, 4
	add	t0, t0, t3
.Ltmp56:
	.loc	1 18 28                         # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 ] ]
	srli	t3, t4, 17
.Ltmp57:
	.loc	1 74 27                         # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:89:5 ]
	sub	t5, t0, t5
.Ltmp58:
	.loc	1 18 14 is_stmt 1               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 ] ]
	xor	t0, t3, t4
	.loc	1 19 28                         # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 ] ]
	slli	t3, t0, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 ] ]
	xor	t0, t3, t0
.Ltmp59:
	.loc	1 75 26                         # test-rom\src\main.c:75:26 @[ test-rom\src\main.c:89:5 ]
	mulhu	t3, t0, a7
	andi	t4, t3, -4
	srli	t3, t3, 1
	andi	t3, t3, -2
	sub	t4, t0, t4
	sub	t3, t4, t3
	.loc	1 74 33                         # test-rom\src\main.c:74:33 @[ test-rom\src\main.c:89:5 ]
	addi	t5, t5, 3
	.loc	1 75 31                         # test-rom\src\main.c:75:31 @[ test-rom\src\main.c:89:5 ]
	addi	t3, t3, 1
	.loc	1 72 11 is_stmt 1               # test-rom\src\main.c:72:11 @[ test-rom\src\main.c:89:5 ]
	sw	t1, -12(a1)
	.loc	1 73 11                         # test-rom\src\main.c:73:11 @[ test-rom\src\main.c:89:5 ]
	sw	t2, -8(a1)
	.loc	1 74 15                         # test-rom\src\main.c:74:15 @[ test-rom\src\main.c:89:5 ]
	sw	t5, -4(a1)
	.loc	1 75 14                         # test-rom\src\main.c:75:14 @[ test-rom\src\main.c:89:5 ]
	sw	t3, 0(a1)
.Ltmp60:
	.loc	1 88 21                         # test-rom\src\main.c:88:21
	addi	a1, a1, 16
	.loc	1 88 3                          # test-rom\src\main.c:88:3
	bne	a1, a6, .LBB4_1
# %bb.2:
.Ltmp61:
	.loc	1 0 0 is_stmt 0                 # test-rom\src\main.c:0 @[ test-rom\src\main.c:0 @[ test-rom\src\main.c:89:5 ] ]
	lui	a0, %hi(randomSeed)
	sw	t0, %lo(randomSeed)(a0)
.Ltmp62:
	.cfi_def_cfa sp, 16
	.loc	1 91 1 epilogue_begin is_stmt 1 # test-rom\src\main.c:91:1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
.Ltmp63:
.Lfunc_end4:
	.size	init, .Lfunc_end4-init
	.cfi_endproc
                                        # -- End function
	.globl	update                          # -- Begin function update
	.p2align	2
	.type	update,@function
update:                                 # @update
.Lfunc_begin5:
	.loc	1 93 0                          # test-rom\src\main.c:93:0
	.cfi_startproc
# %bb.0:
	lui	a1, 786432
.Ltmp64:
	.loc	1 94 38 prologue_end            # test-rom\src\main.c:94:38
	lw	a3, 0(a1)
	.loc	1 95 37                         # test-rom\src\main.c:95:37
	lw	a2, 4(a1)
	.loc	1 96 35                         # test-rom\src\main.c:96:35
	lw	a1, 8(a1)
	.loc	1 98 7                          # test-rom\src\main.c:98:7
	andi	a4, a3, 1
	.loc	1 98 23 is_stmt 0               # test-rom\src\main.c:98:23
	bnez	a4, .LBB5_3
# %bb.1:
	.loc	1 0 23                          # test-rom\src\main.c:0:23
	andi	a4, a2, 32
	.loc	1 98 23 is_stmt 1               # test-rom\src\main.c:98:23
	bnez	a4, .LBB5_3
# %bb.2:
	.loc	1 0 23 is_stmt 0                # test-rom\src\main.c:0:23
	andi	a4, a1, 32
	.loc	1 98 23 is_stmt 1               # test-rom\src\main.c:98:23
	beqz	a4, .LBB5_4
.LBB5_3:
	.loc	1 99 20                         # test-rom\src\main.c:99:20
	lw	a4, 4(a0)
	addi	a4, a4, -5
	sw	a4, 4(a0)
.LBB5_4:
	.loc	1 101 7                         # test-rom\src\main.c:101:7
	andi	a4, a3, 4
	.loc	1 101 24 is_stmt 0              # test-rom\src\main.c:101:24
	bnez	a4, .LBB5_7
# %bb.5:
	.loc	1 0 24                          # test-rom\src\main.c:0:24
	andi	a4, a2, 64
	.loc	1 101 24 is_stmt 1              # test-rom\src\main.c:101:24
	bnez	a4, .LBB5_7
# %bb.6:
	.loc	1 0 24 is_stmt 0                # test-rom\src\main.c:0:24
	andi	a4, a1, 64
	.loc	1 101 24 is_stmt 1              # test-rom\src\main.c:101:24
	beqz	a4, .LBB5_8
.LBB5_7:
	.loc	1 102 20                        # test-rom\src\main.c:102:20
	lw	a4, 4(a0)
	addi	a4, a4, 5
	sw	a4, 4(a0)
.LBB5_8:
	.loc	1 104 7                         # test-rom\src\main.c:104:7
	andi	a4, a3, 8
	.loc	1 104 21 is_stmt 0              # test-rom\src\main.c:104:21
	bnez	a4, .LBB5_11
# %bb.9:
	.loc	1 0 21                          # test-rom\src\main.c:0:21
	andi	a4, a2, 16
	.loc	1 104 21 is_stmt 1              # test-rom\src\main.c:104:21
	bnez	a4, .LBB5_11
# %bb.10:
	.loc	1 0 21 is_stmt 0                # test-rom\src\main.c:0:21
	andi	a4, a1, 16
	.loc	1 104 21 is_stmt 1              # test-rom\src\main.c:104:21
	beqz	a4, .LBB5_12
.LBB5_11:
	.loc	1 105 20                        # test-rom\src\main.c:105:20
	lw	a4, 8(a0)
	addi	a4, a4, -5
	sw	a4, 8(a0)
.LBB5_12:
	.loc	1 107 7                         # test-rom\src\main.c:107:7
	andi	a3, a3, 2
	.loc	1 107 23 is_stmt 0              # test-rom\src\main.c:107:23
	bnez	a3, .LBB5_15
# %bb.13:
	.loc	1 0 23                          # test-rom\src\main.c:0:23
	andi	a2, a2, 128
	.loc	1 107 23 is_stmt 1              # test-rom\src\main.c:107:23
	bnez	a2, .LBB5_15
# %bb.14:
	.loc	1 0 23 is_stmt 0                # test-rom\src\main.c:0:23
	andi	a1, a1, 128
	.loc	1 107 23 is_stmt 1              # test-rom\src\main.c:107:23
	beqz	a1, .LBB5_16
.LBB5_15:
	.loc	1 108 20                        # test-rom\src\main.c:108:20
	lw	a1, 8(a0)
	addi	a1, a1, 5
	sw	a1, 8(a0)
.LBB5_16:
	.loc	1 0 20 is_stmt 0                # test-rom\src\main.c:0:20
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
	lui	a1, %hi(randomSeed)
	.loc	1 111 3 is_stmt 1               # test-rom\src\main.c:111:3
	addi	a2, a0, 36
	lui	a5, 12
	li	a3, 569
	lui	a6, 142785
	li	a4, 940
	lui	a7, 559241
	lw	t1, %lo(randomSeed)(a1)
	addi	t0, a5, -1116
	addi	a5, a6, -749
	add	a6, a0, t0
	addi	a7, a7, -1911
	lui	t0, 699051
	addi	t0, t0, -1365
	j	.LBB5_19
.LBB5_17:                               #   in Loop: Header=BB5_19 Depth=1
.Ltmp65:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:115:7 ] ]
	slli	t2, t1, 13
	.loc	1 17 14 is_stmt 0               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:115:7 ] ]
	xor	t1, t2, t1
	.loc	1 18 28 is_stmt 1               # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:115:7 ] ]
	srli	t2, t1, 17
	.loc	1 18 14 is_stmt 0               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:115:7 ] ]
	xor	t1, t2, t1
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:115:7 ] ]
	slli	t2, t1, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:115:7 ] ]
	xor	t1, t2, t1
.Ltmp66:
	.loc	1 72 22                         # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:115:7 ]
	srli	t2, t1, 2
.Ltmp67:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:115:7 ] ]
	slli	t3, t1, 13
.Ltmp68:
	.loc	1 72 22                         # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:115:7 ]
	mulhu	t2, t2, a5
.Ltmp69:
	.loc	1 17 14 is_stmt 1               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:115:7 ] ]
	xor	t3, t3, t1
.Ltmp70:
	.loc	1 72 22 is_stmt 0               # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:115:7 ]
	srli	t2, t2, 5
.Ltmp71:
	.loc	1 18 28                         # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:115:7 ] ]
	srli	t4, t3, 17
.Ltmp72:
	.loc	1 72 22                         # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:115:7 ]
	mul	t2, t2, a4
.Ltmp73:
	.loc	1 18 14 is_stmt 1               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:115:7 ] ]
	xor	t3, t4, t3
.Ltmp74:
	.loc	1 72 22 is_stmt 0               # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:115:7 ]
	sub	t1, t1, t2
.Ltmp75:
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:115:7 ] ]
	slli	t2, t3, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:115:7 ] ]
	xor	t2, t2, t3
.Ltmp76:
	.loc	1 17 28 is_stmt 1               # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:115:7 ] ]
	slli	t3, t2, 13
	.loc	1 17 14 is_stmt 0               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:115:7 ] ]
	xor	t2, t3, t2
	.loc	1 18 28 is_stmt 1               # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:115:7 ] ]
	srli	t3, t2, 17
	.loc	1 18 14 is_stmt 0               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:115:7 ] ]
	xor	t2, t3, t2
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:115:7 ] ]
	slli	t3, t2, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:115:7 ] ]
	xor	t2, t3, t2
.Ltmp77:
	.loc	1 74 27                         # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:115:7 ]
	mulhu	t3, t2, a7
.Ltmp78:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:115:7 ] ]
	slli	t4, t2, 13
.Ltmp79:
	.loc	1 74 27                         # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:115:7 ]
	srli	t3, t3, 3
.Ltmp80:
	.loc	1 17 14 is_stmt 1               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:115:7 ] ]
	xor	t4, t4, t2
.Ltmp81:
	.loc	1 74 27 is_stmt 0               # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:115:7 ]
	add	t2, t2, t3
	slli	t3, t3, 4
	sub	t2, t2, t3
.Ltmp82:
	.loc	1 18 28 is_stmt 1               # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:115:7 ] ]
	srli	t3, t4, 17
	.loc	1 18 14 is_stmt 0               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:115:7 ] ]
	xor	t3, t3, t4
.Ltmp83:
	.loc	1 74 33                         # test-rom\src\main.c:74:33 @[ test-rom\src\main.c:115:7 ]
	addi	t2, t2, 3
.Ltmp84:
	.loc	1 19 28                         # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:115:7 ] ]
	slli	t4, t3, 5
.Ltmp85:
	.loc	1 72 11 is_stmt 1               # test-rom\src\main.c:72:11 @[ test-rom\src\main.c:115:7 ]
	sw	t1, -12(a2)
	.loc	1 74 15                         # test-rom\src\main.c:74:15 @[ test-rom\src\main.c:115:7 ]
	sw	t2, -4(a2)
.Ltmp86:
	.loc	1 19 14                         # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:115:7 ] ]
	xor	t1, t4, t3
	sw	t1, %lo(randomSeed)(a1)
.Ltmp87:
	.loc	1 75 26                         # test-rom\src\main.c:75:26 @[ test-rom\src\main.c:115:7 ]
	mulhu	t2, t1, t0
	andi	t3, t2, -4
	srli	t2, t2, 2
	slli	t2, t2, 1
	sub	t3, t1, t3
	sub	t2, t3, t2
	.loc	1 75 31 is_stmt 0               # test-rom\src\main.c:75:31 @[ test-rom\src\main.c:115:7 ]
	addi	t2, t2, 1
	.loc	1 75 14                         # test-rom\src\main.c:75:14 @[ test-rom\src\main.c:115:7 ]
	sw	t2, 0(a2)
	li	t2, -20
.Ltmp88:
.LBB5_18:                               #   in Loop: Header=BB5_19 Depth=1
	.loc	1 0 0                           # test-rom\src\main.c:0
	sw	t2, -8(a2)
	.loc	1 111 21 is_stmt 1              # test-rom\src\main.c:111:21
	addi	a2, a2, 16
	.loc	1 111 3                         # test-rom\src\main.c:111:3
	beq	a2, a6, .LBB5_21
.LBB5_19:                               # =>This Inner Loop Header: Depth=1
	.loc	1 112 25                        # test-rom\src\main.c:112:25
	lw	t2, -8(a2)
	.loc	1 112 27 is_stmt 0              # test-rom\src\main.c:112:27
	blt	a3, t2, .LBB5_17
# %bb.20:                               #   in Loop: Header=BB5_19 Depth=1
	.loc	1 113 44 is_stmt 1              # test-rom\src\main.c:113:44
	lw	t3, -4(a2)
	.loc	1 113 25 is_stmt 0              # test-rom\src\main.c:113:25
	add	t2, t3, t2
	.loc	1 114 5                         # test-rom\src\main.c:114:5
	j	.LBB5_18
.LBB5_21:
	.loc	1 120 27                        # test-rom\src\main.c:120:27
	lw	a1, 20(a0)
	.loc	1 120 17                        # test-rom\src\main.c:120:17
	lw	a2, 12(a0)
	.loc	1 120 42                        # test-rom\src\main.c:120:42
	slli	a3, a1, 1
	add	a2, a2, a1
	.loc	1 120 17                        # test-rom\src\main.c:120:17
	add	a2, a2, a3
	.loc	1 123 43 is_stmt 1              # test-rom\src\main.c:123:43
	addi	a3, a2, -911
	li	a4, -881
	.loc	1 120 17                        # test-rom\src\main.c:120:17
	sw	a2, 12(a0)
	.cfi_def_cfa sp, 16
	.loc	1 123 43 epilogue_begin         # test-rom\src\main.c:123:43
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 16
	.cfi_def_cfa_offset 0
	bgeu	a3, a4, .LBB5_23
# %bb.22:
	.loc	1 124 27                        # test-rom\src\main.c:124:27
	neg	a1, a1
	sw	a1, 20(a0)
.LBB5_23:
	.loc	1 126 1                         # test-rom\src\main.c:126:1
	ret
.Ltmp89:
.Lfunc_end5:
	.size	update, .Lfunc_end5-update
	.cfi_endproc
                                        # -- End function
	.globl	render                          # -- Begin function render
	.p2align	2
	.type	render,@function
render:                                 # @render
.Lfunc_begin6:
	.loc	1 128 0                         # test-rom\src\main.c:128:0
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
	lui	a1, 15040
	lui	a2, 16
	lui	a3, 720896
	li	a5, 560
	li	a6, 255
	addi	a4, a0, 24
.Ltmp90:
	.loc	1 129 3 prologue_end            # test-rom\src\main.c:129:3
	lw	zero, 0(a3)
.Ltmp91:
	.loc	1 34 20                         # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:131:3 ] ]
	sw	zero, 0(a3)
	.loc	1 35 20                         # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:131:3 ] ]
	sw	a1, 0(a3)
	addi	a1, a1, 560
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:131:3 ] ]
	sw	a1, 0(a3)
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:131:3 ] ]
	sw	a5, 0(a3)
	lui	a5, 12
	addi	a2, a2, -1
	.loc	1 38 20                         # test-rom\src\main.c:38:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:131:3 ] ]
	sw	a6, 0(a3)
	addi	a5, a5, -1128
.Ltmp92:
	.loc	1 133 3                         # test-rom\src\main.c:133:3
	add	a5, a0, a5
	lui	a6, %hi(randomSeed)
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	.loc	1 134 17                        # test-rom\src\main.c:134:17
	lw	a7, 4(a4)
	lw	t0, 12(a4)
	lw	t1, 0(a4)
.Ltmp93:
	.loc	1 17 17 is_stmt 0               # test-rom\src\main.c:17:17 @[ test-rom\src\main.c:141:7 ]
	lw	t2, %lo(randomSeed)(a6)
.Ltmp94:
	.loc	1 137 22                        # test-rom\src\main.c:137:22
	sub	t3, a7, t0
	.loc	1 138 14                        # test-rom\src\main.c:138:14
	add	t4, t0, t1
	.loc	1 139 22                        # test-rom\src\main.c:139:22
	add	t5, t0, a7
	.loc	1 140 14                        # test-rom\src\main.c:140:14
	sub	t0, t1, t0
.Ltmp95:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:141:7 ]
	slli	t6, t2, 13
.Ltmp96:
	.loc	1 34 41                         # test-rom\src\main.c:34:41 @[ test-rom\src\main.c:136:5 ]
	slli	t1, t1, 16
	.loc	1 35 50                         # test-rom\src\main.c:35:50 @[ test-rom\src\main.c:136:5 ]
	and	a7, a7, a2
.Ltmp97:
	.loc	1 17 14 is_stmt 1               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:141:7 ]
	xor	t2, t6, t2
.Ltmp98:
	.loc	1 34 50 is_stmt 0               # test-rom\src\main.c:34:50 @[ test-rom\src\main.c:136:5 ]
	and	t3, t3, a2
	.loc	1 35 41                         # test-rom\src\main.c:35:41 @[ test-rom\src\main.c:136:5 ]
	slli	t4, t4, 16
	.loc	1 36 50                         # test-rom\src\main.c:36:50 @[ test-rom\src\main.c:136:5 ]
	and	t5, t5, a2
	.loc	1 37 41                         # test-rom\src\main.c:37:41 @[ test-rom\src\main.c:136:5 ]
	slli	t0, t0, 16
.Ltmp99:
	.loc	1 18 28                         # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:141:7 ]
	srli	t6, t2, 17
.Ltmp100:
	.loc	1 34 47                         # test-rom\src\main.c:34:47 @[ test-rom\src\main.c:136:5 ]
	or	t3, t3, t1
	.loc	1 35 47                         # test-rom\src\main.c:35:47 @[ test-rom\src\main.c:136:5 ]
	or	t4, t4, a7
	.loc	1 36 47                         # test-rom\src\main.c:36:47 @[ test-rom\src\main.c:136:5 ]
	or	t1, t5, t1
	.loc	1 37 47                         # test-rom\src\main.c:37:47 @[ test-rom\src\main.c:136:5 ]
	or	a7, t0, a7
.Ltmp101:
	.loc	1 18 14 is_stmt 1               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:141:7 ]
	xor	t0, t6, t2
	.loc	1 19 28                         # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:141:7 ]
	slli	t2, t0, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:141:7 ]
	xor	t0, t2, t0
	sw	t0, %lo(randomSeed)(a6)
.Ltmp102:
	.loc	1 141 16                        # test-rom\src\main.c:141:16
	ori	t0, t0, 128
.Ltmp103:
	.loc	1 34 20 is_stmt 1               # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:136:5 ]
	sw	t3, 0(a3)
	.loc	1 35 20                         # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:136:5 ]
	sw	t4, 0(a3)
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:136:5 ]
	sw	t1, 0(a3)
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:136:5 ]
	sw	a7, 0(a3)
.Ltmp104:
	.loc	1 133 21                        # test-rom\src\main.c:133:21
	addi	a4, a4, 16
.Ltmp105:
	.loc	1 38 20                         # test-rom\src\main.c:38:20 @[ test-rom\src\main.c:136:5 ]
	sw	t0, 0(a3)
.Ltmp106:
	.loc	1 133 3                         # test-rom\src\main.c:133:3
	bne	a4, a5, .LBB6_1
# %bb.2:
	.loc	1 145 24 is_stmt 0              # test-rom\src\main.c:145:24
	lw	a3, 12(a0)
	.loc	1 145 44                        # test-rom\src\main.c:145:44
	lw	a7, 16(a0)
	.loc	1 145 37                        # test-rom\src\main.c:145:37
	addi	a4, a2, -4
	lui	a5, 1048256
	lui	a6, 320
	add	t0, a7, a4
.Ltmp107:
	.loc	1 45 18                         # test-rom\src\main.c:45:18 @[ test-rom\src\main.c:145:3 ]
	addi	a7, a7, 5
.Ltmp108:
	.loc	1 34 41                         # test-rom\src\main.c:34:41 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	slli	a3, a3, 16
	add	t1, a3, a5
	.loc	1 34 50                         # test-rom\src\main.c:34:50 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	and	t0, t0, a2
	.loc	1 35 41                         # test-rom\src\main.c:35:41 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	add	a3, a3, a6
	.loc	1 36 50                         # test-rom\src\main.c:36:50 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	and	a7, a7, a2
	.loc	1 34 47                         # test-rom\src\main.c:34:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	or	t2, t0, t1
	.loc	1 35 47                         # test-rom\src\main.c:35:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	or	t0, t0, a3
	.loc	1 36 47                         # test-rom\src\main.c:36:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	or	t3, a7, a3
	.loc	1 37 47                         # test-rom\src\main.c:37:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	or	a7, a7, t1
	lui	a3, 720896
	.loc	1 34 20 is_stmt 1               # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	sw	t2, 0(a3)
	lui	t1, 1048560
	addi	t1, t1, 255
	.loc	1 35 20                         # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	sw	t0, 0(a3)
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	sw	t3, 0(a3)
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	sw	a7, 0(a3)
	.loc	1 38 20                         # test-rom\src\main.c:38:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:145:3 ] ]
	sw	t1, 0(a3)
.Ltmp109:
	.loc	1 147 45 is_stmt 0              # test-rom\src\main.c:147:45
	lw	a7, 8(a0)
	.loc	1 147 24                        # test-rom\src\main.c:147:24
	lw	t0, 4(a0)
	lui	t1, 4096
	lui	t2, 1048496
	.loc	1 147 38                        # test-rom\src\main.c:147:38
	add	a4, a7, a4
.Ltmp110:
	.loc	1 45 18                         # test-rom\src\main.c:45:18 @[ test-rom\src\main.c:147:3 ]
	addi	a7, a7, 5
.Ltmp111:
	.loc	1 34 41                         # test-rom\src\main.c:34:41 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	slli	t0, t0, 16
	add	a5, t0, a5
	.loc	1 34 50                         # test-rom\src\main.c:34:50 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	and	a4, a4, a2
	.loc	1 35 41                         # test-rom\src\main.c:35:41 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	add	a6, t0, a6
	.loc	1 36 50                         # test-rom\src\main.c:36:50 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	and	a7, a7, a2
	.loc	1 34 47                         # test-rom\src\main.c:34:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	or	t0, a4, a5
	.loc	1 35 47                         # test-rom\src\main.c:35:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	or	t3, a4, a6
	.loc	1 36 47                         # test-rom\src\main.c:36:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	or	a6, a7, a6
	.loc	1 37 47                         # test-rom\src\main.c:37:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	or	a5, a7, a5
	lui	a7, 80
	.loc	1 34 20 is_stmt 1               # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	sw	t0, 0(a3)
	lui	a4, 800
	addi	t1, t1, -1
	.loc	1 35 20                         # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	sw	t3, 0(a3)
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	sw	a6, 0(a3)
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	sw	a5, 0(a3)
	.loc	1 38 20                         # test-rom\src\main.c:38:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:147:3 ] ]
	sw	t1, 0(a3)
.Ltmp112:
	.loc	1 148 24 is_stmt 0              # test-rom\src\main.c:148:24
	lw	a5, 4(a0)
	li	a6, 50
	lui	t0, 1044480
	.loc	1 148 44                        # test-rom\src\main.c:148:44
	lw	a0, 8(a0)
.Ltmp113:
	.loc	1 34 41                         # test-rom\src\main.c:34:41 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	slli	a5, a5, 16
	add	t2, a5, t2
	.loc	1 35 41                         # test-rom\src\main.c:35:41 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	add	a5, a5, a7
.Ltmp114:
	.loc	1 148 37                        # test-rom\src\main.c:148:37
	addi	a7, a0, 5
.Ltmp115:
	.loc	1 45 18                         # test-rom\src\main.c:45:18 @[ test-rom\src\main.c:148:3 ]
	addi	a0, a0, 35
.Ltmp116:
	.loc	1 34 50                         # test-rom\src\main.c:34:50 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	and	a7, a7, a2
	.loc	1 36 50                         # test-rom\src\main.c:36:50 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	and	a0, a0, a2
	.loc	1 34 47                         # test-rom\src\main.c:34:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	or	a2, a7, t2
	.loc	1 35 47                         # test-rom\src\main.c:35:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	or	a7, a7, a5
	.loc	1 36 47                         # test-rom\src\main.c:36:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	or	a5, a0, a5
	.loc	1 37 47                         # test-rom\src\main.c:37:47 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	or	a0, a0, t2
	lui	t2, 14240
	.loc	1 34 20 is_stmt 1               # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	sw	a2, 0(a3)
	lui	a2, 15040
	.loc	1 35 20                         # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	sw	a7, 0(a3)
.Ltmp117:
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:151:3 ] ]
	addi	a7, a1, -510
.Ltmp118:
	.loc	1 36 20 is_stmt 0               # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	sw	a5, 0(a3)
.Ltmp119:
	.loc	1 35 20 is_stmt 1               # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:152:3 ] ]
	addi	a5, a1, -50
.Ltmp120:
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	sw	a0, 0(a3)
	li	a0, 510
	.loc	1 38 20                         # test-rom\src\main.c:38:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:148:3 ] ]
	sw	t1, 0(a3)
	li	t1, 560
.Ltmp121:
	.loc	1 34 20                         # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:150:3 ] ]
	sw	zero, 0(a3)
	.loc	1 35 20                         # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:150:3 ] ]
	sw	a4, 0(a3)
	addi	a4, a4, 50
	addi	t0, t0, 128
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:150:3 ] ]
	sw	a4, 0(a3)
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:150:3 ] ]
	sw	a6, 0(a3)
	addi	a6, t2, 50
	.loc	1 38 20                         # test-rom\src\main.c:38:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:150:3 ] ]
	sw	t0, 0(a3)
.Ltmp122:
	.loc	1 34 20                         # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:151:3 ] ]
	sw	t2, 0(a3)
.Ltmp123:
	.loc	1 34 20 is_stmt 0               # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:152:3 ] ]
	addi	t2, a6, 460
.Ltmp124:
	.loc	1 35 20 is_stmt 1               # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:151:3 ] ]
	sw	a2, 0(a3)
.Ltmp125:
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:152:3 ] ]
	addi	a2, a6, 510
.Ltmp126:
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:151:3 ] ]
	sw	a7, 0(a3)
.Ltmp127:
	.loc	1 35 20                         # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:153:3 ] ]
	addi	a7, a4, 460
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:153:3 ] ]
	addi	a4, a4, 510
.Ltmp128:
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:151:3 ] ]
	sw	a6, 0(a3)
	.loc	1 38 20                         # test-rom\src\main.c:38:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:151:3 ] ]
	sw	t0, 0(a3)
.Ltmp129:
	.loc	1 34 20                         # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:152:3 ] ]
	sw	t2, 0(a3)
	.loc	1 35 20                         # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:152:3 ] ]
	sw	a5, 0(a3)
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:152:3 ] ]
	sw	a1, 0(a3)
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:152:3 ] ]
	sw	a2, 0(a3)
	.loc	1 38 20                         # test-rom\src\main.c:38:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:152:3 ] ]
	sw	t0, 0(a3)
.Ltmp130:
	.loc	1 34 20                         # test-rom\src\main.c:34:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:153:3 ] ]
	sw	a0, 0(a3)
	.loc	1 35 20                         # test-rom\src\main.c:35:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:153:3 ] ]
	sw	a7, 0(a3)
	.loc	1 36 20                         # test-rom\src\main.c:36:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:153:3 ] ]
	sw	a4, 0(a3)
	.loc	1 37 20                         # test-rom\src\main.c:37:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:153:3 ] ]
	sw	t1, 0(a3)
	.loc	1 38 20                         # test-rom\src\main.c:38:20 @[ test-rom\src\main.c:42:3 @[ test-rom\src\main.c:153:3 ] ]
	sw	t0, 0(a3)
.Ltmp131:
	.cfi_def_cfa sp, 16
	.loc	1 154 1 epilogue_begin          # test-rom\src\main.c:154:1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
.Ltmp132:
.Lfunc_end6:
	.size	render, .Lfunc_end6-render
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   # @main
.Lfunc_begin7:
	.loc	1 156 0                         # test-rom\src\main.c:156:0
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -2032
	.cfi_def_cfa_offset 2032
	sw	ra, 2028(sp)                    # 4-byte Folded Spill
	sw	s0, 2024(sp)                    # 4-byte Folded Spill
	sw	s1, 2020(sp)                    # 4-byte Folded Spill
	sw	s2, 2016(sp)                    # 4-byte Folded Spill
	sw	s3, 2012(sp)                    # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	addi	s0, sp, 2032
	.cfi_def_cfa s0, 0
	lui	a0, 11
	addi	a0, a0, 960
	sub	sp, sp, a0
	lui	a0, 12
	addi	a0, a0, -1104
	sub	s1, s0, a0
	lui	s2, 720896
.Ltmp133:
	.loc	1 157 13 prologue_end           # test-rom\src\main.c:157:13
	lui	a0, 12
	addi	a0, a0, -1128
	sub	a0, s0, a0
	lui	s3, 12
	addi	a2, s3, -1152
	li	a1, 0
	call	memset
.Ltmp134:
	.loc	1 79 30 is_stmt 0               # test-rom\src\main.c:79:30 @[ test-rom\src\main.c:158:3 ]
	lw	a3, 4(s2)
	li	a4, 470
	li	a5, 280
	li	a6, 200
	li	a7, 300
	li	t0, 1
	lui	t1, %hi(randomSeed)
	.loc	1 88 3 is_stmt 1                # test-rom\src\main.c:88:3 @[ test-rom\src\main.c:158:3 ]
	lui	a0, 12
	addi	a0, a0, -1140
	sub	a0, s0, a0
	addi	t2, s3, -1116
	lui	t3, 142785
	li	a1, 940
	lui	t4, 59919
	li	a2, 560
	.loc	1 85 17                         # test-rom\src\main.c:85:17 @[ test-rom\src\main.c:158:3 ]
	sw	a7, 16(s1)
	.loc	1 86 25                         # test-rom\src\main.c:86:25 @[ test-rom\src\main.c:158:3 ]
	sw	t0, 20(s1)
	lui	a7, 559241
	.loc	1 79 28                         # test-rom\src\main.c:79:28 @[ test-rom\src\main.c:158:3 ]
	sw	a3, 0(s1)
	.loc	1 81 18                         # test-rom\src\main.c:81:18 @[ test-rom\src\main.c:158:3 ]
	sw	a4, 4(s1)
	.loc	1 82 18                         # test-rom\src\main.c:82:18 @[ test-rom\src\main.c:158:3 ]
	sw	a5, 8(s1)
	.loc	1 84 17                         # test-rom\src\main.c:84:17 @[ test-rom\src\main.c:158:3 ]
	sw	a6, 12(s1)
	lui	t5, 699051
	lw	t0, %lo(randomSeed)(t1)
	.loc	1 88 3                          # test-rom\src\main.c:88:3 @[ test-rom\src\main.c:158:3 ]
	add	a3, s1, t2
	addi	a4, t3, -749
	addi	a5, t4, -1521
	addi	a6, a7, -1911
	addi	a7, t5, -1365
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
.Ltmp135:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	slli	t1, t0, 13
	.loc	1 17 14 is_stmt 0               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t0, t1, t0
	.loc	1 18 28 is_stmt 1               # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	srli	t1, t0, 17
	.loc	1 18 14 is_stmt 0               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t0, t1, t0
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	slli	t1, t0, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:72:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t0, t1, t0
.Ltmp136:
	.loc	1 72 22                         # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	srli	t1, t0, 2
.Ltmp137:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	slli	t2, t0, 13
.Ltmp138:
	.loc	1 72 22                         # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	mulhu	t1, t1, a4
.Ltmp139:
	.loc	1 17 14 is_stmt 1               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t2, t2, t0
.Ltmp140:
	.loc	1 72 22 is_stmt 0               # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	srli	t1, t1, 5
.Ltmp141:
	.loc	1 18 28                         # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	srli	t3, t2, 17
.Ltmp142:
	.loc	1 72 22                         # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	mul	t1, t1, a1
.Ltmp143:
	.loc	1 18 14 is_stmt 1               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t2, t3, t2
.Ltmp144:
	.loc	1 72 22 is_stmt 0               # test-rom\src\main.c:72:22 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	sub	t1, t0, t1
.Ltmp145:
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	slli	t0, t2, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:73:13 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t0, t0, t2
.Ltmp146:
	.loc	1 73 22                         # test-rom\src\main.c:73:22 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	srli	t2, t0, 4
.Ltmp147:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	slli	t3, t0, 13
.Ltmp148:
	.loc	1 73 22                         # test-rom\src\main.c:73:22 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	mulhu	t2, t2, a5
.Ltmp149:
	.loc	1 17 14 is_stmt 1               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t3, t3, t0
.Ltmp150:
	.loc	1 73 22 is_stmt 0               # test-rom\src\main.c:73:22 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	srli	t2, t2, 1
.Ltmp151:
	.loc	1 18 28                         # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	srli	t4, t3, 17
.Ltmp152:
	.loc	1 73 22                         # test-rom\src\main.c:73:22 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	mul	t2, t2, a2
.Ltmp153:
	.loc	1 18 14 is_stmt 1               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t3, t4, t3
.Ltmp154:
	.loc	1 73 22 is_stmt 0               # test-rom\src\main.c:73:22 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	sub	t2, t0, t2
.Ltmp155:
	.loc	1 19 28 is_stmt 1               # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	slli	t0, t3, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:74:18 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t0, t0, t3
.Ltmp156:
	.loc	1 74 27                         # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	mulhu	t3, t0, a6
.Ltmp157:
	.loc	1 17 28                         # test-rom\src\main.c:17:28 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	slli	t4, t0, 13
.Ltmp158:
	.loc	1 74 27                         # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	srli	t3, t3, 3
.Ltmp159:
	.loc	1 17 14 is_stmt 1               # test-rom\src\main.c:17:14 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t4, t4, t0
.Ltmp160:
	.loc	1 74 27 is_stmt 0               # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	slli	t5, t3, 4
	add	t0, t0, t3
.Ltmp161:
	.loc	1 18 28                         # test-rom\src\main.c:18:28 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	srli	t3, t4, 17
.Ltmp162:
	.loc	1 74 27                         # test-rom\src\main.c:74:27 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	sub	t5, t0, t5
.Ltmp163:
	.loc	1 18 14 is_stmt 1               # test-rom\src\main.c:18:14 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t0, t3, t4
	.loc	1 19 28                         # test-rom\src\main.c:19:28 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	slli	t3, t0, 5
	.loc	1 19 14 is_stmt 0               # test-rom\src\main.c:19:14 @[ test-rom\src\main.c:75:17 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	xor	t0, t3, t0
.Ltmp164:
	.loc	1 75 26                         # test-rom\src\main.c:75:26 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	mulhu	t3, t0, a7
	andi	t4, t3, -4
	srli	t3, t3, 1
	andi	t3, t3, -2
	sub	t4, t0, t4
	sub	t3, t4, t3
	.loc	1 74 33                         # test-rom\src\main.c:74:33 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	addi	t5, t5, 3
	.loc	1 75 31                         # test-rom\src\main.c:75:31 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	addi	t3, t3, 1
	.loc	1 72 11 is_stmt 1               # test-rom\src\main.c:72:11 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	sw	t1, -12(a0)
	.loc	1 73 11                         # test-rom\src\main.c:73:11 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	sw	t2, -8(a0)
	.loc	1 74 15                         # test-rom\src\main.c:74:15 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	sw	t5, -4(a0)
	.loc	1 75 14                         # test-rom\src\main.c:75:14 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ]
	sw	t3, 0(a0)
.Ltmp165:
	.loc	1 88 21                         # test-rom\src\main.c:88:21 @[ test-rom\src\main.c:158:3 ]
	addi	a0, a0, 16
	.loc	1 88 3                          # test-rom\src\main.c:88:3 @[ test-rom\src\main.c:158:3 ]
	bne	a0, a3, .LBB7_1
# %bb.2:
.Ltmp166:
	.loc	1 0 0 is_stmt 0                 # test-rom\src\main.c:0 @[ test-rom\src\main.c:0 @[ test-rom\src\main.c:89:5 @[ test-rom\src\main.c:158:3 ] ] ]
	lui	a0, %hi(randomSeed)
	sw	t0, %lo(randomSeed)(a0)
.Ltmp167:
.LBB7_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_4 Depth 2
	.loc	1 161 5 is_stmt 1               # test-rom\src\main.c:161:5
	lui	a0, 12
	addi	a0, a0, -1104
	sub	a0, s0, a0
	call	update
.Ltmp168:
	.loc	1 162 5                         # test-rom\src\main.c:162:5
	lui	a0, 12
	addi	a0, a0, -1104
	sub	a0, s0, a0
	call	render
.Ltmp169:
	.loc	1 0 5 is_stmt 0                 # test-rom\src\main.c:0:5
	lw	a0, 0(s1)
.LBB7_4:                                #   Parent Loop BB7_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	.loc	1 163 12 is_stmt 1              # test-rom\src\main.c:163:12
	lw	a1, 4(s2)
	.loc	1 163 5 is_stmt 0               # test-rom\src\main.c:163:5
	beq	a1, a0, .LBB7_4
# %bb.5:                                #   in Loop: Header=BB7_3 Depth=1
	.loc	1 164 31 is_stmt 1              # test-rom\src\main.c:164:31
	lw	a0, 4(s2)
	.loc	1 164 29 is_stmt 0              # test-rom\src\main.c:164:29
	sw	a0, 0(s1)
	.loc	1 160 3                         # test-rom\src\main.c:160:3
	j	.LBB7_3
.Ltmp170:
.Lfunc_end7:
	.size	main, .Lfunc_end7-main
	.cfi_endproc
                                        # -- End function
	.type	randomSeed,@object              # @randomSeed
	.data
	.p2align	2, 0x0
randomSeed:
	.word	12345                           # 0x3039
	.size	randomSeed, 4

	.section	.debug_abbrev,"",@progbits
	.byte	1                               # Abbreviation Code
	.byte	17                              # DW_TAG_compile_unit
	.byte	1                               # DW_CHILDREN_yes
	.byte	37                              # DW_AT_producer
	.byte	14                              # DW_FORM_strp
	.byte	19                              # DW_AT_language
	.byte	5                               # DW_FORM_data2
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	16                              # DW_AT_stmt_list
	.byte	23                              # DW_FORM_sec_offset
	.byte	27                              # DW_AT_comp_dir
	.byte	14                              # DW_FORM_strp
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	2                               # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	32                              # DW_AT_inline
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	3                               # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.ascii	"\227B"                         # DW_AT_GNU_all_call_sites
	.byte	25                              # DW_FORM_flag_present
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	4                               # Abbreviation Code
	.byte	29                              # DW_TAG_inlined_subroutine
	.byte	0                               # DW_CHILDREN_no
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	88                              # DW_AT_call_file
	.byte	11                              # DW_FORM_data1
	.byte	89                              # DW_AT_call_line
	.byte	11                              # DW_FORM_data1
	.byte	87                              # DW_AT_call_column
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	5                               # Abbreviation Code
	.byte	29                              # DW_TAG_inlined_subroutine
	.byte	0                               # DW_CHILDREN_no
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	85                              # DW_AT_ranges
	.byte	23                              # DW_FORM_sec_offset
	.byte	88                              # DW_AT_call_file
	.byte	11                              # DW_FORM_data1
	.byte	89                              # DW_AT_call_line
	.byte	11                              # DW_FORM_data1
	.byte	87                              # DW_AT_call_column
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	6                               # Abbreviation Code
	.byte	29                              # DW_TAG_inlined_subroutine
	.byte	1                               # DW_CHILDREN_yes
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	85                              # DW_AT_ranges
	.byte	23                              # DW_FORM_sec_offset
	.byte	88                              # DW_AT_call_file
	.byte	11                              # DW_FORM_data1
	.byte	89                              # DW_AT_call_line
	.byte	11                              # DW_FORM_data1
	.byte	87                              # DW_AT_call_column
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	7                               # Abbreviation Code
	.byte	29                              # DW_TAG_inlined_subroutine
	.byte	0                               # DW_CHILDREN_no
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	88                              # DW_AT_call_file
	.byte	11                              # DW_FORM_data1
	.byte	89                              # DW_AT_call_line
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	8                               # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.ascii	"\227B"                         # DW_AT_GNU_all_call_sites
	.byte	25                              # DW_FORM_flag_present
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	9                               # Abbreviation Code
	.byte	29                              # DW_TAG_inlined_subroutine
	.byte	1                               # DW_CHILDREN_yes
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	88                              # DW_AT_call_file
	.byte	11                              # DW_FORM_data1
	.byte	89                              # DW_AT_call_line
	.byte	11                              # DW_FORM_data1
	.byte	87                              # DW_AT_call_column
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	10                              # Abbreviation Code
	.ascii	"\211\202\001"                  # DW_TAG_GNU_call_site
	.byte	0                               # DW_CHILDREN_no
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	0                               # EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.word	.Ldebug_info_end0-.Ldebug_info_start0 # Length of Unit
.Ldebug_info_start0:
	.half	4                               # DWARF version number
	.word	.debug_abbrev                   # Offset Into Abbrev. Section
	.byte	4                               # Address Size (in bytes)
	.byte	1                               # Abbrev [1] 0xb:0x2de DW_TAG_compile_unit
	.word	.Linfo_string0                  # DW_AT_producer
	.half	29                              # DW_AT_language
	.word	.Linfo_string1                  # DW_AT_name
	.word	.Lline_table_start0             # DW_AT_stmt_list
	.word	.Linfo_string2                  # DW_AT_comp_dir
	.word	.Lfunc_begin0                   # DW_AT_low_pc
	.word	.Lfunc_end7-.Lfunc_begin0       # DW_AT_high_pc
	.byte	2                               # Abbrev [2] 0x26:0x6 DW_TAG_subprogram
	.word	.Linfo_string3                  # DW_AT_name
	.byte	1                               # DW_AT_inline
	.byte	3                               # Abbrev [3] 0x2c:0x1e DW_TAG_subprogram
	.word	.Lfunc_begin2                   # DW_AT_low_pc
	.word	.Lfunc_end2-.Lfunc_begin2       # DW_AT_high_pc
                                        # DW_AT_GNU_all_call_sites
	.word	333                             # DW_AT_abstract_origin
	.byte	4                               # Abbrev [4] 0x39:0x10 DW_TAG_inlined_subroutine
	.word	38                              # DW_AT_abstract_origin
	.word	.Ltmp5                          # DW_AT_low_pc
	.word	.Ltmp6-.Ltmp5                   # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	42                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	2                               # Abbrev [2] 0x4a:0x6 DW_TAG_subprogram
	.word	.Linfo_string4                  # DW_AT_name
	.byte	1                               # DW_AT_inline
	.byte	3                               # Abbrev [3] 0x50:0x42 DW_TAG_subprogram
	.word	.Lfunc_begin3                   # DW_AT_low_pc
	.word	.Lfunc_end3-.Lfunc_begin3       # DW_AT_high_pc
                                        # DW_AT_GNU_all_call_sites
	.word	146                             # DW_AT_abstract_origin
	.byte	4                               # Abbrev [4] 0x5d:0x10 DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ltmp8                          # DW_AT_low_pc
	.word	.Ltmp9-.Ltmp8                   # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	72                              # DW_AT_call_line
	.byte	13                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x6d:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges0                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	73                              # DW_AT_call_line
	.byte	13                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x79:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges1                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	74                              # DW_AT_call_line
	.byte	18                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x85:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges2                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	75                              # DW_AT_call_line
	.byte	17                              # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	2                               # Abbrev [2] 0x92:0x6 DW_TAG_subprogram
	.word	.Linfo_string5                  # DW_AT_name
	.byte	1                               # DW_AT_inline
	.byte	3                               # Abbrev [3] 0x98:0x5e DW_TAG_subprogram
	.word	.Lfunc_begin4                   # DW_AT_low_pc
	.word	.Lfunc_end4-.Lfunc_begin4       # DW_AT_high_pc
                                        # DW_AT_GNU_all_call_sites
	.word	609                             # DW_AT_abstract_origin
	.byte	6                               # Abbrev [6] 0xa5:0x50 DW_TAG_inlined_subroutine
	.word	146                             # DW_AT_abstract_origin
	.word	.Ldebug_ranges3                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	89                              # DW_AT_call_line
	.byte	5                               # DW_AT_call_column
	.byte	4                               # Abbrev [4] 0xb1:0x10 DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ltmp30                         # DW_AT_low_pc
	.word	.Ltmp31-.Ltmp30                 # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	72                              # DW_AT_call_line
	.byte	13                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0xc1:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges4                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	73                              # DW_AT_call_line
	.byte	13                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0xcd:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges5                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	74                              # DW_AT_call_line
	.byte	18                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0xd9:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges6                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	75                              # DW_AT_call_line
	.byte	17                              # DW_AT_call_column
	.byte	7                               # Abbrev [7] 0xe5:0xf DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ltmp61                         # DW_AT_low_pc
	.word	.Ltmp62-.Ltmp61                 # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	0                               # DW_AT_call_line
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	8                               # Abbrev [8] 0xf6:0x57 DW_TAG_subprogram
	.word	.Lfunc_begin5                   # DW_AT_low_pc
	.word	.Lfunc_end5-.Lfunc_begin5       # DW_AT_high_pc
                                        # DW_AT_GNU_all_call_sites
	.word	.Linfo_string8                  # DW_AT_name
	.byte	9                               # Abbrev [9] 0x103:0x49 DW_TAG_inlined_subroutine
	.word	146                             # DW_AT_abstract_origin
	.word	.Ltmp65                         # DW_AT_low_pc
	.word	.Ltmp88-.Ltmp65                 # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	115                             # DW_AT_call_line
	.byte	7                               # DW_AT_call_column
	.byte	4                               # Abbrev [4] 0x113:0x10 DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ltmp65                         # DW_AT_low_pc
	.word	.Ltmp66-.Ltmp65                 # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	72                              # DW_AT_call_line
	.byte	13                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x123:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges7                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	73                              # DW_AT_call_line
	.byte	13                              # DW_AT_call_column
	.byte	4                               # Abbrev [4] 0x12f:0x10 DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ltmp76                         # DW_AT_low_pc
	.word	.Ltmp77-.Ltmp76                 # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	74                              # DW_AT_call_line
	.byte	18                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x13f:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges8                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	75                              # DW_AT_call_line
	.byte	17                              # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	2                               # Abbrev [2] 0x14d:0x6 DW_TAG_subprogram
	.word	.Linfo_string6                  # DW_AT_name
	.byte	1                               # DW_AT_inline
	.byte	8                               # Abbrev [8] 0x153:0x10e DW_TAG_subprogram
	.word	.Lfunc_begin6                   # DW_AT_low_pc
	.word	.Lfunc_end6-.Lfunc_begin6       # DW_AT_high_pc
                                        # DW_AT_GNU_all_call_sites
	.word	.Linfo_string9                  # DW_AT_name
	.byte	9                               # Abbrev [9] 0x160:0x21 DW_TAG_inlined_subroutine
	.word	333                             # DW_AT_abstract_origin
	.word	.Ltmp91                         # DW_AT_low_pc
	.word	.Ltmp92-.Ltmp91                 # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	131                             # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	4                               # Abbrev [4] 0x170:0x10 DW_TAG_inlined_subroutine
	.word	38                              # DW_AT_abstract_origin
	.word	.Ltmp91                         # DW_AT_low_pc
	.word	.Ltmp92-.Ltmp91                 # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	42                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x181:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges9                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	141                             # DW_AT_call_line
	.byte	7                               # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x18d:0xc DW_TAG_inlined_subroutine
	.word	38                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges10                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	136                             # DW_AT_call_line
	.byte	5                               # DW_AT_call_column
	.byte	9                               # Abbrev [9] 0x199:0x21 DW_TAG_inlined_subroutine
	.word	333                             # DW_AT_abstract_origin
	.word	.Ltmp107                        # DW_AT_low_pc
	.word	.Ltmp109-.Ltmp107               # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	145                             # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	4                               # Abbrev [4] 0x1a9:0x10 DW_TAG_inlined_subroutine
	.word	38                              # DW_AT_abstract_origin
	.word	.Ltmp108                        # DW_AT_low_pc
	.word	.Ltmp109-.Ltmp108               # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	42                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	9                               # Abbrev [9] 0x1ba:0x21 DW_TAG_inlined_subroutine
	.word	333                             # DW_AT_abstract_origin
	.word	.Ltmp110                        # DW_AT_low_pc
	.word	.Ltmp112-.Ltmp110               # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	147                             # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	4                               # Abbrev [4] 0x1ca:0x10 DW_TAG_inlined_subroutine
	.word	38                              # DW_AT_abstract_origin
	.word	.Ltmp111                        # DW_AT_low_pc
	.word	.Ltmp112-.Ltmp111               # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	42                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	6                               # Abbrev [6] 0x1db:0x19 DW_TAG_inlined_subroutine
	.word	333                             # DW_AT_abstract_origin
	.word	.Ldebug_ranges11                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	148                             # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x1e7:0xc DW_TAG_inlined_subroutine
	.word	38                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges12                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	42                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	6                               # Abbrev [6] 0x1f4:0x19 DW_TAG_inlined_subroutine
	.word	333                             # DW_AT_abstract_origin
	.word	.Ldebug_ranges13                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	151                             # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x200:0xc DW_TAG_inlined_subroutine
	.word	38                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges13                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	42                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	6                               # Abbrev [6] 0x20d:0x19 DW_TAG_inlined_subroutine
	.word	333                             # DW_AT_abstract_origin
	.word	.Ldebug_ranges14                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	152                             # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x219:0xc DW_TAG_inlined_subroutine
	.word	38                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges14                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	42                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	9                               # Abbrev [9] 0x226:0x21 DW_TAG_inlined_subroutine
	.word	333                             # DW_AT_abstract_origin
	.word	.Ltmp121                        # DW_AT_low_pc
	.word	.Ltmp122-.Ltmp121               # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	150                             # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	4                               # Abbrev [4] 0x236:0x10 DW_TAG_inlined_subroutine
	.word	38                              # DW_AT_abstract_origin
	.word	.Ltmp121                        # DW_AT_low_pc
	.word	.Ltmp122-.Ltmp121               # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	42                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	6                               # Abbrev [6] 0x247:0x19 DW_TAG_inlined_subroutine
	.word	333                             # DW_AT_abstract_origin
	.word	.Ldebug_ranges15                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	153                             # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x253:0xc DW_TAG_inlined_subroutine
	.word	38                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges15                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	42                              # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	2                               # Abbrev [2] 0x261:0x6 DW_TAG_subprogram
	.word	.Linfo_string7                  # DW_AT_name
	.byte	1                               # DW_AT_inline
	.byte	8                               # Abbrev [8] 0x267:0x81 DW_TAG_subprogram
	.word	.Lfunc_begin7                   # DW_AT_low_pc
	.word	.Lfunc_end7-.Lfunc_begin7       # DW_AT_high_pc
                                        # DW_AT_GNU_all_call_sites
	.word	.Linfo_string10                 # DW_AT_name
	.byte	9                               # Abbrev [9] 0x274:0x61 DW_TAG_inlined_subroutine
	.word	609                             # DW_AT_abstract_origin
	.word	.Ltmp134                        # DW_AT_low_pc
	.word	.Ltmp167-.Ltmp134               # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	158                             # DW_AT_call_line
	.byte	3                               # DW_AT_call_column
	.byte	6                               # Abbrev [6] 0x284:0x50 DW_TAG_inlined_subroutine
	.word	146                             # DW_AT_abstract_origin
	.word	.Ldebug_ranges16                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	89                              # DW_AT_call_line
	.byte	5                               # DW_AT_call_column
	.byte	4                               # Abbrev [4] 0x290:0x10 DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ltmp135                        # DW_AT_low_pc
	.word	.Ltmp136-.Ltmp135               # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	72                              # DW_AT_call_line
	.byte	13                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x2a0:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges17                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	73                              # DW_AT_call_line
	.byte	13                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x2ac:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges18                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	74                              # DW_AT_call_line
	.byte	18                              # DW_AT_call_column
	.byte	5                               # Abbrev [5] 0x2b8:0xc DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ldebug_ranges19                # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	75                              # DW_AT_call_line
	.byte	17                              # DW_AT_call_column
	.byte	7                               # Abbrev [7] 0x2c4:0xf DW_TAG_inlined_subroutine
	.word	74                              # DW_AT_abstract_origin
	.word	.Ltmp166                        # DW_AT_low_pc
	.word	.Ltmp167-.Ltmp166               # DW_AT_high_pc
	.byte	1                               # DW_AT_call_file
	.byte	0                               # DW_AT_call_line
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	10                              # Abbrev [10] 0x2d5:0x9 DW_TAG_GNU_call_site
	.word	246                             # DW_AT_abstract_origin
	.word	.Ltmp168                        # DW_AT_low_pc
	.byte	10                              # Abbrev [10] 0x2de:0x9 DW_TAG_GNU_call_site
	.word	339                             # DW_AT_abstract_origin
	.word	.Ltmp169                        # DW_AT_low_pc
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.word	.Ltmp10-.Lfunc_begin0
	.word	.Ltmp11-.Lfunc_begin0
	.word	.Ltmp12-.Lfunc_begin0
	.word	.Ltmp13-.Lfunc_begin0
	.word	.Ltmp14-.Lfunc_begin0
	.word	.Ltmp15-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges1:
	.word	.Ltmp16-.Lfunc_begin0
	.word	.Ltmp17-.Lfunc_begin0
	.word	.Ltmp18-.Lfunc_begin0
	.word	.Ltmp19-.Lfunc_begin0
	.word	.Ltmp20-.Lfunc_begin0
	.word	.Ltmp21-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges2:
	.word	.Ltmp22-.Lfunc_begin0
	.word	.Ltmp23-.Lfunc_begin0
	.word	.Ltmp24-.Lfunc_begin0
	.word	.Ltmp25-.Lfunc_begin0
	.word	.Ltmp26-.Lfunc_begin0
	.word	.Ltmp27-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges3:
	.word	.Ltmp30-.Lfunc_begin0
	.word	.Ltmp60-.Lfunc_begin0
	.word	.Ltmp61-.Lfunc_begin0
	.word	.Ltmp62-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges4:
	.word	.Ltmp32-.Lfunc_begin0
	.word	.Ltmp33-.Lfunc_begin0
	.word	.Ltmp34-.Lfunc_begin0
	.word	.Ltmp35-.Lfunc_begin0
	.word	.Ltmp36-.Lfunc_begin0
	.word	.Ltmp37-.Lfunc_begin0
	.word	.Ltmp38-.Lfunc_begin0
	.word	.Ltmp39-.Lfunc_begin0
	.word	.Ltmp40-.Lfunc_begin0
	.word	.Ltmp41-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges5:
	.word	.Ltmp42-.Lfunc_begin0
	.word	.Ltmp43-.Lfunc_begin0
	.word	.Ltmp44-.Lfunc_begin0
	.word	.Ltmp45-.Lfunc_begin0
	.word	.Ltmp46-.Lfunc_begin0
	.word	.Ltmp47-.Lfunc_begin0
	.word	.Ltmp48-.Lfunc_begin0
	.word	.Ltmp49-.Lfunc_begin0
	.word	.Ltmp50-.Lfunc_begin0
	.word	.Ltmp51-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges6:
	.word	.Ltmp52-.Lfunc_begin0
	.word	.Ltmp53-.Lfunc_begin0
	.word	.Ltmp54-.Lfunc_begin0
	.word	.Ltmp55-.Lfunc_begin0
	.word	.Ltmp56-.Lfunc_begin0
	.word	.Ltmp57-.Lfunc_begin0
	.word	.Ltmp58-.Lfunc_begin0
	.word	.Ltmp59-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges7:
	.word	.Ltmp67-.Lfunc_begin0
	.word	.Ltmp68-.Lfunc_begin0
	.word	.Ltmp69-.Lfunc_begin0
	.word	.Ltmp70-.Lfunc_begin0
	.word	.Ltmp71-.Lfunc_begin0
	.word	.Ltmp72-.Lfunc_begin0
	.word	.Ltmp73-.Lfunc_begin0
	.word	.Ltmp74-.Lfunc_begin0
	.word	.Ltmp75-.Lfunc_begin0
	.word	.Ltmp76-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges8:
	.word	.Ltmp78-.Lfunc_begin0
	.word	.Ltmp79-.Lfunc_begin0
	.word	.Ltmp80-.Lfunc_begin0
	.word	.Ltmp81-.Lfunc_begin0
	.word	.Ltmp82-.Lfunc_begin0
	.word	.Ltmp83-.Lfunc_begin0
	.word	.Ltmp84-.Lfunc_begin0
	.word	.Ltmp85-.Lfunc_begin0
	.word	.Ltmp86-.Lfunc_begin0
	.word	.Ltmp87-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges9:
	.word	.Ltmp93-.Lfunc_begin0
	.word	.Ltmp94-.Lfunc_begin0
	.word	.Ltmp95-.Lfunc_begin0
	.word	.Ltmp96-.Lfunc_begin0
	.word	.Ltmp97-.Lfunc_begin0
	.word	.Ltmp98-.Lfunc_begin0
	.word	.Ltmp99-.Lfunc_begin0
	.word	.Ltmp100-.Lfunc_begin0
	.word	.Ltmp101-.Lfunc_begin0
	.word	.Ltmp102-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges10:
	.word	.Ltmp96-.Lfunc_begin0
	.word	.Ltmp97-.Lfunc_begin0
	.word	.Ltmp98-.Lfunc_begin0
	.word	.Ltmp99-.Lfunc_begin0
	.word	.Ltmp100-.Lfunc_begin0
	.word	.Ltmp101-.Lfunc_begin0
	.word	.Ltmp103-.Lfunc_begin0
	.word	.Ltmp104-.Lfunc_begin0
	.word	.Ltmp105-.Lfunc_begin0
	.word	.Ltmp106-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges11:
	.word	.Ltmp113-.Lfunc_begin0
	.word	.Ltmp114-.Lfunc_begin0
	.word	.Ltmp115-.Lfunc_begin0
	.word	.Ltmp117-.Lfunc_begin0
	.word	.Ltmp118-.Lfunc_begin0
	.word	.Ltmp119-.Lfunc_begin0
	.word	.Ltmp120-.Lfunc_begin0
	.word	.Ltmp121-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges12:
	.word	.Ltmp113-.Lfunc_begin0
	.word	.Ltmp114-.Lfunc_begin0
	.word	.Ltmp116-.Lfunc_begin0
	.word	.Ltmp117-.Lfunc_begin0
	.word	.Ltmp118-.Lfunc_begin0
	.word	.Ltmp119-.Lfunc_begin0
	.word	.Ltmp120-.Lfunc_begin0
	.word	.Ltmp121-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges13:
	.word	.Ltmp117-.Lfunc_begin0
	.word	.Ltmp118-.Lfunc_begin0
	.word	.Ltmp122-.Lfunc_begin0
	.word	.Ltmp123-.Lfunc_begin0
	.word	.Ltmp124-.Lfunc_begin0
	.word	.Ltmp125-.Lfunc_begin0
	.word	.Ltmp126-.Lfunc_begin0
	.word	.Ltmp127-.Lfunc_begin0
	.word	.Ltmp128-.Lfunc_begin0
	.word	.Ltmp129-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges14:
	.word	.Ltmp119-.Lfunc_begin0
	.word	.Ltmp120-.Lfunc_begin0
	.word	.Ltmp123-.Lfunc_begin0
	.word	.Ltmp124-.Lfunc_begin0
	.word	.Ltmp125-.Lfunc_begin0
	.word	.Ltmp126-.Lfunc_begin0
	.word	.Ltmp129-.Lfunc_begin0
	.word	.Ltmp130-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges15:
	.word	.Ltmp127-.Lfunc_begin0
	.word	.Ltmp128-.Lfunc_begin0
	.word	.Ltmp130-.Lfunc_begin0
	.word	.Ltmp131-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges16:
	.word	.Ltmp135-.Lfunc_begin0
	.word	.Ltmp165-.Lfunc_begin0
	.word	.Ltmp166-.Lfunc_begin0
	.word	.Ltmp167-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges17:
	.word	.Ltmp137-.Lfunc_begin0
	.word	.Ltmp138-.Lfunc_begin0
	.word	.Ltmp139-.Lfunc_begin0
	.word	.Ltmp140-.Lfunc_begin0
	.word	.Ltmp141-.Lfunc_begin0
	.word	.Ltmp142-.Lfunc_begin0
	.word	.Ltmp143-.Lfunc_begin0
	.word	.Ltmp144-.Lfunc_begin0
	.word	.Ltmp145-.Lfunc_begin0
	.word	.Ltmp146-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges18:
	.word	.Ltmp147-.Lfunc_begin0
	.word	.Ltmp148-.Lfunc_begin0
	.word	.Ltmp149-.Lfunc_begin0
	.word	.Ltmp150-.Lfunc_begin0
	.word	.Ltmp151-.Lfunc_begin0
	.word	.Ltmp152-.Lfunc_begin0
	.word	.Ltmp153-.Lfunc_begin0
	.word	.Ltmp154-.Lfunc_begin0
	.word	.Ltmp155-.Lfunc_begin0
	.word	.Ltmp156-.Lfunc_begin0
	.word	0
	.word	0
.Ldebug_ranges19:
	.word	.Ltmp157-.Lfunc_begin0
	.word	.Ltmp158-.Lfunc_begin0
	.word	.Ltmp159-.Lfunc_begin0
	.word	.Ltmp160-.Lfunc_begin0
	.word	.Ltmp161-.Lfunc_begin0
	.word	.Ltmp162-.Lfunc_begin0
	.word	.Ltmp163-.Lfunc_begin0
	.word	.Ltmp164-.Lfunc_begin0
	.word	0
	.word	0
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          # string offset=0
.Linfo_string1:
	.asciz	"test-rom\\src/main.c"          # string offset=21
.Linfo_string2:
	.asciz	"C:/Users/Ludde/Desktop/ProjectHydro2" # string offset=41
.Linfo_string3:
	.asciz	"Draw"                          # string offset=78
.Linfo_string4:
	.asciz	"Random"                        # string offset=83
.Linfo_string5:
	.asciz	"createStar"                    # string offset=90
.Linfo_string6:
	.asciz	"DrawRectangle"                 # string offset=101
.Linfo_string7:
	.asciz	"init"                          # string offset=115
.Linfo_string8:
	.asciz	"update"                        # string offset=120
.Linfo_string9:
	.asciz	"render"                        # string offset=127
.Linfo_string10:
	.asciz	"main"                          # string offset=134
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.section	.debug_line,"",@progbits
.Lline_table_start0:
