submodule (doubling_api) doubling_impl
    implicit none
contains
    module procedure twice
        output = 2 * value
    end procedure twice
end submodule doubling_impl
