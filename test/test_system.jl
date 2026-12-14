using MiniNBody
using StaticArrays: SVector
using Test

@testset "Array dimension mismatch" begin
    x = [SVector(1.0, 1.0), SVector(1.0, 1.0)]
    v = [SVector(0.0, 0.0)]

    @test_throws DimensionMismatch ParticleSystem([1.0], x, v)
    @test_throws DimensionMismatch ParticleSystem([1.0, 2.0], x, v)
end

@testset "No particle" begin
    m = Float32[]
    x = SVector{3,Float32}[]
    v = SVector{3,Float32}[]

    @test_throws ArgumentError ParticleSystem(m, x, v)
    @test_throws "particle" ParticleSystem(m, x, v)
end

@testset "Invalid masses" begin
    x = [SVector(1.0, 1.0)]
    v = [SVector(0.0, 0.0)]

    @test_throws ArgumentError ParticleSystem([-1.0], x, v)
    @test_throws ArgumentError ParticleSystem([0.0], x, v)
    @test_throws "positive" ParticleSystem([0.0], x, v)
end

@testset "D and T are inferred correctly" begin
    m1 = [1.0]
    x1 = [SVector(1.0)]
    v1 = [SVector(0.0)]

    m2 = [1, 2]
    x2 = [SVector(1, 1), SVector(1, 1)]
    v2 = [SVector(0, 0), SVector(0, 0)]

    m3 = Float32[1.0, 2.0, 3.0]
    x3 = [
        SVector{3,Float32}(1.0, 1.0, 2.0),
        SVector{3,Float32}(1.0, 1.0, 2.0),
        SVector{3,Float32}(1.0, 1.0, 2.0),
    ]
    v3 = [
        SVector{3,Float32}(0.0, 0.0, 2.0),
        SVector{3,Float32}(0.0, 0.0, 2.0),
        SVector(0.0, 0.0, 2.0),
    ]

    s1 = ParticleSystem(m1, x1, v1)
    s2 = ParticleSystem(m2, x2, v2)
    s3 = ParticleSystem(m3, x3, v3)

    @test nparticles(s1) == 1
    @test spatial_dim(s1) == 1
    @test s1 isa ParticleSystem{1,Float64}

    @test nparticles(s2) == 2
    @test spatial_dim(s2) == 2
    @test s2 isa ParticleSystem{2,Float64}

    @test nparticles(s3) == 3
    @test spatial_dim(s3) == 3
    @test s3 isa ParticleSystem{3,Float64}
end

@testset "Type promotion works" begin
    m1 = [1]
    x1 = [SVector(1.0)]
    v1 = [SVector{1,Float32}(0.0)]

    m2 = [1, 2]
    x2 = [SVector(1, 1.0), SVector(1, 1)]
    v2 = [SVector(0, 0), SVector(0, 0)]

    m3 = Float32[1, 2, 3]
    x3 = [
        SVector{3,Float32}(1.0, 1.0, 2.0),
        SVector{3,Float32}(1.0, 1.0, 2.0),
        SVector{3,Float32}(1.0, 1.0, 2.0),
    ]
    v3 = [
        SVector{3,Float32}(0.0, 0.0, 2.0),
        SVector{3,Float32}(0.0, 0.0, 2.0),
        SVector{3,Float32}(0.0, 0.0, 2.0),
    ]

    s1 = ParticleSystem(m1, x1, v1)
    s2 = ParticleSystem(m2, x2, v2)
    s3 = ParticleSystem(m3, x3, v3)

    @test s1 isa ParticleSystem{1,Float64}
    @test s2 isa ParticleSystem{2,Float64}
    @test s3 isa ParticleSystem{3,Float32}
end

@testset "D = $D" for D in 1:3
    s = ParticleSystem([1.0], [zero(SVector{D,Float64})], [zero(SVector{D,Float64})])
    @test spatial_dim(s) == D
end

@testset "Copy leaves the original unchanged" begin
    m1 = [1]
    x1 = [SVector(1.0)]
    v1 = [SVector{1,Float32}(0.0)]

    s1 = ParticleSystem(m1, x1, v1)
    s2 = copy(s1)

    @test s1 !== s2
    @test masses(s1) !== masses(s2)
    @test positions(s1) !== positions(s2)
    @test velocities(s1) !== velocities(s2)

    positions(s2)[1] = SVector(9.0)
    @test positions(s1)[1] == SVector(1.0)
    @test positions(s1)[1] != positions(s2)[1]
end
