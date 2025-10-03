cd /Users/nhat/Desktop/triton-shared
LIT_TEST_DIR="triton/build/cmake.macosx-15.6-arm64-cpython-3.13/third_party/triton_shared/test"
if [ ! -d "${LIT_TEST_DIR}" ]; then
    echo "Coult not find '${LIT_TEST_DIR}'" ; exit -1
fi
lit --timeout 10 -v "${LIT_TEST_DIR}"
