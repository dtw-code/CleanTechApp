import 'package:flutter/material.dart';

class CompostScreen extends StatelessWidget {
  const CompostScreen({super.key});@override
  Widget build(BuildContext context) { // Accessing theme for consistency
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Creating Compost', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), // Added const
        backgroundColor: Colors.green[700], // Consistent with HomeScreen AppBar
        iconTheme: const IconThemeData(color: Colors.white), // Makes back arrow white, added const
      ),
      body: SingleChildScrollView( // Allows content to scroll if it overflows
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'How to Make Your Own Compost',
              style: theme.textTheme.headlineSmall?.copyWith(color: Colors.green[800]),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('Getting Started:', theme), // No change needed here as theme is already passed
            _buildInstructionPoint( // Pass context
              context,
              'Choose a Spot:',
              'Select a dry, shady spot in your yard for your compost pile or bin. Good drainage is important.',
            ),
            _buildInstructionPoint( // Pass context
              context,
              'Select a Composter (Optional):',
              'You can buy a compost bin (tumbler, stationary) or build one from wood pallets or wire mesh. An open pile also works.',
            ),
            const SizedBox(height: 20),
            _buildSectionTitle('What to Add (The "Greens" and "Browns"):', theme), // No change needed here
            Text(
              'A good compost pile needs a balance of "Green" (nitrogen-rich) and "Brown" (carbon-rich) materials.',
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
            ),
            const SizedBox(height: 15),

            _buildMaterialCategory(' Green Materials (Nitrogen-Rich):', theme), // No change needed here
            _buildMaterialItem(context, 'Fruit scraps (peels, cores - avoid citrus in large amounts initially)'), // Pass context
            _buildMaterialItem(context, 'Vegetable scraps (peelings, ends, wilted greens)'), // Pass context
            _buildMaterialItem(context, 'Coffee grounds and filters'), // Pass context
            _buildMaterialItem(context, 'Tea bags (remove staples and synthetic bags)'), // Pass context
            _buildMaterialItem(context, 'Grass clippings (use sparingly to avoid matting)'), // Pass context
            _buildMaterialItem(context, 'Plant trimmings (disease-free)'), // Pass context
            _buildMaterialItem(context, 'Seaweed and kelp'), // Pass context
            const SizedBox(height: 15),

            _buildMaterialCategory(' Brown Materials (Carbon-Rich):', theme), // No change needed here
            _buildMaterialItem(context, 'Dry leaves'), // Pass context
            _buildMaterialItem(context, 'Twigs and small branches (chopped up)'), // Pass context
            _buildMaterialItem(context, 'Straw or hay'), // Pass context
            _buildMaterialItem(context, 'Shredded newspaper (avoid glossy paper and colored inks if possible)'), // Pass context
            _buildMaterialItem(context, 'Cardboard (shredded, non-glossy, remove tape)'), // Pass context
            _buildMaterialItem(context, 'Sawdust (from untreated wood, use sparingly)'), // Pass context
            _buildMaterialItem(context, 'Pine needles (use sparingly as they are acidic)'), // Pass context
            const SizedBox(height: 20),

            _buildSectionTitle('Building Your Compost Pile:', theme), // No change needed here
            _buildInstructionPoint( // Pass context
              context,
              'Layering:',
              'Start with a layer of bulky browns (like twigs) for aeration. Then, alternate layers of greens and browns, like making a lasagna. Aim for a ratio of roughly 2 parts brown to 1 part green by volume.',
            ),
            _buildInstructionPoint( // Pass context
              context,
              'Moisture:',
              'Keep the pile moist, like a damp sponge. Water it if it gets too dry. If it\'s too wet, add more browns.',
            ),
            _buildInstructionPoint( // Pass context
              context,
              'Aeration (Turning):',
              'Turn your compost pile regularly (e.g., once a week or two) with a pitchfork or compost aerator. This provides oxygen, which is essential for decomposition.',
            ),
            const SizedBox(height: 20),

            _buildSectionTitle('What NOT to Add:', theme), // No change needed here
            _buildMaterialItem(context, 'Meat, fish, and bones (attract pests, cause odors)'), // Pass context
            _buildMaterialItem(context, 'Dairy products (attract pests, cause odors)'), // Pass context
            _buildMaterialItem(context, 'Oily or greasy foods (attract pests, slow decomposition)'), // Pass context
            _buildMaterialItem(context, 'Diseased plants or weeds with seeds (can spread them)'), // Pass context
            _buildMaterialItem(context, 'Pet waste (dog or cat feces - can contain harmful pathogens)'), // Pass context
            _buildMaterialItem(context, 'Chemically treated wood or plants (pesticides, herbicides)'), // Pass context
            _buildMaterialItem(context, 'Coal or charcoal ash (can contain harmful substances)'), // Pass context
            const SizedBox(height: 20),

            Text(
              'Happy Composting!',
              style: theme.textTheme.headlineSmall?.copyWith(color: Colors.green[700], fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Helper widget for section titles
  Widget _buildSectionTitle(String title, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: theme.textTheme.titleLarge?.copyWith(color: Colors.green[700], fontWeight: FontWeight.bold),
      ),
    );
  }

  // Helper widget for instruction points
  // MODIFIED: Added BuildContext parameter
  Widget _buildInstructionPoint(BuildContext context, String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('•  ', style: TextStyle(fontSize: 18, color: Colors.green[800], fontWeight: FontWeight.bold)),
          Expanded(
            child: RichText(
              text: TextSpan(
                // MODIFIED: Used Theme.of(context) instead of Get.context!
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5, color: Colors.green[700]),
                children: <TextSpan>[
                  TextSpan(text: '$title ', style: const TextStyle(fontWeight: FontWeight.bold)), // Added const
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for material categories (Greens/Browns)
  // MODIFIED: Added BuildContext parameter (though theme was already passed, consistency is good if other context-dependent things were needed)
  // For this specific method, only `theme` was used from context, so technically passing `theme` directly as you did was fine.
  // However, for consistency with other helper methods that might need more from context, it's a common pattern to pass `context`.
  Widget _buildMaterialCategory(String title, ThemeData theme) { // Kept ThemeData for now as only theme is used.
    // If it needed more from context, would change to BuildContext context.
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, bottom: 5.0),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(color: Colors.green[700], fontWeight: FontWeight.w600),
      ),
    );
  }


  // Helper widget for individual material items
  // MODIFIED: Added BuildContext parameter
  Widget _buildMaterialItem(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 4.0, bottom: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('  ◦  ', style: TextStyle(color: Colors.green[600], fontSize: 14)), // Smaller bullet
          Expanded(
            child: Text(
              text,
              // MODIFIED: Used Theme.of(context) instead of Get.context!
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.4, color: Colors.green[600]),
            ),
          ),
        ],
      ),
    );
  }
}
