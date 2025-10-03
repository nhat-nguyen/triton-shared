#loc = loc("/tmp/tmphlhc1rlr.py":10:0)
#loc1 = loc(unknown)
#loc18 = loc("/tmp/tmphlhc1rlr.py":33:25)
#loc26 = loc(callsite(#loc1 at #loc18))
module {
  tt.func public @triton_red_fused_sum_0(%arg0: !tt.ptr<f16> {tt.divisibility = 32 : i32} loc("/tmp/tmphlhc1rlr.py":10:0), %arg1: !tt.ptr<f16> loc("/tmp/tmphlhc1rlr.py":10:0)) attributes {noinline = false} {
    %cst = arith.constant dense<0.000000e+00> : tensor<1x256xf16> loc(#loc1)
    %c256_i32 = arith.constant 256 : i32 loc(#loc1)
    %c40000_i32 = arith.constant 40000 : i32 loc(#loc1)
    %c0_i32 = arith.constant 0 : i32 loc(#loc1)
    %cst_0 = arith.constant dense<208> : tensor<1x256xi32> loc(#loc1)
    %cst_1 = arith.constant dense<200> : tensor<1x256xi32> loc(#loc1)
    %cst_2 = arith.constant dense<40000> : tensor<1x256xi32> loc(#loc1)
    %cst_3 = arith.constant dense<0.000000e+00> : tensor<1x256xf32> loc(#loc1)
    %0 = tt.make_range {end = 256 : i32, start = 0 : i32} : tensor<256xi32> loc(#loc2)
    %1 = tt.expand_dims %0 {axis = 0 : i32} : tensor<256xi32> -> tensor<1x256xi32> loc(#loc3)
    %2 = tt.splat %arg0 : !tt.ptr<f16> -> tensor<1x256x!tt.ptr<f16>> loc(#loc4)
    %3 = scf.for %arg2 = %c0_i32 to %c40000_i32 step %c256_i32 iter_args(%arg3 = %cst_3) -> (tensor<1x256xf32>)  : i32 {
      // offset = %arg2
      %8 = tt.splat %arg2 : i32 -> tensor<1x256xi32> loc(#loc6)

      // offset = %arg2 + %1 = %arg2
      %9 = arith.addi %8, %1 : tensor<1x256xi32> loc(#loc6)
      %10 = arith.cmpi slt, %9, %cst_2 : tensor<1x256xi32> loc(#loc7)

      
      // this is still structured, offset = %arg2
      %11 = arith.remsi %9, %cst_1 : tensor<1x256xi32> loc(#loc8)

      // this is not structured, offset = 0
      %12 = arith.divsi %9, %cst_1 : tensor<1x256xi32> loc(#loc9)

      // now we're adding offset = %arg2 and offset = 1 (merging structured and non-structured)
      // i think we should realize that this is wrong and (maybe) reset the offset here
      %14 = arith.addi %11, %12 : tensor<1x256xi32> loc(#loc11)


      %15 = tt.addptr %2, %14 : tensor<1x256x!tt.ptr<f16>>, tensor<1x256xi32> loc(#loc4)
      %16 = tt.load %15, %10, %cst evictionPolicy = evict_first : tensor<1x256x!tt.ptr<f16>> loc(#loc12)
      %17 = arith.extf %16 : tensor<1x256xf16> to tensor<1x256xf32> loc(#loc13)
      %18 = arith.addf %arg3, %17 : tensor<1x256xf32> loc(#loc14)
      %19 = arith.select %10, %18, %arg3 : tensor<1x256xi1>, tensor<1x256xf32> loc(#loc15)
      scf.yield %19 : tensor<1x256xf32> loc(#loc16)
    } loc(#loc5)
    %4 = "tt.reduce"(%3) <{axis = 1 : i32}> ({
    ^bb0(%arg2: f32 loc(callsite(#loc1 at #loc18)), %arg3: f32 loc(callsite(#loc1 at #loc18))):
      %8 = arith.addf %arg2, %arg3 : f32 loc(#loc27)
      tt.reduce.return %8 : f32 loc(#loc25)
    }) : (tensor<1x256xf32>) -> tensor<1xf32> loc(#loc25)
    %5 = tt.expand_dims %4 {axis = 1 : i32} : tensor<1xf32> -> tensor<1x1xf32> loc(#loc20)
    %6 = arith.truncf %5 : tensor<1x1xf32> to tensor<1x1xf16> loc(#loc21)
    %7 = tt.splat %arg1 : !tt.ptr<f16> -> tensor<1x1x!tt.ptr<f16>> loc(#loc22)
    tt.store %7, %6 : tensor<1x1x!tt.ptr<f16>> loc(#loc23)
    tt.return loc(#loc24)
  } loc(#loc)
} loc(#loc)
#loc2 = loc("/tmp/tmphlhc1rlr.py":18:27)
#loc3 = loc("/tmp/tmphlhc1rlr.py":18:37)
#loc4 = loc("/tmp/tmphlhc1rlr.py":28:34)
#loc5 = loc("/tmp/tmphlhc1rlr.py":21:40)
#loc6 = loc("/tmp/tmphlhc1rlr.py":22:31)
#loc7 = loc("/tmp/tmphlhc1rlr.py":23:29)
#loc8 = loc("/tmp/tmphlhc1rlr.py":26:27)
#loc9 = loc("/tmp/tmphlhc1rlr.py":27:27)
#loc10 = loc("/tmp/tmphlhc1rlr.py":28:45)
#loc11 = loc("/tmp/tmphlhc1rlr.py":28:41)
#loc12 = loc("/tmp/tmphlhc1rlr.py":28:52)
#loc13 = loc("/tmp/tmphlhc1rlr.py":29:23)
#loc14 = loc("/tmp/tmphlhc1rlr.py":31:23)
#loc15 = loc("/tmp/tmphlhc1rlr.py":32:40)
#loc16 = loc("/tmp/tmphlhc1rlr.py":32:8)
#loc17 = loc("/data/users/crystalwhale1024/fbsource/buck-out/v2/gen/fbcode/d5d11f18acf19423/mtia/compiler/graph_compiler/inductor/__kernel_compiler__/kernel_compiler#link-tree/triton/language/standard.py":300:36)
#loc19 = loc("/data/users/crystalwhale1024/fbsource/buck-out/v2/gen/fbcode/d5d11f18acf19423/mtia/compiler/graph_compiler/inductor/__kernel_compiler__/kernel_compiler#link-tree/triton/language/standard.py":260:15)
#loc20 = loc("/tmp/tmphlhc1rlr.py":33:28)
#loc21 = loc("/tmp/tmphlhc1rlr.py":34:19)
#loc22 = loc("/tmp/tmphlhc1rlr.py":35:25)
#loc23 = loc("/tmp/tmphlhc1rlr.py":35:67)
#loc24 = loc("/tmp/tmphlhc1rlr.py":35:4)
#loc25 = loc(callsite(#loc17 at #loc18))
#loc27 = loc(callsite(#loc19 at #loc25))
