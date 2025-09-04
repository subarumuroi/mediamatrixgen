

using MediaMatrixGenerator, DataFrames, CSV

# Example spreadsheet stored in this package
# The first media in the columns MUST start with '1'!
#fname = "./data/MediaPapers4.xlsx"
fname = "C:/Users/uqkmuroi/gitcode/MediaMatrixGenerator/data/yeast-media-matrix.xlsx"

species = ["Yarrowia", "Cerevisiae", "Pichia"]

# Load input spreadsheet of medias across species
dfs = load_media_xlsx.(Ref(fname), species)

# Combine the individual tabs into a master media table for each species
df = combine_spreadsheets.(dfs)

# Clean up redundant compounds based on a redundancy table
#fname = "./data/redundancy-table.csv"
fname = "C:/Users/uqkmuroi/gitcode/MediaMatrixGenerator/data/redundancy-table.csv"
remove_redundancies!.(df, Ref(fname)) # ignore the output

sort!.(df, :Compound)
df_mol = convert_gram_to_mole_df.(df)

res = compute_salinity_from_grams.(df)
df_salinity_mol_l = first.(res)
df_salinity_g_l = last.(res)

#CSV.write("./Media-Matrix-Combined-grams-per-litre.csv", df[1])
#CSV.write("./Media-Matrix-Combined-moles-per-litre.csv", df_mol[1])

CSV.write("./Media-Matrix-Combined-grams-per-litre-v2.csv", df[1])
CSV.write("./Media-Matrix-Combined-moles-per-litre-v2.csv", df_mol[1])


# concatenate all species if you want to 