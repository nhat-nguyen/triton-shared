module {
  tt.func public @triton_red_fused_sum_0(%arg0: !tt.ptr<f16> {tt.divisibility = 32 : i32}, %arg1: !tt.ptr<f16>) attributes {noinline = false} {
    %cst = arith.constant 0.000000e+00 : f16
    %c40000 = arith.constant 40000 : index
    %c256 = arith.constant 256 : index
    %c256_i32 = arith.constant 256 : i32
    %c40000_i32 = arith.constant 40000 : i32
    %c0_i32 = arith.constant 0 : i32
    %cst_0 = arith.constant dense<200> : tensor<1x256xi32>
    %cst_1 = arith.constant dense<40000> : tensor<1x256xi32>
    %cst_2 = arith.constant dense<0.000000e+00> : tensor<1x256xf32>
    %0 = tt.make_range {end = 256 : i32, start = 0 : i32} : tensor<256xi32>
    %1 = tt.expand_dims %0 {axis = 0 : i32} : tensor<256xi32> -> tensor<1x256xi32>
    %2 = scf.for %arg2 = %c0_i32 to %c40000_i32 step %c256_i32 iter_args(%arg3 = %cst_2) -> (tensor<1x256xf32>)  : i32 {
      %7 = tt.splat %arg2 : i32 -> tensor<1x256xi32>
      %8 = arith.addi %7, %1 : tensor<1x256xi32>
      %9 = arith.cmpi slt, %8, %cst_1 : tensor<1x256xi32>
      %10 = arith.remsi %8, %cst_0 : tensor<1x256xi32>
      %11 = arith.divsi %8, %cst_0 : tensor<1x256xi32>
      %12 = arith.index_cast %arg2 : i32 to index
      %13 = arith.addi %10, %11 : tensor<1x256xi32>
      %collapsed = tensor.collapse_shape %13 [[0, 1]] : tensor<1x256xi32> into tensor<256xi32>
      %14 = tts.make_gather_scatter_tptr %arg0 to sizes: [1, 256] gather_scatter_dim: 1 gather_scatter_offset: %collapsed, strides: [0, 1], offsets: [%12, 0] : tensor<256xi32>  <f16> to !tt.ptr<tensor<1x256xf16>>
      %15 = arith.index_cast %arg2 : i32 to index
      %16 = arith.addi %15, %c256 : index
      %17 = arith.minsi %16, %c40000 : index
      %18 = arith.maxsi %17, %15 : index
      %19 = arith.subi %18, %15 : index
      %20 = "tts.load"(%14, %19, %cst) <{operandSegmentSizes = array<i32: 1, 1, 1>, static_mask_dims = array<i64: 1, -9223372036854775808>}> : (!tt.ptr<tensor<1x256xf16>>, index, f16) -> tensor<1x256xf16>
      %21 = arith.extf %20 : tensor<1x256xf16> to tensor<1x256xf32>
      %22 = arith.addf %arg3, %21 : tensor<1x256xf32>
      %23 = arith.select %9, %22, %arg3 : tensor<1x256xi1>, tensor<1x256xf32>
      scf.yield %23 : tensor<1x256xf32>
    }
    %3 = "tt.reduce"(%2) <{axis = 1 : i32}> ({
    ^bb0(%arg2: f32, %arg3: f32):
      %7 = arith.addf %arg2, %arg3 : f32
      tt.reduce.return %7 : f32
    }) : (tensor<1x256xf32>) -> tensor<1xf32>
    %4 = tt.expand_dims %3 {axis = 1 : i32} : tensor<1xf32> -> tensor<1x1xf32>
    %5 = arith.truncf %4 : tensor<1x1xf32> to tensor<1x1xf16>
    %6 = tt.splat %arg1 : !tt.ptr<f16> -> tensor<1x1x!tt.ptr<f16>>
    tt.store %6, %5 : tensor<1x1x!tt.ptr<f16>>
    tt.return
  }
}

