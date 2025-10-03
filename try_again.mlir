#loc = loc("/tmp/ipykernel_208956/1939167087.py":18:0)
module {
  tt.func public @test2(%arg0: !tt.ptr<f32> {tt.divisibility = 16 : i32} loc("/tmp/ipykernel_208956/1939167087.py":18:0), %arg1: !tt.ptr<f32> {tt.divisibility = 16 : i32} loc("/tmp/ipykernel_208956/1939167087.py":18:0), %arg2: i32 loc("/tmp/ipykernel_208956/1939167087.py":18:0)) attributes {noinline = false} {
    %cst = arith.constant dense<10> : tensor<1x16xi32> loc(#loc1)
    %0 = tt.make_range {end = 16 : i32, start = 0 : i32} : tensor<16xi32> loc(#loc2)
    %1 = tt.expand_dims %0 {axis = 0 : i32} : tensor<16xi32> -> tensor<1x16xi32> loc(#loc3)
    %2 = tt.make_range {end = 8 : i32, start = 0 : i32} : tensor<8xi32> loc(#loc4)
    %3 = tt.expand_dims %2 {axis = 1 : i32} : tensor<8xi32> -> tensor<8x1xi32> loc(#loc5)
    %4 = arith.divsi %1, %cst : tensor<1x16xi32> loc(#loc6) // [0, non_structured]
    %5 = tt.splat %arg2 : i32 -> tensor<1x16xi32> loc(#loc7) // [arg2, 0]
    %6 = arith.addi %5, %4 : tensor<1x16xi32> loc(#loc7) // [arg2, non_structured]
    %7 = tt.broadcast %6 : tensor<1x16xi32> -> tensor<8x16xi32> loc(#loc8)

    %8 = tt.broadcast %3 : tensor<8x1xi32> -> tensor<8x16xi32> loc(#loc8)

    %9 = arith.addi %7, %8 : tensor<8x16xi32> loc(#loc8)

    %10 = tt.splat %arg0 : !tt.ptr<f32> -> tensor<8x16x!tt.ptr<f32>> loc(#loc9)
    %11 = tt.addptr %10, %9 : tensor<8x16x!tt.ptr<f32>>, tensor<8x16xi32> loc(#loc9)
    %12 = tt.splat %arg1 : !tt.ptr<f32> -> tensor<8x16x!tt.ptr<f32>> loc(#loc10)
    %13 = tt.addptr %12, %9 : tensor<8x16x!tt.ptr<f32>>, tensor<8x16xi32> loc(#loc10)
    %14 = tt.load %11 : tensor<8x16x!tt.ptr<f32>> loc(#loc11)
    tt.store %13, %14 : tensor<8x16x!tt.ptr<f32>> loc(#loc12)
    tt.return loc(#loc13)
  } loc(#loc)
} loc(#loc)
#loc1 = loc(unknown)
#loc2 = loc("/tmp/ipykernel_208956/1939167087.py":19:23)
#loc3 = loc("/tmp/ipykernel_208956/1939167087.py":19:27)
#loc4 = loc("/tmp/ipykernel_208956/1939167087.py":20:23)
#loc5 = loc("/tmp/ipykernel_208956/1939167087.py":20:26)
#loc6 = loc("/tmp/ipykernel_208956/1939167087.py":21:28)
#loc7 = loc("/tmp/ipykernel_208956/1939167087.py":21:21)
#loc8 = loc("/tmp/ipykernel_208956/1939167087.py":21:34)
#loc9 = loc("/tmp/ipykernel_208956/1939167087.py":22:20)
#loc10 = loc("/tmp/ipykernel_208956/1939167087.py":23:20)
#loc11 = loc("/tmp/ipykernel_208956/1939167087.py":25:16)
#loc12 = loc("/tmp/ipykernel_208956/1939167087.py":26:20)
#loc13 = loc("/tmp/ipykernel_208956/1939167087.py":26:4)
