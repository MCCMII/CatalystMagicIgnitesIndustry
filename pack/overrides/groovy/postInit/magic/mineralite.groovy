import com.cmii.cmiicore.catalyst.recipe.MineralCrusherRecipes
import com.cmii.cmiicore.catalyst.recipe.WeightedOutput

// Optional: Override/add Mineral Crusher recipes here.
// Default recipes are registered in CMIICore's postInit.
// Calling addRecipe with an existing input replaces the default.
//
// Example:
// MineralCrusherRecipes.addRecipe(
//     item("cmiicore:item_mineralite", 0),
//     new WeightedOutput(ore("dustIron").getFirst(), 40),
//     new WeightedOutput(ore("dustCopper").getFirst(), 30)
// )

// Recipe for Mineral Crusher block
crafting.addShaped("cmiicore/block_mineral_crusher", item("cmiicore:block_mineral_crusher"),
    [[ore("cobblestone"), ore("cobblestone"), ore("cobblestone")],
     [ore("ingotIron"), ore("piston"), ore("ingotIron")],
     [ore("furnace"), ore("ingotIron"), null]])
