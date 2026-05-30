
import 'package:cotton_plant_guard/features/treatment/models/treatment.dart';

const Map<String, Treatment> treatmentDatabase = {
  'Bacterial Blight': Treatment(
    id: '1',
    diseaseLabel: 'Bacterial Blight',
    title: 'Bacterial Blight Treatment',
    description: 'Cotton Bacterial Blight, caused by the ***bacterium Xanthomonas citri*** pv. ***malvacearum***, is primarily spread through contaminated seeds, crop debris, and rain splash in warm, humid conditions. It manifests as distinctive angular, water-soaked spots on leaves that turn brown or black, often following the leaf veins (vein blight). The infection can also cause "blackarm" on stems and "boll rot," where water-soaked lesions on cotton bolls lead to internal fiber staining and premature rotting.',
    steps: [
      'Use Certified Disease-Free Seeds',
      'Implement Crop Rotation',
      'Field Hygiene and Sanitation',
      'Apply Chemical Sprays',
      'Manage Water and Nutrition',
    ],
  ),

  'Curl Virus': Treatment(
    id: '2',
    diseaseLabel: 'Curl Virus',
    title: 'Curl Virus Treatment',
    description: 'Cotton Leaf Curl Virus is a devastating disease caused by a complex of begomoviruses and is primarily transmitted by the ***Silverleaf Whitefly*** (Bemisia tabaci). Affected plants exhibit characteristic ***upward or downward*** curling of leaf margins, thickening of the veins (vein swelling), and the formation of leaf-like outgrowths called ***enations*** on the underside of the leaves. In severe cases, the plants become stunted with significantly reduced boll production, leading to massive yield losses.',
    steps: [
      'Control whiteflies',
      'Remove infected plants',
      'Use resistant varieties',
      'Biological Nano-Pesticides',
    ],
  ),

  'Healthy Leaf': Treatment(
    id: '3',
    diseaseLabel: 'Healthy Leaf',
    title: 'Healthy Plant',
    description: 'No disease detected.',
    steps: [
      'Maintain proper irrigation',
      'Monitor regularly',
    ],
  ),

  'Herbicide Growth': Treatment(
    id: '4',
    diseaseLabel: 'Herbicide Growth',
    title: 'Herbicide Damage Control',
    description: 'Herbicide injury is caused by the accidental drift of chemicals (like 2,4-D or Dicamba) from nearby fields, contaminated spray tanks, or incorrect application rates. Symptoms include ***distorted "strapping" of leaves*** (veins becoming parallel), extreme curling or "cupping" of foliage, and a characteristic **fan-shaped growth pattern**. Severe cases lead to reddening of the stems, stunted terminal growth, and the dropping of squares or bolls, which drastically lowers yield.',
    steps: [
      'Avoid herbicide drift',
      'Flush soil with water',
      'Monitor recovery',
      'Neutralize Spray Equipment',
      'Apply Bio-Stimulants',
    ],
  ),

  'Leaf Hopper Jass': Treatment(
    id: '5',
    diseaseLabel: 'Leaf Hopper Jass',
    title: 'Leaf Hopper Control',
    description: 'The Cotton Leaf Hopper (Amrasca biguttula biguttula) is a wedge-shaped, pale green insect that sucks sap from the underside of leaves, usually thriving in **warm**, **humid weather**. Initial symptoms include **yellowing of leaf margins**, which eventually progress to a characteristic downward curling and a "burnt" appearance known as "***Hopper Burn***." In severe infestations, the leaves turn brick red or brown, become brittle, and crumble, leading to significant stunted growth and premature leaf drop.',
    steps: [
      'Use insecticides',
      'Monitor pest population',
      'Use sticky traps',
      'Insect Growth Regulators (IGRs)',
      'Hairy-Leaved Varieties',
    ],
  ),

  'Leaf Redding': Treatment(
    id: '6',
    diseaseLabel: 'Leaf Redding',
    title: 'Leaf Redding Treatment',
    description: 'Cotton leaf reddening is primarily a physiological disorder caused by **Nitrogen deficiency**, cold night temperatures, or waterlogging that prevents nutrient uptake. Symptoms begin with the yellowing of older leaves, which rapidly turns into a **vibrant brick-red** color while the leaf veins often remain green. Unlike viral infections, reddening usually starts from the edges and moves inward, eventually making the leaves thick, brittle, and prone to shedding, which stops boll development.',
    steps: [
      'Apply proper fertilizers',
      'Improve irrigation',
      'Magnesium Supplementation',
      'Temperature Stress Mitigation',
      'Hormonal Balance',
    ],
  ),

  'Leaf Variegation': Treatment(
    id: '7',
    diseaseLabel: 'Leaf Variegation',
    title: 'Leaf Variegation Management',
    description: 'Cotton leaf variegation is characterized by an irregular distribution of ***chlorophyll***, resulting in **creamy-white, yellow, or pale green patches** on otherwise green leaves. This condition is often caused by genetic mutations (chimera), but it can also be triggered by certain viral infections or extreme micronutrient imbalances. Unlike nutrient deficiencies that affect the whole leaf, variegation appears as **distinct, sharp-edged mosaics** or marble-like patterns, and while it looks striking, it can reduce the plants photosynthetic capacity if the white areas are extensive.',
    steps: [
      'Remove infected plants',
      'Use healthy seeds',
      'Micronutrient Foliar Spray',
      'Genetic Monitoring',
    ],
  ),
};