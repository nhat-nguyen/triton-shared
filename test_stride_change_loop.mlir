// import torch
// import triton
// import triton.language as tl

// @triton.jit
// def test_loop(in_ptr, out_ptr):
//     rows = tl.arange(0, 4)
//     cols = tl.arange(0, 8)
//     stride0 = 8
//     stride1 = 1
//     offsets = rows[:, None] * stride0 + cols[None, :]
//     load_ptrs = in_ptr + offsets
//     for i in range(0, 10):
//         vals = tl.load(load_ptrs)
//         tl.store(load_ptrs, vals)
//         load_ptrs = load_ptrs + rows[:, None] * stride0
//         load_ptrs = load_ptrs + cols[None, :]
//         load_ptrs += 10


// vals = torch.rand((4, 3), device="cuda")
// kern = test_loop[(1,)](vals, vals)
// print(kern.asm['ttir'])

#loc = loc("/tmp/ipykernel_480006/1048252901.py":6:0)
module {
  tt.func public @test_loop(%arg0: !tt.ptr<f32> {tt.divisibility = 16 : i32} loc("/tmp/ipykernel_480006/1048252901.py":6:0), %arg1: !tt.ptr<f32> {tt.divisibility = 16 : i32} loc("/tmp/ipykernel_480006/1048252901.py":6:0)) attributes {noinline = false} {
    %c1_i32 = arith.constant 1 : i32 loc(#loc1)
    %c10_i32 = arith.constant 10 : i32 loc(#loc1)
    %c0_i32 = arith.constant 0 : i32 loc(#loc1)
    %cst = arith.constant dense<10> : tensor<4x8xi32> loc(#loc1)
    %cst_0 = arith.constant dense<8> : tensor<4x1xi32> loc(#loc1)
    %0 = tt.make_range {end = 4 : i32, start = 0 : i32} : tensor<4xi32> loc(#loc2)
    %1 = tt.make_range {end = 8 : i32, start = 0 : i32} : tensor<8xi32> loc(#loc3)
    %2 = tt.expand_dims %0 {axis = 1 : i32} : tensor<4xi32> -> tensor<4x1xi32> loc(#loc4)
    %3 = arith.muli %2, %cst_0 : tensor<4x1xi32> loc(#loc5)
    %4 = tt.expand_dims %1 {axis = 0 : i32} : tensor<8xi32> -> tensor<1x8xi32> loc(#loc6)
    %5 = tt.broadcast %3 : tensor<4x1xi32> -> tensor<4x8xi32> loc(#loc7)
    %6 = tt.broadcast %4 : tensor<1x8xi32> -> tensor<4x8xi32> loc(#loc7)
    %7 = arith.addi %5, %6 : tensor<4x8xi32> loc(#loc7)
    %8 = tt.splat %arg0 : !tt.ptr<f32> -> tensor<4x8x!tt.ptr<f32>> loc(#loc8)
    %9 = tt.addptr %8, %7 : tensor<4x8x!tt.ptr<f32>>, tensor<4x8xi32> loc(#loc8)
    %10 = scf.for %arg2 = %c0_i32 to %c10_i32 step %c1_i32 iter_args(%arg3 = %9) -> (tensor<4x8x!tt.ptr<f32>>)  : i32 {
      %11 = tt.load %arg3 : tensor<4x8x!tt.ptr<f32>> loc(#loc10)
      tt.store %arg3, %11 : tensor<4x8x!tt.ptr<f32>> loc(#loc11)
      %12 = tt.addptr %arg3, %5 : tensor<4x8x!tt.ptr<f32>>, tensor<4x8xi32> loc(#loc12)
      %13 = tt.addptr %12, %6 : tensor<4x8x!tt.ptr<f32>>, tensor<4x8xi32> loc(#loc13)
      %14 = tt.addptr %13, %cst : tensor<4x8x!tt.ptr<f32>>, tensor<4x8xi32> loc(#loc14)
      scf.yield %14 : tensor<4x8x!tt.ptr<f32>> loc(#loc15)
    } loc(#loc9)
    tt.return loc(#loc16)
  } loc(#loc)
} loc(#loc)
#loc1 = loc(unknown)
#loc2 = loc("/tmp/ipykernel_480006/1048252901.py":7:24)
#loc3 = loc("/tmp/ipykernel_480006/1048252901.py":8:24)
#loc4 = loc("/tmp/ipykernel_480006/1048252901.py":11:19)
#loc5 = loc("/tmp/ipykernel_480006/1048252901.py":11:30)
#loc6 = loc("/tmp/ipykernel_480006/1048252901.py":11:45)
#loc7 = loc("/tmp/ipykernel_480006/1048252901.py":11:40)
#loc8 = loc("/tmp/ipykernel_480006/1048252901.py":12:25)
#loc9 = loc("/tmp/ipykernel_480006/1048252901.py":13:22)
#loc10 = loc("/tmp/ipykernel_480006/1048252901.py":14:23)
#loc11 = loc("/tmp/ipykernel_480006/1048252901.py":15:28)
#loc12 = loc("/tmp/ipykernel_480006/1048252901.py":16:32)
#loc13 = loc("/tmp/ipykernel_480006/1048252901.py":17:32)
#loc14 = loc("/tmp/ipykernel_480006/1048252901.py":18:21)
#loc15 = loc("/tmp/ipykernel_480006/1048252901.py":18:8)
#loc16 = loc("/tmp/ipykernel_480006/1048252901.py":13:4)
