using MiniNBody
using Documenter

DocMeta.setdocmeta!(MiniNBody, :DocTestSetup, :(using MiniNBody); recursive=true)

makedocs(;
    modules=[MiniNBody],
    authors="Kauê Miziara <kauemiziara@gmail.com>",
    sitename="MiniNBody.jl",
    format=Documenter.HTML(;
        canonical="https://KaueMiziara.github.io/MiniNBody.jl",
        edit_link="main",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
    ],
)

deploydocs(;
    repo="github.com/KaueMiziara/MiniNBody.jl",
    devbranch="main",
)
