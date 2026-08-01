defmodule TraumaRetailer do
  @moduledoc """
  A folklore-retail simulation layer that compiles historical affect
  into consumable cultural artefacts.

  Input: raw lived experience
  Output: commodified memory objects (souvenirs, narratives, branding)

  Warning: all outputs are aesthetically stabilised versions of instability.
  """

  defstruct [
    :raw_history,
    :selective_memory,
    :aesthetic_filter,
    :brand_layer,
    :giftshop_output,
    :suppressed_noise
  ]

  @type t :: %MODULE{
          raw_history: map(),
          selective_memory: map(),
          aesthetic_filter: map(),
          brand_layer: map(),
          giftshop_output: list(),
          suppressed_noise: list()
        }

  # Entry point
  def new(raw \\ %{}) do
    %MODULE{raw_history: raw}
  end

  # Step 1: Memory selection (what survives narration)
  def select_memory(%MODULE{} = tr, selector \\ %{}) do
    %{tr |
      selective_memory: Map.merge(tr.raw_history, selector),
      suppressed_noise: Map.get(tr.raw_history, :discarded, [])
    }
  end

  # Step 2: Aesthetic filtering (gothic smoothing layer)
  def aesthetic_filter(%MODULE{} = tr, palette \\ %{}) do
    filtered =
      tr.selective_memory
      |> Enum.into(%{})
      |> Map.put(:tone, Map.get(palette, :tone, "melancholic_gothic"))
      |> Map.put(:lighting, Map.get(palette, :lighting, "soft_museum_glow"))
      |> Map.put(:weather, Map.get(palette, :weather, "eternal_mist"))

    %{tr | aesthetic_filter: filtered}
  end

  # Step 3: Brand conversion (heritage identity packaging)
  def brandify(%MODULE{} = tr, brand \\ %{}) do
    branded = %{
      name: Map.get(brand, :name, "Victorian Heritage Experience™"),
      slogan: Map.get(brand, :slogan, "Where memory becomes merchandise"),
      emotional_pitch: Map.get(brand, :pitch, "authentic curated longing"),
      target_consumer: Map.get(brand, :audience, "cultural pilgrims")
    }

    %{tr | brand_layer: branded}
  end

  # Step 4: Souvenir generation (compression into objects)
  def generate_souvenirs(%MODULE{} = tr) do
    memory = tr.aesthetic_filter || %{}
    brand = tr.brand_layer || %{}

    objects = [
      %{
        type: "tea_towel",
        imprint: Map.get(memory, :tone),
        tagline: "Dry your hands on inherited sadness",
        origin: brand.name
      },
      %{
        type: "fridge_magnet",
        shape: "moorland silhouette",
        function: "pins down fragmented memory",
        origin: brand.name
      },
      %{
        type: "miniature_diary",
        content: "pre-edited grief excerpts",
        authenticity: "reconstructed",
        origin: brand.name
      },
      %{
        type: "guided_walk_brochure",
        narrative: "sanitised trauma route",
        footnote: "do not step outside the approved melancholy corridor",
        origin: brand.name
      }
    ]

    %{tr | giftshop_output: objects}
  end

  # Step 5: Full compilation pipeline
  def compile(tr) do
    IO.puts("""
    TRAUMA RETAIL COMPILATION PIPELINE
    -----------------------------------

    RAW HISTORY:
    #{inspect(tr.raw_history)}

    SELECTIVE MEMORY:
    #{inspect(tr.selective_memory)}

    AESTHETIC FILTER:
    #{inspect(tr.aesthetic_filter)}

    BRAND LAYER:
    #{inspect(tr.brand_layer)}

    SUPPRESSED NOISE:
    #{inspect(tr.suppressed_noise)}

    GIFT SHOP OUTPUT:
    #{inspect(tr.giftshop_output)}
    """)

    tr
  end

  # Full run helper
  def process(raw) do
    raw
    |> new()
    |> select_memory()
    |> aesthetic_filter()
    |> brandify()
    |> generate_souvenirs()
    |> compile()
  end
end

# Run the pipeline
TraumaRetailer.process(%{
  place: "Haworth",
  era: "Victorian",
  raw_material: "lived experience"
})