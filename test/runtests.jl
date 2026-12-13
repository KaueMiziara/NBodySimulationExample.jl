using MiniNBody
using Test
using Aqua
using JET

@testset "MiniNBody.jl" begin
    @testset "Code quality (Aqua.jl)" begin
        Aqua.test_all(MiniNBody)
    end
    @testset "Code linting (JET.jl)" begin
        JET.test_package(MiniNBody; target_defined_modules = true)
    end
    # Write your tests here.
end
