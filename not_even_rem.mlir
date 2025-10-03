module {
  tt.func public @triton_red_fused_sum_0(%arg0: !tt.ptr<f16> {tt.divisibility = 32 : i32}, %arg1: !tt.ptr<f16>) attributes {noinline = false} {
    %c256_i32 = arith.constant 256 : i32
    %c40000_i32 = arith.constant 40000 : i32
    %c0_i32 = arith.constant 0 : i32
    %cst = arith.constant dense<200> : tensor<1x256xi32>
    %cst_0 = arith.constant dense<40000> : tensor<1x256xi32>
    %cst_1 = arith.constant dense<0.000000e+00> : tensor<1x256xf32>
    %0 = tt.make_range {end = 256 : i32, start = 0 : i32} : tensor<256xi32>
    %1 = tt.expand_dims %0 {axis = 0 : i32} : tensor<256xi32> -> tensor<1x256xi32>
    %2 = tt.splat %arg0 : !tt.ptr<f16> -> tensor<1x256x!tt.ptr<f16>>
    %3 = scf.for %arg2 = %c0_i32 to %c40000_i32 step %c256_i32 iter_args(%arg3 = %cst_1) -> (tensor<1x256xf32>)  : i32 {
      %8 = tt.splat %arg2 : i32 -> tensor<1x256xi32> // [arg2, 0]

    //   %11 = arith.addi %9, %cst : tensor<1x256xi32>
       //%11 = arith.remsi %9, %cst : tensor<1x256xi32>
    //    %12 = arith.divsi %9, %cst : tensor<1x256xi32>
        %12 = arith.divsi %1, %cst : tensor<1x256xi32> // [0, non_structured]
       %13 = arith.addi %8, %12 : tensor<1x256xi32>

      %14 = tt.addptr %2, %13 : tensor<1x256x!tt.ptr<f16>>, tensor<1x256xi32>
      %15 = tt.load %14 evictionPolicy = evict_first : tensor<1x256x!tt.ptr<f16>>


       %9 = arith.addi %8, %1 : tensor<1x256xi32>
      %16 = arith.extf %15 : tensor<1x256xf16> to tensor<1x256xf32>
      %17 = arith.addf %arg3, %16 : tensor<1x256xf32>
      %10 = arith.cmpi slt, %9, %cst_0 : tensor<1x256xi32>
      %18 = arith.select %10, %17, %arg3 : tensor<1x256xi1>, tensor<1x256xf32>
      scf.yield %18 : tensor<1x256xf32>
    }
    %4 = "tt.reduce"(%3) <{axis = 1 : i32}> ({
    ^bb0(%arg2: f32, %arg3: f32):
      %8 = arith.addf %arg2, %arg3 : f32
      tt.reduce.return %8 : f32
    }) : (tensor<1x256xf32>) -> tensor<1xf32>
    %5 = tt.expand_dims %4 {axis = 1 : i32} : tensor<1xf32> -> tensor<1x1xf32>
    %6 = arith.truncf %5 : tensor<1x1xf32> to tensor<1x1xf16>
    %7 = tt.splat %arg1 : !tt.ptr<f16> -> tensor<1x1x!tt.ptr<f16>>
    tt.store %7, %6 : tensor<1x1x!tt.ptr<f16>>
    tt.return
  }
}
