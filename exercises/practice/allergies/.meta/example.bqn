allergens ← "eggs"‿"peanuts"‿"shellfish"‿"strawberries"‿"tomatoes"‿"chocolate"‿"pollen"‿"cats"
List ⇐ {(2|⌊𝕩÷2⋆↕≠allergens)/allergens}
Allergic_to ⇐ {score 𝕊 item: ⊑(<item)∊List score}
